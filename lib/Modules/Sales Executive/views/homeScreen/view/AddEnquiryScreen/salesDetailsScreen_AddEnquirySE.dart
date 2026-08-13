// ignore_for_file: curly_braces_in_flow_control_structures

import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Men/Widgets/PendingCardSalesMenBM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/AgreementRecieptScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/addProductScreen_AddEnquirySE.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/invoiceScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/coupenRedeemedContainer_widget.dart';
import 'package:riviere/Widgets/textWidget/TextLine_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Constants/NewAgreementOtpScreenForSales_screen.dart';
import '../../../../../../Constants/myAlerts.dart';
import '../../../../../../Models/couponModel.dart';
import '../../../../../../Services/PrefsHelper.dart';
import '../../../../../Salesman/controllers/authProviderForSalesMan.dart';
import 'package:riviere/Modules/Salesman/models/CouponListModel.dart';
import 'package:riviere/Modules/Salesman/models/selectedCoupon_model.dart';
import '../../../../../Salesman/views/homeScreen/AgreementOtpVerification_Salesman.dart';
import '../../../../controller/serviceAgreementControllerForSE.dart';

class SalesDetailsScreen_AddEnquirySE extends StatefulWidget {
  String callType,
      userId,
      userName,
      userPhone,
      customerPhone,
      region,
      regionId,
      route,
      fromWhere,
      loginUserType,
      customerId;
  String docId, fromAddedEnquiry, taskId, customerTaxCategory;
  bool isFromTask;
  SalesDetailsScreen_AddEnquirySE({
    super.key,
    required this.callType,
    required this.docId,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.customerPhone,
    required this.region,
    required this.regionId,
    required this.route,
    required this.fromWhere,
    required this.loginUserType,
    required this.customerId,
    required this.fromAddedEnquiry,
    required this.taskId,
    required this.customerTaxCategory,
    required this.isFromTask,
  });

  @override
  State<SalesDetailsScreen_AddEnquirySE> createState() =>
      _SalesDetailsScreen_AddEnquirySEState();
}

class _SalesDetailsScreen_AddEnquirySEState
    extends State<SalesDetailsScreen_AddEnquirySE> {
  Map<String, String> couponImages = {};
  bool isLoaded = false;
  @override
  void initState() {
    super.initState();
    // Call async functions after first frame is built
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
      final salesexe = Provider.of<SalesExecutiveProvider>(context, listen: false);
      salesmanPro.selectedCustomerCoupons.clear();
      log("Cleared selectedCustomerCoupons in initState of SalesDetailsScreen_AddEnquirySE ${salesmanPro.selectedCustomerCoupons.length}");
      await salesmanPro.fetchCouponsStaff(widget.userId);

      if (salesmanPro.allCouponsList.isEmpty) {
        await salesmanPro.getAllCoupons();
      }
       salesexe.calculateOrderTotal(context);

      // loadCoupons();
    });
  }

  void loadCoupons() async {
    final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
    for (var item in salesmanPro.couponsDataList) {
      print("jjsaoaooas");
      String path = await getCouponAssetImage(item.couponName, "");
      couponImages[item.couponId] = path;
    }
    if (mounted) {
      setState(() {
        isLoaded = true;
      });
    }
  }

  @override
  String getProductAssetImage(String productName, String categoryName) {
    String name = productName.toLowerCase();
    String category = categoryName.toLowerCase();

    if (category == 'accessories') {
      if (name.contains("hot") &&
          name.contains("cool") &&
          name.contains("dispenser")) {
        return 'assets/hotandcool.png';
      }
      if (name.contains("manual") && name.contains("pump")) {
        return 'assets/manual pump.png';
      }
      if (name.contains("mini") &&
          name.contains("water") &&
          name.contains("dispenser")) {
        return 'assets/miniwaterdispenser.png';
      }
      if (name.contains("bottle") && name.contains("rack")) {
        return 'assets/bottleRak.png';
      }
      if (name.contains("bottle") && name.contains("stand")) {
        return 'assets/bottleRak.png';
      }
      if (name.contains("gallon") && name.contains("bottle")) {
        return 'assets/bottleFilled_Img.png';
      }
      if (name.contains("cup") && name.contains("holder")) {
        return 'assets/cupholder.png';
      }

      return 'assets/petBottles/petBottle.png';
    }

    if (category == 'others') {
      if (name.contains("tissue")) {
        return 'assets/RiviereTissue.png';
      }
      return 'assets/others/default.png';
    }

    // Default fallback
    return 'assets/petBottles/petBottle.png';
  }

  Future<String> getCouponAssetImage(
      String couponName, String regionName) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? regionShared = prefs.getString("region");

    String region = (regionShared ?? regionName).toLowerCase();
    String normalizedName = couponName.toLowerCase();
    print(region);
    print(normalizedName);
    print("couponName1234");

    // Normalize region to folder name
    String folder = '';
    if (region.contains('abu dhabi')) {
      folder = 'abudhabi';
    } else if (region.contains('ajman')) {
      folder = 'ajman';
    } else if (region.contains('al ain')) {
      folder = 'al ain';
    } else if (region.contains('dubai') ||
        region.contains('sharjah') ||
        region.contains('dxb') ||
        region.contains('srj')) {
      folder = 'dxb and srj';
    } else if (region.contains('fujairah')) {
      folder = 'fujairah';
    } else if (region.contains('al barsha')) {
      folder = 'al_barsha';
    } else if (region.contains('test region')) {
      folder = 'Test_region';
    } else {
      return 'assets/coupen_Img.png';
    }

    // Helper to check for coupon type letter only
    bool isType(String type) {
      // Look for pattern: single letter followed by space and "coupon"
      // OR "coupon" followed by space and single letter
      RegExp couponPattern = RegExp(
          r'(?:^|[\s\d]+)([a-z])[\s\-]+coupon|coupon[\s\-]+([a-z])(?:\s|$)',
          caseSensitive: false);
      Match? match = couponPattern.firstMatch(normalizedName);
      String? couponLetter =
          (match?.group(1) ?? match?.group(2))?.toLowerCase();

      // print("Check isType : $type - coupon letter is '$couponLetter' - match: ${couponLetter == type}");
      return couponLetter == type;
    }

    // print("Region: $region");
    // print("Folder value: '$folder'");

    if (folder == 'abudhabi') {
      if (isType('a'))
        return 'assets/coupon_offer_UPDATED/abudhabi/A-COUPON-AED65.jpg';
      if (isType('b'))
        return 'assets/coupon_offer_UPDATED/abudhabi/B-COUPON-AED160.jpg';
      if (isType('c'))
        return 'assets/coupon_offer_UPDATED/abudhabi/C-COUPON-AED320.jpg';
      if (isType('j'))
        return 'assets/coupon_offer_UPDATED/abudhabi/J-COUPON-AED425.jpg';
      if (isType('n'))
        return 'assets/coupon_offer_UPDATED/abudhabi/N-COUPON-AED250.jpeg';
      if (isType('p'))
        return 'assets/coupon_offer_UPDATED/abudhabi/P-COUPON-AED500.jpeg';
    } else if (folder == 'ajman') {
      if (isType('a'))
        return 'assets/coupon_offer_UPDATED/ajman/A-COUPON-AED70.jpg';
      if (isType('b'))
        return 'assets/coupon_offer_UPDATED/ajman/B-COUPON-AED170.jpg';
      if (isType('c'))
        return 'assets/coupon_offer_UPDATED/ajman/C-COUPON-AED320.jpg';
      if (isType('j'))
        return 'assets/coupon_offer_UPDATED/ajman/J-COUPON-AED425.jpg';
      if (isType('n'))
        return 'assets/coupon_offer_UPDATED/ajman/N-COUPON-AED250.jpeg';
      if (isType('p'))
        return 'assets/coupon_offer_UPDATED/ajman/P-COUPON-AED500.jpeg';
    } else if (folder == 'al ain') {
      if (isType('a'))
        return 'assets/coupon_offer_UPDATED/al ain/A-COUPON-AED60.jpg';
      if (isType('b'))
        return 'assets/coupon_offer_UPDATED/al ain/B-COUPON-AED150.jpg';
      if (isType('c'))
        return 'assets/coupon_offer_UPDATED/al ain/C-COUPON-AED300.jpg';
      if (isType('j'))
        return 'assets/coupon_offer_UPDATED/al ain/J-COUPON-AED375.jpg';
      if (isType('n'))
        return 'assets/coupon_offer_UPDATED/al ain/N-COUPON-AED250.jpeg';
      if (isType('p'))
        return 'assets/coupon_offer_UPDATED/al ain/P-COUPON-AED500.jpeg';
    } else if (folder == 'dxb and srj') {
      if (isType('a'))
        return 'assets/coupon_offer_UPDATED/dxb and srj/A-COUPON-AED70.jpg';
      if (isType('b'))
        return 'assets/coupon_offer_UPDATED/dxb and srj/B-COUPON-AED175.jpeg';
      if (isType('c'))
        return 'assets/coupon_offer_UPDATED/dxb and srj/C-COUPON-AED350.jpg';
      if (isType('j'))
        return 'assets/coupon_offer_UPDATED/dxb and srj/J-COUPON-AED425.jpg';
      if (isType('n'))
        return 'assets/coupon_offer_UPDATED/dxb and srj/N-COUPON-AED250.jpeg';
      if (isType('p'))
        return 'assets/coupon_offer_UPDATED/dxb and srj/P-COUPON-AED500.jpeg';
    } else if (folder == 'fujairah') {
      // ← Changed to lowercase
      if (isType('a'))
        return 'assets/coupon_offer_UPDATED/Fujairah/A-COUPON-AED65.jpeg';
      if (isType('b'))
        return 'assets/coupon_offer_UPDATED/Fujairah/B-COUPON-AED155.jpeg';
      if (isType('c'))
        return 'assets/coupon_offer_UPDATED/Fujairah/C-COUPON-AED315.jpeg';
      if (isType('j'))
        return 'assets/coupon_offer_UPDATED/Fujairah/J-COUPON-AED425.jpeg';
      if (isType('n'))
        return 'assets/coupon_offer_UPDATED/Fujairah/N-COUPON-AED250.jpeg';
      if (isType('p'))
        return 'assets/coupon_offer_UPDATED/Fujairah/P-COUPON-AED500.jpeg';
    } else if (folder == 'al_barsha') {
      // ← Changed to lowercase
      print("Entered Al barsha block");

      // if (isType('a')) return 'assets/accessForGrid.png';
      if (isType('a')) {
        // String path = 'assets/accessForGrid.png';
        String path =
            'assets/coupon_offer_UPDATED/al_barsha/A-COUPON-AED65.jpeg';
        print("Returning path for Al barsha A coupon: $path");
        return path;
      }
      if (isType('b'))
        return 'assets/coupon_offer_UPDATED/Fujairah/B-COUPON-AED155.jpeg';
      if (isType('c'))
        return 'assets/coupon_offer_UPDATED/Fujairah/C-COUPON-AED315.jpeg';
      if (isType('j'))
        return 'assets/coupon_offer_UPDATED/Fujairah/J-COUPON-AED425.jpeg';
      if (isType('n'))
        return 'assets/coupon_offer_UPDATED/Fujairah/N-COUPON-AED250.jpeg';
      if (isType('p'))
        return 'assets/coupon_offer_UPDATED/Fujairah/P-COUPON-AED500.jpeg';

      // Heuristic mapping for other types
      if (isType('m') || isType('t') || isType('y')) {
        print("Heuristic C triggered for $normalizedName");
        return 'assets/coupon_offer_UPDATED/Fujairah/C-COUPON-AED315.jpeg';
      }
      if (isType('l') ||
          isType('s') ||
          isType('w') ||
          isType('x') ||
          isType('v') ||
          isType('q')) {
        print("Heuristic B triggered for $normalizedName");
        return 'assets/coupon_offer_UPDATED/Fujairah/B-COUPON-AED155.jpeg';
      }
      if (isType('g') || isType('k') || isType('r') || isType('u')) {
        print("Heuristic A triggered for $normalizedName");
        return 'assets/coupon_offer_UPDATED/Fujairah/A-COUPON-AED65.jpeg';
      }

      print("Fallthrough for $normalizedName in Al barsha");
      return 'assets/coupon_offer_UPDATED/al_barsha/A-COUPON-AED65.jpeg';
    } else if (folder == 'Test_region') {
      // ← Changed to lowercase
      print("Entered Al barsha block");

      // if (isType('a')) return 'assets/accessForGrid.png';
      if (isType('a')) {
        // String path = 'assets/accessForGrid.png';
        String path =
            'assets/coupon_offer_UPDATED/al_barsha/A-COUPON-AED65.jpeg';
        print("Returning path for Al barsha A coupon: $path");
        return path;
      }
      if (isType('b'))
        return 'assets/coupon_offer_UPDATED/Fujairah/B-COUPON-AED155.jpeg';
      if (isType('c'))
        return 'assets/coupon_offer_UPDATED/Fujairah/C-COUPON-AED315.jpeg';
      if (isType('j'))
        return 'assets/coupon_offer_UPDATED/Fujairah/J-COUPON-AED425.jpeg';
      if (isType('n'))
        return 'assets/coupon_offer_UPDATED/Fujairah/N-COUPON-AED250.jpeg';
      if (isType('p'))
        return 'assets/coupon_offer_UPDATED/Fujairah/P-COUPON-AED500.jpeg';

      // Heuristic mapping for other types
      if (isType('m') || isType('t') || isType('y')) {
        print("Heuristic C triggered for $normalizedName");
        return 'assets/coupon_offer_UPDATED/Fujairah/C-COUPON-AED315.jpeg';
      }
      if (isType('l') ||
          isType('s') ||
          isType('w') ||
          isType('x') ||
          isType('v') ||
          isType('q')) {
        print("Heuristic B triggered for $normalizedName");
        return 'assets/coupon_offer_UPDATED/Fujairah/B-COUPON-AED155.jpeg';
      }
      if (isType('g') || isType('k') || isType('r') || isType('u')) {
        print("Heuristic A triggered for $normalizedName");
        return 'assets/coupon_offer_UPDATED/Fujairah/A-COUPON-AED65.jpeg';
      }

      print("Fallthrough for $normalizedName in Al barsha");
      return 'assets/coupon_offer_UPDATED/al_barsha/A-COUPON-AED65.jpeg';
    }

    print("Returning default generic coupon");
    String defaultPath = 'assets/coupen_Img.png';
    print("Default path: $defaultPath");
    return defaultPath;
  }

  @override
  Widget build(BuildContext context) {
    print("salesman and executive enqueryscreen.................");
    final salesExecutiveProvider = Provider.of<SalesExecutiveProvider>(context);
    SalesManProvider salesmanPro =
        Provider.of<SalesManProvider>(context, listen: true);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sales Details', backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pop(context);
        },
        // height: 66,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Consumer<SalesExecutiveProvider>(
              builder: (context23, salesExecutiveProvider, child) {
            return Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      sizedBoxHT10,
                      Row(
                        children: [
                          Text_Widget(
                            text: 'Five Gallon Bottle  ',
                            fontSize: font16,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                      sizedBoxHT20,

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Icon(
                                CupertinoIcons.tag,
                                size: 24,
                                color: black0000,
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: 'Deposit',
                                fontSize: font16,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                          Consumer2<SalesExecutiveProvider, SalesManProvider>(
                            builder: (context23, provider, salesManPro, child) {
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () async {
                                      final productId =
                                          salesManPro.fiveGallonProductId;
                                      print("gggggggggggggggggg" + productId!);
                                      if (productId == null ||
                                          productId.isEmpty) {
                                        showWarningSnackBar(context,
                                            '⚠️ Product not found. Please wait..');
                                        return;
                                      }
                                      // final prefs = await SharedPreferences.getInstance();
                                      // final staffRouteId = prefs.getStringList('routeId');
                                      final selectedId =
                                          await PrefsHelper.getSelectedId();
                                      print("routeeeeeeeeeeeedecrement" +
                                          selectedId);
                                      await provider.decreaseDepositQuantity(
                                          context, selectedId, productId);
                                      provider.calculateOrderTotal(context);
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
                                  ),
                                  Container(
                                    width: 70,
                                    height: 30,
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Colors.grey.shade300),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: TextFormField(
                                      controller: provider.depositCountCt,
                                      textAlign: TextAlign.center,
                                      keyboardType: TextInputType.number,
                                      onChanged: (value) async {
                                        final productId =
                                            salesManPro.fiveGallonProductId;
                                        print(
                                            "gggggggggggggggggg" + productId!);
                                        if (productId == null ||
                                            productId.isEmpty) {
                                          showWarningSnackBar(context,
                                              '⚠️ Product not found. Please wait..');
                                          return;
                                        }
                                        final int? newVal = int.tryParse(value);
                                        final selectedId =
                                            await PrefsHelper.getSelectedId();

                                        if (newVal != null) {
                                          await provider.setDepositQuantity(
                                              context,
                                              newVal,
                                              selectedId,
                                              productId);
                                          provider.calculateOrderTotal(context);
                                        } else {
                                          provider.clearDepositQuantity();
                                          provider.calculateOrderTotal(context);
                                        }
                                      },
                                      decoration: const InputDecoration(
                                        isDense: true,
                                        contentPadding: EdgeInsets.zero,
                                        border: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      final productId =
                                          salesManPro.fiveGallonProductId;
                                      print("gggggggggggggggggg" + productId!);
                                      if (productId == null ||
                                          productId.isEmpty) {
                                        showWarningSnackBar(context,
                                            '⚠️ Product not found. Please wait..');
                                        return;
                                      }
                                      // final prefs = await SharedPreferences.getInstance();
                                      // final staffRouteId = prefs.getStringList('routeId');
                                      final selectedId =
                                          await PrefsHelper.getSelectedId();

                                      // provider.increaseDepositQuantity(context,staffRouteId!.first,provider.fiveGallonList.first.productId);
                                      await provider.increaseDepositQuantity(
                                          context, selectedId, productId);

                                      provider.calculateOrderTotal(context);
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
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                      Consumer<SalesExecutiveProvider>(
                        builder: (context, provider, child) {
                          if (provider.availableDepositPrices.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT12,
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: 'Select Deposit Option',
                                    fontSize: font13,
                                    fontweight: wt600,
                                    color: grey5454,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '*',
                                    style: GoogleFonts.poppins(
                                      color: red04700,
                                      fontSize: font13,
                                      fontWeight: wt600,
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT8,
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                physics: const BouncingScrollPhysics(),
                                child: Row(
                                  children: provider.availableDepositPrices.map((priceVal) {
                                    final isSelected = (provider.fiveGallonBottlePrice == priceVal);
                                    final labelText =
                                        "${priceVal.toStringAsFixed(priceVal.truncateToDouble() == priceVal ? 0 : 2)} AED";
                                    return GestureDetector(
                                      onTap: () {
                                        provider.selectDepositPrice(priceVal);
                                        provider.calculateOrderTotal(context);
                                      },
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        margin: const EdgeInsets.only(right: 8),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: isSelected ? const Color(0xFF2C3F9D) : const Color(0xFFF4F5F7),
                                          borderRadius: BorderRadius.circular(20),
                                          border: Border.all(
                                            color: isSelected
                                                ? const Color(0xFF2C3F9D)
                                                : const Color(0xFFE2E8F0),
                                            width: isSelected ? 1.5 : 1.0,
                                          ),
                                          boxShadow: isSelected
                                              ? [
                                                  BoxShadow(
                                                    color: const Color(0xFF2C3F9D).withValues(alpha: 0.25),
                                                    blurRadius: 6,
                                                    offset: const Offset(0, 2),
                                                  )
                                                ]
                                              : null,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              isSelected
                                                  ? Icons.check_circle_rounded
                                                  : Icons.radio_button_unchecked_rounded,
                                              size: 15,
                                              color: isSelected ? Colors.white : Colors.grey.shade500,
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              labelText,
                                              style: TextStyle(
                                                color: isSelected ? Colors.white : const Color(0xFF2D3748),
                                                fontSize: 13,
                                                fontWeight: isSelected ? wt600 : wt500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                      sizedBoxHT20,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Icon(
                                CupertinoIcons.tag,
                                size: 24,
                                color: black0000,
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: 'Facility',
                                fontSize: font16,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                          Consumer2<SalesExecutiveProvider, SalesManProvider>(
                              builder:
                                  (context12, provider, salesManPro, child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: () async {
                                    final productId =
                                        salesManPro.fiveGallonProductId;
                                    print("gggggggggggggggggg" + productId!);
                                    if (productId == null ||
                                        productId.isEmpty) {
                                      showWarningSnackBar(context,
                                          '⚠️ Product not found. Please wait..');
                                      return;
                                    }
                                    final prefs =
                                        await SharedPreferences.getInstance();
                                    // final staffRouteId = prefs.getStringList('routeId');
                                    final selectedId =
                                        await PrefsHelper.getSelectedId();

                                    await provider.decreaseFacilityQuantity(
                                        context, selectedId, productId);
                                    // provider.calculateOrderTotal(context);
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
                                ),
                                Container(
                                  width: 70,
                                  height: 30,
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 8),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: TextFormField(
                                    controller: provider.facilityCountCt,
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    onChanged: (value) async {
                                      final productId =
                                          salesManPro.fiveGallonProductId;
                                      print("gggggggggggggggggg" + productId!);
                                      if (productId == null ||
                                          productId.isEmpty) {
                                        showWarningSnackBar(context,
                                            '⚠️ Product not found. Please wait..');
                                        return;
                                      }
                                      final int? newVal = int.tryParse(value);
                                      final prefs =
                                          await SharedPreferences.getInstance();

                                      if (newVal != null) {
                                        final selectedId =
                                            await PrefsHelper.getSelectedId();

                                        // await provider.setFacilityQuantity(context, newVal, stockId, productId);
                                        await provider.setFacilityQuantity(
                                            context,
                                            newVal,
                                            selectedId,
                                            productId);
                                        // provider.calculateOrderTotal(context23);
                                      }
                                    },
                                    decoration: const InputDecoration(
                                      isDense: true,
                                      contentPadding: EdgeInsets.zero,
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () async {
                                    final productId =
                                        salesManPro.fiveGallonProductId;
                                    print("gggggggggggggggggg" + productId!);
                                    if (productId == null ||
                                        productId.isEmpty) {
                                      showWarningSnackBar(context,
                                          '⚠️ Product not found. Please wait..');
                                      return;
                                    }
                                    // final prefs = await SharedPreferences.getInstance();
                                    // final staffRouteId = prefs.getStringList('routeId');
                                    final selectedId =
                                        await PrefsHelper.getSelectedId();

                                    await provider.increaseFacilityQuantity(
                                        context, selectedId, productId);
                                    // provider.calculateOrderTotal(context);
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
                                ),
                              ],
                            );
                          }),
                        ],
                      ),

                      if (salesExecutiveProvider.approvedFocBottles > 0)
                        Padding(
                          padding: const EdgeInsets.only(top: 18),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Icon(
                                    CupertinoIcons.tag,
                                    size: 24,
                                    color: black0000,
                                  ),
                                  sizedBoxWT10,
                                  Text_Widget(
                                    text: 'FOC',
                                    fontSize: font16,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                              Consumer<SalesExecutiveProvider>(
                                  builder: (context3, provider, child) {
                                return SizedBox(
                                    width: width * .228,
                                    child: Text_Widget(
                                        text: provider.approvedFocBottles
                                            .toString(),
                                        fontweight: FontWeight.w500,
                                        fontSize: 16));
                              }),
                            ],
                          ),
                        ),
                      if (salesExecutiveProvider.approvedMarketingFocBottles >
                          0)
                        Padding(
                          padding: const EdgeInsets.only(top: 18),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Icon(
                                    CupertinoIcons.tag,
                                    size: 24,
                                    color: black0000,
                                  ),
                                  sizedBoxWT10,
                                  Text_Widget(
                                    text: 'M-FOC',
                                    fontSize: font16,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                              Consumer<SalesExecutiveProvider>(
                                  builder: (context3, provider, child) {
                                return SizedBox(
                                    width: width * .228,
                                    child: Text_Widget(
                                        text: provider
                                            .approvedMarketingFocBottles
                                            .toString(),
                                        fontweight: FontWeight.w500,
                                        fontSize: 16));
                              }),
                            ],
                          ),
                        ),
                      sizedBoxHT20,
                      const Divider(
                        color: grey9B9B,
                        thickness: 1,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Total Price',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          Consumer<SalesExecutiveProvider>(
                              builder: (context12, provider, child) {
                            return Text_Widget(
                              text: provider.fiveGallonTotalPrize != 0.0
                                  ? '${provider.fiveGallonTotalPrize.toStringAsFixed(2)}AED'
                                  : "0 AED",
                              fontSize: font16,
                              fontweight: wt600,
                              color: blue3F9D,
                            );
                          }),
                        ],
                      ),
                      sizedBoxHT10,
                      // if (salesExecutiveProvider.currentIndexName == "Watchman")
                      //   if (salesExecutiveProvider.isExpanded == false) // Only show this button if not expanded
                      //     Padding(
                      //       padding: const EdgeInsets.only(
                      //         top: 16,
                      //       ),
                      //       child: PrimaryButton_Widget(
                      //           text: 'Add FOC +',
                      //           backgroundColor: blueF3FF,
                      //           textColor: blue3F9D,
                      //           height: 41,
                      //           width: width / 1.1,
                      //           fontweight: wt400,
                      //           onPressed: () {
                      //             salesExecutiveProvider.showAddFOC();
                      //           }),
                      //     )
                      //   else const SizedBox(),
                      // salesExecutiveProvider.currentIndexName == "Watchman"?
                      // salesExecutiveProvider.isExpanded&&!salesExecutiveProvider.isFocRequestSuccess?
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     Text_Widget(
                      //       text: 'FOC Bottles',
                      //       fontSize: font16,
                      //       fontweight: wt500,
                      //       color: blue3F9D,
                      //     ),
                      //     const SizedBox(height: 10),
                      //     const Text("No. of FOC Bottles"), // Space between header and content
                      //     Row(
                      //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //       children: [
                      //         Consumer<SalesExecutiveProvider>(
                      //             builder: (context33,saleExPro,child) {
                      //               return Text_Widget(
                      //                 text: '${saleExPro.numberBottlesFOC}',
                      //                 fontSize: font22,
                      //                 fontweight: wt500,
                      //               );
                      //             }
                      //         ),
                      //         SizedBox(
                      //           child: Row(
                      //             mainAxisAlignment: MainAxisAlignment.center,
                      //             children: [
                      //               InkWell(
                      //                 onTap: () => salesExecutiveProvider.decrementBottlesFOC(),
                      //                 child: const CircleAvatar(
                      //                   radius: 15,
                      //                   backgroundColor: blueF3FF,
                      //                   child: Icon(
                      //                     CupertinoIcons.minus,
                      //                     color: blue3F9D,
                      //                     size: 18,
                      //                   ),
                      //                 ),
                      //               ),
                      //               sizedBoxWT20,
                      //               InkWell(
                      //                 onTap: () => salesExecutiveProvider.incrementBottlesFOC(),
                      //                 child: const CircleAvatar(
                      //                   radius: 15,
                      //                   backgroundColor: blueF3FF,
                      //                   child: Icon(
                      //                     CupertinoIcons.plus,
                      //                     color: blue3F9D,
                      //                     size: 18,
                      //                   ),
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //     sizedBoxHT10,
                      //     Padding(
                      //       padding: const EdgeInsets.only(left: 8.0),
                      //       child: Text_Widget(
                      //         text: "Remark",
                      //         color: grey5454,
                      //         fontSize: font14,
                      //         fontweight: wt400,
                      //       ),
                      //     ),
                      //     Consumer<SalesExecutiveProvider>(
                      //         builder: (context33,saleExPro,child) {
                      //           return TextField(
                      //             controller: saleExPro.watchmanFocRemarkCt,
                      //             decoration: InputDecoration(
                      //               fillColor: whiteF4F4,
                      //               filled: true,
                      //               hintStyle: TextStyle(
                      //                   color: grey5454,
                      //                   fontSize: 14,
                      //                   fontWeight: wt400),
                      //               hintText: 'Remark',
                      //               border: OutlineInputBorder(
                      //                   borderSide: BorderSide.none,
                      //                   borderRadius: BorderRadius.circular(14)),
                      //             ),
                      //           );
                      //         }
                      //     ),
                      //     sizedBoxHT13,
                      //     Row(
                      //       children: [
                      //
                      //         Expanded(
                      //             child: Consumer<SalesExecutiveProvider>(
                      //                 builder: (context33,saleExPro,child) {
                      //                   print("saleExPro.numberBottlesFOC : ${saleExPro.numberBottlesFOC}");
                      //                   return PrimaryButton_Widget(
                      //                       fontSize: 13,
                      //                       text: 'Request Send', onPressed: () {
                      //                     if(saleExPro.numberBottlesFOC>0){
                      //                       print("zzzzzzzzzzzzzzzz");
                      //                       saleExPro.requestSendForFocWatchMan(context,userId,userName,userPhone,region,regionId,route,customerId);
                      //                     }else{
                      //                       saleExPro.showSnackbar(context, "Please select an FOC bottle price greater than zero");
                      //                     }
                      //
                      //
                      //                   });
                      //                 }
                      //             ))
                      //       ],
                      //     )
                      //   ],
                      // ):salesExecutiveProvider.isFocRequestSuccess?
                      // Column(
                      //   crossAxisAlignment: CrossAxisAlignment.start,
                      //   children: [
                      //     const SizedBox(height: 10),
                      //     Text_Widget(
                      //       text: 'FOC Bottles',
                      //       fontSize: font16,
                      //       fontweight: wt500,
                      //       color: blue3F9D,
                      //     ),
                      //     const SizedBox(height: 10),
                      //     const Text("No. of FOC Bottles"), // Space between header and content
                      //     Row(
                      //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //       children: [
                      //         Consumer<SalesExecutiveProvider>(
                      //             builder: (context33,saleExPro,child) {
                      //               return Text_Widget(
                      //                 text: '${saleExPro.numberBottlesFOC}',
                      //                 fontSize: font22,
                      //                 fontweight: wt500,
                      //               );
                      //             }
                      //         ),
                      //
                      //       ],
                      //     ),
                      //     sizedBoxHT10,
                      //     Text_Widget(
                      //       text: "Remark",
                      //       color: grey5454,
                      //       fontSize: font14,
                      //       fontweight: wt400,
                      //     ),
                      //     Consumer<SalesExecutiveProvider>(
                      //         builder: (context33,saleExPro,child) {
                      //           return TextField(
                      //             controller: saleExPro.watchmanFocRemarkCt,
                      //             readOnly: true,
                      //             decoration: InputDecoration(
                      //               contentPadding: EdgeInsets.zero,
                      //               fillColor: Colors.white,
                      //               filled: true,
                      //               hintStyle: TextStyle(
                      //                   color: grey5454,
                      //                   fontSize: 14,
                      //                   fontWeight: wt400),
                      //               hintText: 'Remark',
                      //               border: OutlineInputBorder(
                      //                   borderSide: BorderSide.none,
                      //                   borderRadius: BorderRadius.circular(14)),
                      //             ),
                      //           );
                      //         }
                      //     ),
                      //
                      //   ],
                      // ):
                      // const SizedBox():
                      // const SizedBox(),
                    ],
                  ),
                ),
                sizedBoxHT15,

                ///products
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
                //   child: Column(
                //     children: [
                //       Consumer<SalesExecutiveProvider>(
                //           builder: (context3,provider,child) {
                //             return ListView.builder(
                //                 physics: const NeverScrollableScrollPhysics(),
                //                 itemCount: provider.petBottleList.where((product) => product.isSelected).length,
                //                 shrinkWrap: true,
                //                 itemBuilder: (BuildContext context59, int index) {
                //                   var item =provider.petBottleList.where((product) => product.isSelected).toSet().toList()[index];
                //
                //                   return Padding(
                //                     padding: const EdgeInsets.only(bottom: 16.0),
                //                     child: Container(
                //                       padding: const EdgeInsets.symmetric(
                //                           horizontal: 10, vertical: 13),
                //                       decoration: BoxDecoration(
                //                         color: whiteFFFF,
                //                         borderRadius: BorderRadius.circular(24),
                //                       ),
                //                       child: Column(
                //                         children: [
                //                           sizedBoxHT10,
                //                           Row(
                //                             mainAxisAlignment:
                //                             MainAxisAlignment.spaceBetween,
                //                             children: [
                //                               Expanded(
                //                                 child: Text_Widget(
                //                                   text: item.productName,
                //                                   fontSize: font15,
                //                                   fontweight: wt500,
                //                                   color: blue3F9D,
                //                                 ),
                //                               ),
                //                               const Spacer(),
                //                               Text_Widget(
                //                                 text: "${item.price*item.salesCount} AED",
                //                                 fontSize: font16,
                //                                 fontweight: wt500,
                //                                 color: blue3F9D,
                //                               ),
                //                               IconButton(
                //                                   onPressed: () {
                //                                     provider.unselectPetBottles(item.productName);
                //                                     provider.calculateOrderTotal(context);
                //                                   },
                //                                   icon: const Icon(Icons.close,))
                //                             ],
                //                           ),
                //                           sizedBoxHT15,
                //                           Row(
                //                             mainAxisAlignment:
                //                             MainAxisAlignment.spaceBetween,
                //                             children: [
                //                               SizedBox(
                //                                 width: width / 3.7,
                //                                 child: Consumer<MainProvider>(
                //                                     builder: (context, value, child) {
                //                                       return Row(
                //                                         mainAxisAlignment:
                //                                         MainAxisAlignment.spaceAround,
                //                                         children: [
                //                                           const Icon(
                //                                             CupertinoIcons.tag,
                //                                             size: 24,
                //                                             color: black0000,
                //                                           ),
                //                                           Text_Widget(
                //                                             text: "Sales",
                //                                             fontSize: font16,
                //                                             fontweight: wt600,
                //                                           ),
                //                                         ],
                //                                       );
                //                                     }),
                //                               ),
                //                               SizedBox(
                //                                 width: width / 3.4,
                //                                 child: Row(
                //                                   mainAxisAlignment:
                //                                   MainAxisAlignment.spaceBetween,
                //                                   children: [
                //                                     Consumer<SalesExecutiveProvider>(
                //                                         builder: (context56, value, child) {
                //                                           return InkWell(
                //                                             onTap: () async {
                //                                               await  value.decrementPetBottleSale(context,item.productName,item.productId);
                //                                               value.calculateOrderTotal(context);
                //                                             },
                //                                             child: const CircleAvatar(
                //                                               radius: 15,
                //                                               backgroundColor: blueF3FF,
                //                                               child: Icon(
                //                                                 CupertinoIcons.minus,
                //                                                 color: blue3F9D,
                //                                                 size: 18,
                //                                               ),
                //                                             ),
                //                                           );
                //                                         }),
                //                                     Text_Widget(
                //                                       text: item.salesCount.toString(),
                //                                       fontSize: font22,
                //                                       fontweight: wt500,
                //                                     ),
                //                                     Consumer<SalesExecutiveProvider>(
                //                                         builder: (context12, value, child) {
                //                                           return InkWell(
                //                                             onTap: () async{
                //                                            await   value.incrementPetBottleSale(context,item.productName,item.productId);
                //                                               value.calculateOrderTotal(context);
                //                                             },
                //                                             child: const CircleAvatar(
                //                                               radius: 15,
                //                                               backgroundColor: blueF3FF,
                //                                               child: Icon(
                //                                                 CupertinoIcons.plus,
                //                                                 color: blue3F9D,
                //                                                 size: 18,
                //                                               ),
                //                                             ),
                //                                           );
                //                                         }),
                //                                   ],
                //                                 ),
                //                               ),
                //                             ],
                //                           ),
                //                           sizedBoxHT15,
                //                           const Divider(
                //                             color: grey9B9B,
                //                             thickness: 1,
                //                           ),
                //                           Consumer<SalesExecutiveProvider>(
                //                             builder: (context25, value1, child) => Row(
                //                               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //                               children: [
                //                                 Expanded(
                //                                   child: Row(
                //                                     mainAxisAlignment: MainAxisAlignment.center,
                //                                     children: [
                //                                       Radio<String>(
                //                                         value: 'One Time',
                //                                         activeColor: blue3F9D,
                //                                         groupValue: item.plans,
                //                                         onChanged:(String? value){
                //                                           value1.setPetBottlesPaymentPlans(item.productName,value!);
                //                                         },
                //                                         materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                //                                       ),
                //                                       Text_Widget(
                //                                         text: 'One Time',
                //                                         fontSize: 12.5,
                //                                         fontweight: wt600,
                //                                       ),
                //                                     ],
                //                                   ),
                //                                 ),
                //                                 Expanded(
                //                                   child: Row(
                //                                     mainAxisAlignment: MainAxisAlignment.center,
                //                                     children: [
                //                                       Radio<String>(
                //                                         value: 'Weekly',
                //                                         activeColor: blue3F9D,
                //                                         groupValue:item.plans,
                //                                         onChanged:(String? value){
                //                                           value1.setPetBottlesPaymentPlans(item.productName,value!);
                //                                         },
                //                                         materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                //                                       ),
                //                                       Text_Widget(
                //                                         text: 'Weekly',
                //                                         fontSize: 12.5,
                //                                         fontweight: wt600,
                //                                       ),
                //                                     ],
                //                                   ),
                //                                 ),
                //                                 Expanded(
                //                                   child: Row(
                //                                     mainAxisAlignment: MainAxisAlignment.center,
                //                                     children: [
                //                                       Radio<String>(
                //                                         value: 'Monthly',
                //                                         activeColor: blue3F9D,
                //                                         groupValue: item.plans,
                //                                         onChanged:(String? value){
                //                                           value1.setPetBottlesPaymentPlans(item.productName,value!);
                //                                         },
                //                                         materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                //                                       ),
                //                                       Text_Widget(
                //                                         text: 'Monthly',
                //                                         fontSize: 12.5,
                //                                         fontweight: wt600,
                //                                       ),
                //                                     ],
                //                                   ),
                //                                 ),
                //                               ],
                //                             ),)
                //                         ],
                //                       ),
                //                     ),
                //                   );
                //                 });
                //           }
                //       ),
                //       Consumer<SalesExecutiveProvider>(
                //           builder: (context3,provider,child) {
                //             return ListView.builder(
                //                 physics: const NeverScrollableScrollPhysics(),
                //                 itemCount: provider.accessoriesList.where((product) => product.isSelected).length,
                //                 shrinkWrap: true,
                //                 itemBuilder: (BuildContext context59, int index) {
                //                   var item =provider.accessoriesList.where((product) => product.isSelected).toSet().toList()[index];
                //
                //                   return Padding(
                //                     padding: const EdgeInsets.only(bottom: 16.0),
                //                     child: Container(
                //                       padding: const EdgeInsets.symmetric(
                //                           horizontal: 12, vertical: 13),
                //                       decoration: BoxDecoration(
                //                         color: whiteFFFF,
                //                         borderRadius: BorderRadius.circular(24),
                //                       ),
                //                       child: Column(
                //                         children: [
                //                           sizedBoxHT10,
                //                           Row(
                //                             mainAxisAlignment:
                //                             MainAxisAlignment.spaceBetween,
                //                             children: [
                //                               Expanded(
                //                                 child: Text_Widget(
                //                                   text: item.productName,
                //                                   fontSize: font15,
                //                                   fontweight: wt500,
                //                                   color: blue3F9D,
                //                                 ),
                //                               ),
                //                               // const Spacer(),
                //                               Text_Widget(
                //                                 text: item.plans == 'Facility'
                //                                     ? '0 AED'
                //                                     : '${item.price * item.salesCount} AED',
                //                                 // text: '${item.price*item.salesCount} AED',
                //                                 fontSize: font16,
                //                                 fontweight: wt500,
                //                                 color: blue3F9D,
                //                               ),
                //                               IconButton(
                //                                   onPressed: () {
                //                                     provider.unselectAccessories(item.productName,provider.accessoriesList);
                //                                     provider.calculateOrderTotal(context);
                //                                   },
                //                                   icon: const Icon(Icons.close))
                //                             ],
                //                           ),
                //                           sizedBoxHT20,
                //                           Row(
                //                             mainAxisAlignment:
                //                             MainAxisAlignment.spaceBetween,
                //                             children: [
                //                               SizedBox(
                //                                 width: width / 3.7,
                //                                 child: Consumer<MainProvider>(
                //                                     builder: (context59, value, child) {
                //                                       return Row(
                //                                         mainAxisAlignment:
                //                                         MainAxisAlignment.spaceAround,
                //                                         children: [
                //                                           const Icon(
                //                                             CupertinoIcons.tag,
                //                                             size: 24,
                //                                             color: black0000,
                //                                           ),
                //                                           Text_Widget(
                //                                             text: "Sales",
                //                                             fontSize: font16,
                //                                             fontweight: wt600,
                //                                           ),
                //                                         ],
                //                                       );
                //                                     }),
                //                               ),
                //                               SizedBox(
                //                                 width: width / 3.4,
                //                                 child: Row(
                //                                   mainAxisAlignment:
                //                                   MainAxisAlignment.spaceBetween,
                //                                   children: [
                //                                     Consumer<SalesExecutiveProvider>(
                //                                         builder: (context56, value, child) {
                //                                           return InkWell(
                //                                             onTap: () async{
                //                                        await       value.decrementAccessoriesSale(context,item.productName);
                //                                               value.calculateOrderTotal(context);
                //                                             },
                //                                             child: const CircleAvatar(
                //                                               radius: 15,
                //                                               backgroundColor: blueF3FF,
                //                                               child: Icon(
                //                                                 CupertinoIcons.minus,
                //                                                 color: blue3F9D,
                //                                                 size: 18,
                //                                               ),
                //                                             ),
                //                                           );
                //                                         }),
                //                                     Text_Widget(
                //                                       text: item.salesCount
                //                                           .toString(),
                //                                       fontSize: font22,
                //                                       fontweight: wt500,
                //                                     ),
                //                                     Consumer<SalesExecutiveProvider>(
                //                                         builder: (context5, value, child) {
                //                                           return InkWell(
                //                                             onTap: () async {
                //                                               print("yasar naseeee ");
                //                                               await   value.incrementAccessoriesSale(context,item.productName);
                //                                               await Future.delayed(const Duration(milliseconds: 80));
                //                                               if (value.isShowingQRDialog && context.mounted) {
                //                                                 // Show QR dialog immediately after increment
                //                                                 value.showQRScannerDialog(context,provider.accessoriesList);
                //                                               }
                //                                               value.calculateOrderTotal(context);
                //
                //                                             },
                //                                             child: const CircleAvatar(
                //                                               radius: 15,
                //                                               backgroundColor: blueF3FF,
                //                                               child: Icon(
                //                                                 CupertinoIcons.plus,
                //                                                 color: blue3F9D,
                //                                                 size: 18,
                //                                               ),
                //                                             ),
                //                                           );
                //                                         }),
                //                                   ],
                //                                 ),
                //                               ),
                //                             ],
                //                           ),
                //                           sizedBoxHT20,
                //                           const Divider(
                //                             color: grey9B9B,
                //                             thickness: 1,
                //                           ),
                //                           Consumer<SalesExecutiveProvider>(
                //                               builder: (context58, value1, child) {
                //                                 return Row(
                //                                   mainAxisAlignment: MainAxisAlignment.end,
                //                                   children: <Widget>[
                //                                     Transform.scale(
                //                                       scale: 1.3,
                //                                       child: Radio<String>(
                //                                         value: 'Sale',
                //                                         activeColor: blue3F9D,
                //                                         groupValue: item.plans,
                //                                         onChanged:(String? value){
                //
                //                                           value1.setAccessoriesPaymentPlans(item.productName,value!);
                //                                           provider.calculateOrderTotal(context);
                //                                         },
                //                                       ),
                //                                     ),
                //                                     Text_Widget(
                //                                       text: 'Sale',
                //                                       fontSize: font14,
                //                                       fontweight: wt600,
                //                                     ),
                //                                     Transform.scale(
                //                                       scale: 1.3,
                //                                       child: Radio<String>(
                //                                         value: 'Facility',
                //                                         activeColor: blue3F9D,
                //                                         groupValue: item.plans,
                //                                         onChanged:(String? value){
                //                                           value1.setAccessoriesPaymentPlans(item.productName,value!);
                //                                           provider.calculateOrderTotal(context);
                //                                         },
                //                                       ),
                //                                     ),
                //                                     Text_Widget(
                //                                       text: 'Facility',
                //                                       fontSize: font14,
                //                                       fontweight: wt600,
                //                                     ),
                //                                   ],
                //                                 );
                //                               }),
                //                         ],
                //                       ),
                //                     ),
                //                   );
                //                 });
                //           }
                //       ),
                //     ],
                //   ),
                // ),
                ///products
                ///products
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      Consumer<SalesExecutiveProvider>(
                          builder: (context3, provider, child) {
                        return ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: provider.petBottleList
                                .where((product) => product.isSelected)
                                .length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context59, int index) {
                              var item = provider.petBottleList
                                  .where((product) => product.isSelected)
                                  .toSet()
                                  .toList()[index];

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 16.0),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 13),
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
                                              fontSize: font15,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                          ),
                                          const Spacer(),
                                          Text_Widget(
                                            text:
                                                "${item.price * item.salesCount} AED",
                                            fontSize: font16,
                                            fontweight: wt500,
                                            color: blue3F9D,
                                          ),
                                          IconButton(
                                              onPressed: () {
                                                provider.unselectPetBottles(
                                                    item.productName);
                                                provider.calculateOrderTotal(
                                                    context);
                                                provider
                                                    .clearPaymentSelections();
                                              },
                                              icon: const Icon(
                                                Icons.close,
                                              ))
                                        ],
                                      ),
                                      sizedBoxHT15,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                const Icon(
                                                  CupertinoIcons.tag,
                                                  size: 24,
                                                  color: black0000,
                                                ),
                                                const SizedBox(width: 15),
                                                Text_Widget(
                                                  text: "Sales",
                                                  fontSize: font16,
                                                  fontweight: wt600,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment
                                                    .spaceBetween,
                                            children: [
                                              Consumer<
                                                      SalesExecutiveProvider>(
                                                  builder: (context56, value,
                                                      child) {
                                                return InkWell(
                                                  onTap: () async {
                                                    await value
                                                        .decrementPetBottleSale(
                                                            context,
                                                            item.productName,
                                                            item.productId);
                                                    value.calculateOrderTotal(
                                                        context);
                                                    value
                                                        .clearPaymentSelections();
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
                                              const SizedBox(width: 8),
                                              Consumer<
                                                      SalesExecutiveProvider>(
                                                  builder: (context58,
                                                      salesExePro, child) {
                                                if (item.productSaleQuantity.text != item.salesCount.toString()) {
                                                  item.productSaleQuantity.value = TextEditingValue(
                                                    text: item.salesCount.toString(),
                                                    selection: TextSelection.collapsed(offset: item.salesCount.toString().length),
                                                  );
                                                }
                                                return Container(
                                                  key: ValueKey(
                                                      'pet_${item.productId}'),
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
                                                    controller: item.productSaleQuantity,
                                                    textAlign:
                                                        TextAlign.center,
                                                    keyboardType:
                                                        TextInputType.number,
                                                    onChanged: (value) {
                                                      if (value.isEmpty) {
                                                        value = '0';
                                                      }

                                                      final newCount =
                                                          int.tryParse(value);

                                                      if (newCount == null ||
                                                          newCount < 0) {
                                                        return;
                                                      }

                                                      item.salesCount =
                                                          newCount;
                                                      salesExePro
                                                          .calculateOrderTotal(
                                                              context);
                                                      salesExePro
                                                          .clearPaymentSelections();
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
                                              }),
                                              const SizedBox(width: 8),
                                          
                                              // INCREMENT BUTTON
                                              Consumer<
                                                      SalesExecutiveProvider>(
                                                  builder: (context12, value,
                                                      child) {
                                                return InkWell(
                                                  onTap: () async {
                                                    await value
                                                        .incrementPetBottleSale(
                                                            context,
                                                            item.productName,
                                                            item.productId);
                                                    value.calculateOrderTotal(
                                                        context);
                                                    value
                                                        .clearPaymentSelections();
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
                                        ],
                                      ),
                                      sizedBoxHT15,
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Text_Widget(
                                          text:
                                          "${item.price} AED",
                                          fontSize: font16,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                      ),
                                      sizedBoxHT5,
                                      const Divider(
                                        color: grey9B9B,
                                        thickness: 1,
                                      ),
                                      Consumer<SalesExecutiveProvider>(
                                        builder: (context25, value1, child) =>
                                            Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Expanded(
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Radio<String>(
                                                    value: 'One Time',
                                                    activeColor: blue3F9D,
                                                    groupValue: item.plans,
                                                    onChanged: (String? value) {
                                                      value1
                                                          .setPetBottlesPaymentPlans(
                                                              item.productName,
                                                              value!);
                                                    },
                                                    materialTapTargetSize:
                                                        MaterialTapTargetSize
                                                            .shrinkWrap,
                                                  ),
                                                  Text_Widget(
                                                    text: 'One Time',
                                                    fontSize: 12.5,
                                                    fontweight: wt600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Radio<String>(
                                                    value: 'Weekly',
                                                    activeColor: blue3F9D,
                                                    groupValue: item.plans,
                                                    onChanged: (String? value) {
                                                      value1
                                                          .setPetBottlesPaymentPlans(
                                                              item.productName,
                                                              value!);
                                                    },
                                                    materialTapTargetSize:
                                                        MaterialTapTargetSize
                                                            .shrinkWrap,
                                                  ),
                                                  Text_Widget(
                                                    text: 'Weekly',
                                                    fontSize: 12.5,
                                                    fontweight: wt600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Radio<String>(
                                                    value: 'Monthly',
                                                    activeColor: blue3F9D,
                                                    groupValue: item.plans,
                                                    onChanged: (String? value) {
                                                      value1
                                                          .setPetBottlesPaymentPlans(
                                                              item.productName,
                                                              value!);
                                                    },
                                                    materialTapTargetSize:
                                                        MaterialTapTargetSize
                                                            .shrinkWrap,
                                                  ),
                                                  Text_Widget(
                                                    text: 'Monthly',
                                                    fontSize: 12.5,
                                                    fontweight: wt600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            });
                      }),

                      // ACCESSORIES SECTION
                      Consumer<SalesExecutiveProvider>(
                          builder: (context3, provider, child) {
                        return ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: provider.accessoriesList
                                .where((product) => product.isSelected)
                                .length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context59, int index) {
                              var item = provider.accessoriesList
                                  .where((product) => product.isSelected)
                                  .toSet()
                                  .toList()[index];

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
                                              fontSize: font15,
                                              fontweight: wt500,
                                              color: blue3F9D,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: item.plans == 'Facility'
                                                ? '0 AED'
                                                : '${item.price * item.salesCount} AED',
                                            fontSize: font16,
                                            fontweight: wt500,
                                            color: blue3F9D,
                                          ),
                                          IconButton(
                                              onPressed: () {
                                                provider.unselectAccessories(
                                                    item.productName,
                                                    provider.accessoriesList);
                                                provider.calculateOrderTotal(
                                                    context);
                                                provider
                                                    .clearPaymentSelections();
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
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 2.80,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                // DECREMENT BUTTON
                                                Consumer<
                                                        SalesExecutiveProvider>(
                                                    builder: (context56, value,
                                                        child) {
                                                  return InkWell(
                                                    onTap: () async {
                                                      await value
                                                          .decrementAccessoriesSale(
                                                              context,
                                                              item.productName);
                                                      value.calculateOrderTotal(
                                                          context);
                                                      value
                                                          .clearPaymentSelections();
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

                                                // MANUAL INPUT FIELD WITH STOCK CHECK
                                                Consumer<
                                                        SalesExecutiveProvider>(
                                                    builder: (context58,
                                                        salesExePro, child) {
                                                  if (item.productSaleQuantity.text != item.salesCount.toString()) {
                                                    item.productSaleQuantity.value = TextEditingValue(
                                                      text: item.salesCount.toString(),
                                                      selection: TextSelection.collapsed(offset: item.salesCount.toString().length),
                                                    );
                                                  }
                                                  return Container(
                                                    key: ValueKey(
                                                        'accessories_${item.productId}'),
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
                                                          'field_${item.productId}'),
                                                      controller: item.productSaleQuantity,
                                                      textAlign:
                                                          TextAlign.center,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      // onChanged: (value) async {
                                                      //   if (value.isEmpty) {
                                                      //     value = '0';
                                                      //   }
                                                      //
                                                      //   final newCount =
                                                      //       int.tryParse(value);
                                                      //
                                                      //   if (newCount == null ||
                                                      //       newCount < 0) {
                                                      //     return;
                                                      //   }
                                                      //
                                                      //   // 🔹 Get route ID
                                                      //   final selectedId =
                                                      //       await PrefsHelper
                                                      //           .getSelectedId();
                                                      //   if (selectedId ==
                                                      //           null ||
                                                      //       selectedId
                                                      //           .isEmpty) {
                                                      //     showWarningSnackBar(
                                                      //         context,
                                                      //         '⚠️ Route ID not found');
                                                      //     return;
                                                      //   }
                                                      //
                                                      //   // 🔹 Get available stock
                                                      //   final int stockCount =
                                                      //       await salesExePro
                                                      //           .getStockCount(
                                                      //     selectedId,
                                                      //     item.productId,
                                                      //   );
                                                      //
                                                      //   // 🔹 Check stock availability
                                                      //   if (newCount <=
                                                      //       stockCount) {
                                                      //     item.salesCount =
                                                      //         newCount;
                                                      //     salesExePro
                                                      //         .calculateOrderTotal(
                                                      //             context);
                                                      //     salesExePro
                                                      //         .clearPaymentSelections();
                                                      //   } else {
                                                      //     salesExePro
                                                      //         .updateValidatedCount(
                                                      //             item,
                                                      //             stockCount);
                                                      //     showWarningSnackBar(
                                                      //       context,
                                                      //       '⚠️ Only $stockCount items available in stock',
                                                      //     );
                                                      //   }
                                                      // },
                                                      onChanged: (value) async {
                                                        if (value.isEmpty) {
                                                          value = '0';
                                                        }

                                                        final newCount = int.tryParse(value);
                                                        if (newCount == null || newCount < 0) return;

                                                        final selectedId = await PrefsHelper.getSelectedId();
                                                        if (selectedId == null || selectedId.isEmpty) {
                                                          showWarningSnackBar(context, '⚠️ Route ID not found');
                                                          return;
                                                        }

                                                        final int stockCount = await salesExePro.getStockCount(
                                                          selectedId,
                                                          item.productId,
                                                        );

                                                        if (newCount <= stockCount) {
                                                          final previousCount = item.salesCount; // 👈 save old count
                                                          item.salesCount = newCount;
                                                          salesExePro.calculateOrderTotal(context);
                                                          salesExePro.clearPaymentSelections();

                                                          // 👇 QR logic: check if this product needs QR scanning
                                                          String productNameTrimmed = item.productName.trim();
                                                          List<String> qrRequiredProducts = [
                                                            "Used Hot & Cool Dispenser",
                                                            "Fresh Hot & Cool Dispenser"
                                                          ];

                                                          bool isQRRequired = qrRequiredProducts.any((qrProduct) =>
                                                              productNameTrimmed
                                                                  .toLowerCase()
                                                                  .contains(qrProduct.trim().toLowerCase()));

                                                          if (isQRRequired && newCount > previousCount) {
                                                            // Only trigger QR when quantity increases
                                                            int addedCount = newCount - previousCount;

                                                            // Remove excess serial numbers if any were already scanned
                                                            // (in case user typed a higher then lower number)
                                                            String productId = item.productId;
                                                            while (
                                                            salesExePro.localSerialNumbers
                                                                .where((s) => s.productId == productId)
                                                                .length > previousCount
                                                            ) {
                                                              for (int i = salesExePro.localSerialNumbers.length - 1; i >= 0; i--) {
                                                                if (salesExePro.localSerialNumbers[i].productId == productId) {
                                                                  salesExePro.localSerialNumbers.removeAt(i);
                                                                  break;
                                                                }
                                                              }
                                                            }

                                                            // Start QR scanning for the added quantity
                                                            if (!salesExePro.isShowingQRDialog) {
                                                              // Create a list of `addedCount` entries for this product
                                                              salesExePro.selectedProductsForQR.clear();
                                                              for (int i = 0; i < addedCount; i++) {
                                                                salesExePro.selectedProductsForQR.add(item);
                                                              }
                                                              salesExePro.currentQRIndex = 0;
                                                              salesExePro.isShowingQRDialog = true;
                                                              salesExePro.notifyListeners();

                                                              if (context.mounted) {
                                                                await salesExePro.showQRDialog(context, salesExePro.accessoriesList);
                                                              }
                                                            }
                                                          } else if (isQRRequired && newCount < previousCount) {
                                                            // 👇 If quantity decreased, remove extra serial numbers
                                                            String productId = item.productId;
                                                            int serialsToRemove = previousCount - newCount;
                                                            for (int i = 0; i < serialsToRemove; i++) {
                                                              for (int j = salesExePro.localSerialNumbers.length - 1; j >= 0; j--) {
                                                                if (salesExePro.localSerialNumbers[j].productId == productId) {
                                                                  salesExePro.localSerialNumbers.removeAt(j);
                                                                  break;
                                                                }
                                                              }
                                                            }
                                                            salesExePro.notifyListeners();
                                                          }

                                                        } else {
                                                          salesExePro.updateValidatedCount(item, stockCount);
                                                          showWarningSnackBar(
                                                            context,
                                                            '⚠️ Only $stockCount items available in stock',
                                                          );
                                                        }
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
                                                }),

                                                // INCREMENT BUTTON
                                                Consumer<
                                                        SalesExecutiveProvider>(
                                                    builder: (context5, value,
                                                        child) {
                                                  return InkWell(
                                                    onTap: value
                                                            .isIncrementingAccessory
                                                        ? null
                                                        : () async {
                                                            await value
                                                                .incrementAccessoriesSale(
                                                                    context,
                                                                    item.productName);
                                                            // await Future.delayed(const Duration(milliseconds: 80));
                                                            // if (value.isShowingQRDialog && context.mounted) {
                                                            //   value.showQRScannerDialog(context, provider.accessoriesList);
                                                            // }
                                                            value
                                                                .calculateOrderTotal(
                                                                    context);
                                                            value
                                                                .clearPaymentSelections();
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
                                      sizedBoxHT20,
                                      const Divider(
                                        color: grey9B9B,
                                        thickness: 1,
                                      ),
                                      Consumer<SalesExecutiveProvider>(
                                          builder: (context58, value1, child) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: <Widget>[
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Sale',
                                                activeColor: blue3F9D,
                                                groupValue: item.plans,
                                                onChanged: (String? value) {
                                                  value1
                                                      .setAccessoriesPaymentPlans(
                                                          item.productName,
                                                          value!);
                                                  provider.calculateOrderTotal(
                                                      context);
                                                },
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Sale',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Facility',
                                                activeColor: blue3F9D,
                                                groupValue: item.plans,
                                                onChanged: (String? value) {
                                                  value1
                                                      .setAccessoriesPaymentPlans(
                                                          item.productName,
                                                          value!);
                                                  provider.calculateOrderTotal(
                                                      context);
                                                },
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Facility',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                              );
                            });
                      }),
                    ],
                  ),
                ),

                ///add product
                Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: PrimaryButton_Widget(
                      text: 'Add other product  +',
                      backgroundColor: blueF3FF,
                      textColor: blue3F9D,
                      height: 41,
                      width: width / 1.1,
                      fontweight: wt400,
                      onPressed: () {
                        // showAddOtherProductDialog2(context);
                        // salesExecutiveProvider.clearAllSelections();
                        callNext(
                            const AddProductScreen_AddEnquirySE(), context);
                      }),
                ),

                ///coupons redeemed
                // const Padding(
                //   padding: EdgeInsets.symmetric(horizontal: 16),
                //   child: CoupenRedeemedContainerWidget(),
                // ),

                // Consumer<SalesExecutiveProvider>(
                //     builder: (context56, value, child) {
                //   return GestureDetector(
                //     onTap: () {
                //       value.toggleDropDown();
                //     },
                //     child: Container(
                //       margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                //       padding:
                //           const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                //       decoration: BoxDecoration(
                //         color: whiteFFFF,
                //         borderRadius: BorderRadius.circular(8),
                //       ),
                //       child: Row(
                //         children: [
                //           Image.asset(
                //             "assets/icons/coupon-percent.png",
                //             height: 20,
                //             width: 20,
                //           ),
                //           sizedBoxWT5,
                //           Expanded(
                //             child: Row(
                //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //               children: [
                //                 const Text_Widget(
                //                   text: "Coupons",
                //                   fontSize: 16,
                //                   fontweight: FontWeight.w500,
                //                 ),
                //                 Icon(value.isDropdown
                //                     ? Icons.keyboard_arrow_up
                //                     : Icons.keyboard_arrow_down)
                //               ],
                //             ),
                //           )
                //         ],
                //       ),
                //     ),
                //   );
                // }),

                ///coupons
                // if (salesExecutiveProvider.isDropdown) ...[
                //   Container(
                //     margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                //     padding:
                //         const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                //     decoration: BoxDecoration(
                //       color: whiteFFFF,
                //       borderRadius: BorderRadius.circular(24),
                //     ),
                //     child: Column(
                //       children: [
                //         Row(
                //           children: [
                //             Text_Widget(
                //               text: 'Manual Coupons ',
                //               fontSize: font16,
                //               fontweight: wt500,
                //               color: blue3F9D,
                //             )
                //           ],
                //         ),
                //         Consumer<SalesExecutiveProvider>(
                //           builder: (context23,salesExPro,child) {
                //             return GridView.builder(
                //               physics: const NeverScrollableScrollPhysics(),
                //               shrinkWrap: true,
                //               itemCount: salesExPro.manualCouponList.length,
                //               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                //                 crossAxisCount: 2,
                //                 childAspectRatio: 1.1,
                //                 mainAxisSpacing: 0,
                //                 crossAxisSpacing: 0,
                //               ),
                //               itemBuilder: (context59, index) {
                //                 var item=salesExPro.manualCouponList[index];
                //                 // final isSelected = salesExecutiveProvider.selectedManualCoupons.contains(index); //check if selected
                //                 return GestureDetector(
                //                   onTap: () {
                //                     salesExPro.manualCouponSelection(index);
                //                   },
                //                   child: Container(
                //                     padding: const EdgeInsets.symmetric(
                //                         horizontal: 5, vertical: 8),
                //                     decoration: BoxDecoration(
                //                       color: whiteFFFF,
                //                       borderRadius: BorderRadius.circular(26),
                //                     ),
                //                     child: Container(
                //                       padding: const EdgeInsets.all(8),
                //                       decoration: BoxDecoration(
                //                         color: item.isSelected! ? blueF3FF : whiteFFFF,
                //                         borderRadius: BorderRadius.circular(8),
                //                         border: Border.all(
                //                             color: item.isSelected!
                //                                 ? blue8ED0
                //                                 : Colors.transparent),
                //                         boxShadow: const [
                //                           BoxShadow(
                //                             color: grey0D0D,
                //                             blurRadius: 1,
                //                             spreadRadius: 1,
                //                           ),
                //                         ],
                //                       ),
                //                       child: Column(
                //                         children: [
                //                           Container(
                //                             height: height / 13,
                //                             width: width,
                //                             decoration: BoxDecoration(
                //                               borderRadius: BorderRadius.circular(15),
                //                               image: const DecorationImage(
                //                                 image:
                //                                     AssetImage('assets/saleExecutive/manualCoupons.png'),
                //                                 fit: BoxFit.cover,
                //                               ),
                //                             ),
                //                             child: Column(
                //                               mainAxisSize: MainAxisSize.min,
                //                               children: [
                //                                 Padding(
                //                                   padding: const EdgeInsets.only(top: 18,left: 48),
                //                                   child: SizedBox(
                //                                     width: width*.15,
                //                                     child: Text_Widget(
                //                                         text: item.name,
                //                                         fontSize: 9,color: Colors.white,fontweight: FontWeight.w600,),
                //                                   ),
                //                                 ),
                //
                //                               ],
                //                             ),
                //                           ),
                //                           sizedBoxHT3,
                //                           Row(
                //                             children: [
                //                               Text_Widget(
                //                                   text: item.name,
                //                                   fontSize: font12),
                //                             ],
                //                           ),
                //                           sizedBoxHT3,
                //                           Row(
                //                             children: [
                //                               Text_Widget(
                //                                 text: '${item.price} AED',
                //                                 fontSize: font12,
                //                                 fontweight: wt500,
                //                               ),
                //                               sizedBoxWT5,
                //                               item.offer=="YES"?
                //                               TextLine_Widget(
                //                                   text: '${item.offerPrice} AED', fontSize: font11):const SizedBox()
                //                             ],
                //                           ),
                //
                //                         ],
                //                       ),
                //                     ),
                //                   ),
                //                 );
                //               },
                //             );
                //           }
                //         ),
                //       ],
                //     ),
                //   ),
                //
                //   // Container(
                //   //   margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                //   //   padding:
                //   //       const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                //   //   decoration: BoxDecoration(
                //   //     color: whiteFFFF,
                //   //     borderRadius: BorderRadius.circular(24),
                //   //   ),
                //   //   child: Column(
                //   //     children: [
                //   //       Row(
                //   //         children: [
                //   //           Text_Widget(
                //   //             text: 'Digital Coupons ',
                //   //             fontSize: font16,
                //   //             fontweight: wt500,
                //   //             color: blue3F9D,
                //   //           )
                //   //         ],
                //   //       ),
                //   //       GridView.builder(
                //   //         physics: NeverScrollableScrollPhysics(),
                //   //         shrinkWrap: true,
                //   //         itemCount: 4,
                //   //         gridDelegate:
                //   //             const SliverGridDelegateWithFixedCrossAxisCount(
                //   //           crossAxisCount: 2,
                //   //           mainAxisSpacing: 0,
                //   //           crossAxisSpacing: 0,
                //   //         ),
                //   //         itemBuilder: (context, index) {
                //   //           final isSelected = salesExecutiveProvider
                //   //               .selectedDigitalCoupons
                //   //               .contains(index);
                //   //           return GestureDetector(
                //   //             onTap: () {
                //   //               salesExecutiveProvider.toggleDigitalCoupon(index);
                //   //             },
                //   //             child: Container(
                //   //               padding: const EdgeInsets.symmetric(
                //   //                   horizontal: 8, vertical: 8),
                //   //               decoration: BoxDecoration(
                //   //                 color: whiteFFFF,
                //   //                 borderRadius: BorderRadius.circular(26),
                //   //               ),
                //   //               child: Container(
                //   //                 padding: const EdgeInsets.all(8),
                //   //                 decoration: BoxDecoration(
                //   //                   color: isSelected ? blueF3FF : whiteFFFF,
                //   //                   borderRadius: BorderRadius.circular(8),
                //   //                   border: Border.all(
                //   //                       color: isSelected
                //   //                           ? blue8ED0
                //   //                           : Colors.transparent),
                //   //                   boxShadow: const [
                //   //                     BoxShadow(
                //   //                       color: grey0D0D,
                //   //                       blurRadius: 1,
                //   //                       spreadRadius: 1,
                //   //                     ),
                //   //                   ],
                //   //                 ),
                //   //                 child: Column(
                //   //                   children: [
                //   //                     Container(
                //   //                       height: height / 13,
                //   //                       decoration: BoxDecoration(
                //   //                         borderRadius: BorderRadius.circular(15),
                //   //                         image: const DecorationImage(
                //   //                           image:
                //   //                               AssetImage('assets/coupen_Img.png'),
                //   //                           fit: BoxFit.cover,
                //   //                         ),
                //   //                       ),
                //   //                     ),
                //   //                     sizedBoxHT3,
                //   //                     Row(
                //   //                       children: [
                //   //                         Text_Widget(
                //   //                             text: '60 bottle + Cooler',
                //   //                             fontSize: font12),
                //   //                       ],
                //   //                     ),
                //   //                     sizedBoxHT3,
                //   //                     Row(
                //   //                       children: [
                //   //                         Text_Widget(
                //   //                           text: '420 AED',
                //   //                           fontSize: font12,
                //   //                           fontweight: wt500,
                //   //                         ),
                //   //                         sizedBoxWT5,
                //   //                         TextLine_Widget(
                //   //                             text: '425 AED', fontSize: font12)
                //   //                       ],
                //   //                     ),
                //   //                     sizedBoxHT3,
                //   //                     Row(
                //   //                       children: [
                //   //                         Text_Widget(
                //   //                           text: '10 Gallon Free',
                //   //                           fontSize: font10,
                //   //                           color: greenC759,
                //   //                         ),
                //   //                       ],
                //   //                     ),
                //   //                   ],
                //   //                 ),
                //   //               ),
                //   //             ),
                //   //           );
                //   //         },
                //   //       ),
                //   //       if (!salesExecutiveProvider.isCouponGenerated)
                //   //         PrimaryButton_Widget(
                //   //           text: "Generate Coupon",
                //   //           width: width,
                //   //           onPressed: () {
                //   //             salesExecutiveProvider.generateCoupon();
                //   //           },
                //   //         ),
                //   //       if (salesExecutiveProvider.isCouponGenerated) ...[
                //   //         Divider(
                //   //           color: greyEBEB,
                //   //         ),
                //   //         Text_Widget(
                //   //           text: "Generated Coupon",
                //   //           fontSize: 12,
                //   //           fontweight: FontWeight.w600,
                //   //           color: grey5454,
                //   //           textAlign: TextAlign.center,
                //   //         ),
                //   //         CouponListWidget(context)
                //   //       ],
                //   //     ],
                //   //   ),
                //   // ),
                // ],

                sizedBoxHT16,
                Container(
                  // margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text_Widget(
                            text: 'Coupons ',
                            fontSize: font16,
                            fontweight: wt500,
                            color: blue3F9D,
                          )
                        ],
                      ),
                      Consumer2<SalesManProvider, SalesExecutiveProvider>(
                          builder: (context84, salesManPro, salesExPro, child) {
                        final totalCoupons = salesManPro.couponsDataList.length;
                        final visibleCount = salesManPro.couponViewMore
                            ? totalCoupons
                            : (totalCoupons > 4 ? 4 : totalCoupons);

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: visibleCount,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                    childAspectRatio: 0.65,
                              ),
                              padding: const EdgeInsets.all(7),
                              itemBuilder: (context, index) {
                                var item = salesManPro.couponsDataList[index];
                                return GestureDetector(
                                  onLongPress: () {
                                    showEditPriceDialog(context, item);
                                  },
                                  onTap: () {
                                    if (item.isSelected) {
                                      salesExPro.clearLocalSerialNumbersForCoupon(item.couponName);
                                      salesExPro.cancelAllQRProcessForCouponNew();
                                    }

                                    if (item.stock <= 0) {
                                      print(
                                          "No stock available for ${item.couponName}");
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "No stock available for ${item.couponName}",
                                            style: GoogleFonts.poppins(
                                                fontSize: 12),
                                          ),
                                          backgroundColor: Colors.red,
                                          duration: Duration(seconds: 2),
                                        ),
                                      );

                                      return;
                                    }

                                    salesExPro.clearSelectedCouponsList();

                                    salesManPro.selectCoupon(item.couponId);
                                    salesExPro.startQRScanningProcessForCouponNew(salesManPro.couponsDataList);
                                    if (salesExPro.isShowingQRDialog) {
                                      salesExPro.showQRScannerDialogForSingleProduct(
                                        context,
                                        salesManPro.couponsDataList,
                                        null,
                                      );
                                    }

                                    // bool hasQRProducts =
                                    //     salesExPro.checkForQRRequiredCoupons(
                                    //   salesManPro.couponsDataList,
                                    // );
                                    // if (hasQRProducts) {
                                    //   salesExPro
                                    //       .startQRScanningProcessForCoupon(
                                    //     productsList:
                                    //         salesManPro.couponsDataList,
                                    //     context: context,
                                    //   );
                                    // }
                                    salesExPro.calculateOrderTotal(context);
                                    salesExPro.clearPaymentSelections();
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: item.isSelected
                                          ? blueF3FF
                                          : whiteFFFF,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: item.isSelected
                                            ? blue8ED0
                                            : Colors.grey.withOpacity(0.2),
                                        width: item.isSelected ? 2 : 1,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: grey0D0D.withOpacity(0.1),
                                          blurRadius: 4,
                                          spreadRadius: 1,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(11),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          // Image container
                                          Expanded(
                                            flex: 3,
                                            child: Container(
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                image: DecorationImage(
                                                  image: NetworkImage(item.couponImage),
                                                  fit: BoxFit.cover,
                                                  onError: (exception, stackTrace) {},
                                                ),
                                              ),
                                            ),
                                          ),
                                          // const SizedBox(height: 3),
                                          // Expanded(
                                          //   flex: 3,
                                          //   child: Container(
                                          //     width: double.infinity,
                                          //     decoration: BoxDecoration(
                                          //       borderRadius:
                                          //           BorderRadius.circular(8),
                                          //       image: DecorationImage(
                                          //         image: AssetImage(couponImages[
                                          //                 item.couponId] ??
                                          //             'assets/coupen_Img.png'),
                                          //         fit: BoxFit.fill,
                                          //       ),
                                          //     ),
                                          //   ),
                                          // ),

                                          const SizedBox(height: 3),
                                          Expanded(
                                            flex: 2,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Text_Widget(
                                                  text: item.couponName,
                                                  maxLine: 2,
                                                  textOverflow:
                                                      TextOverflow.ellipsis,
                                                  fontSize: font12,
                                                ),
                                                Row(
                                                  children: [
                                                    Text_Widget(
                                                      text:
                                                          "${item.couponPrice} ${item.symbol}",
                                                      fontSize: font12,
                                                      fontweight: wt500,
                                                    ),
                                                    sizedBoxWT5,
                                                    if (item.couponOfferPrice >
                                                        0)
                                                      Expanded(
                                                        child: TextLine_Widget(
                                                          text:
                                                              "${item.couponOfferPrice} ${item.symbol}",
                                                          fontSize: font11,
                                                        ),
                                                      ),

                                                    Text_Widget(
                                                      text: "Stock: ${item.stock}",
                                                      fontSize: font10,
                                                      color: Colors.grey,
                                                    ),
                                                  ],
                                                ),
                                                if (item.isSelected)
                                                  GestureDetector(
                                                    onTap: () {}, // Prevent card's onTap
                                                    child: Row(
                                                      children: [
                                                        // InkWell(
                                                        //   onTap: () {
                                                        //     if (!item.isSelected) return;
                                                        //     salesManPro.decrementSalesCouponQuantity(item.couponId);
                                                        //     salesManPro.getCouponController(item.couponId).text =
                                                        //         item.selectedQuantity.toString();
                                                        //     bool hasQRProducts = salesExPro.checkForQRRequiredCoupons(salesManPro.couponsDataList);
                                                        //     if (hasQRProducts) {
                                                        //       salesExPro.startQRScanningProcessForCoupon(
                                                        //         productsList: salesManPro.couponsDataList,
                                                        //         context: context,
                                                        //       );
                                                        //     }
                                                        //     salesExPro.calculateOrderTotal(context);
                                                        //     salesExPro.clearPaymentSelections();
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
                                                          padding: const EdgeInsets.symmetric(horizontal: 4),
                                                          child: Consumer<SalesManProvider>(
                                                              builder: (context, salesManPro, child) {
                                                                return Container(
                                                                  width: 75,
                                                                  height: 28,
                                                                  alignment: Alignment.center,
                                                                  decoration: BoxDecoration(
                                                                    border: Border.all(color: item.isSelected ? blue3F9D : Colors.grey.shade300),
                                                                    borderRadius: BorderRadius.circular(4),
                                                                  ),
                                                                  child: TextFormField(
                                                                    controller: salesManPro.getCouponController(item.couponId),
                                                                    textAlign: TextAlign.center,
                                                                    keyboardType: TextInputType.number,
                                                                    textInputAction: TextInputAction.done,
                                                                    enabled: item.isSelected,
                                                                    decoration: const InputDecoration(
                                                                      border: InputBorder.none,
                                                                      contentPadding: EdgeInsets.zero,
                                                                      isDense: true,
                                                                    ),
                                                                    style: TextStyle(fontSize: font12, fontWeight: wt600, color: blue3F9D),
                                                                    onChanged: (value) async {
                                                                      if (!item.isSelected) return;
                                                                      if (value.isEmpty) return;
                                                                      final int? typed = int.tryParse(value);
                                                                      if (typed == null) return;
                                                                      if (typed == item.selectedQuantity) return;

                                                                      final bool hasStock = await salesManPro.checkCouponStock(context, item, typed);
                                                                      if (!hasStock) {
                                                                        salesManPro.getCouponController(item.couponId).text = item.selectedQuantity.toString();
                                                                        return;
                                                                      }

                                                                      salesManPro.setCouponQtyDirectly(item.couponId, typed, null, context);


                                                                      salesExPro.startQRScanningProcessForCouponNew(salesManPro.couponsDataList);
                                                                      print("🔍 isShowingQRDialog: ${salesExPro.isShowingQRDialog}");

                                                                      if (salesExPro.isShowingQRDialog) {
                                                                        await salesExPro.showQRScannerDialogForSingleProduct(
                                                                          context,
                                                                          salesManPro.couponsDataList,
                                                                          null,
                                                                        );
                                                                      }

                                                                      salesExPro.calculateOrderTotal(context);
                                                                      salesExPro.clearPaymentSelections();
                                                                    },
                                                                  ),
                                                                );
                                                              }),
                                                        ),
                                                        // InkWell(
                                                        //   onTap: () async {
                                                        //     if (!item.isSelected) {
                                                        //         if (!(await salesManPro.checkCouponStock(context, item, 1))) {
                                                        //           return;
                                                        //         }
                                                        //         salesManPro.clearSelectedCoupons();
                                                        //         salesManPro.selectCoupon(item.couponId);
                                                        //     } else {
                                                        //         if (!(await salesManPro.checkCouponStock(context, item, item.selectedQuantity + 1))) {
                                                        //           return;
                                                        //         }
                                                        //         salesManPro.incrementSalesCouponQuantity(item.couponId);
                                                        //     }
                                                        //
                                                        //     bool hasQRProducts = salesExPro.checkForQRRequiredCoupons(salesManPro.couponsDataList);
                                                        //     if (hasQRProducts) {
                                                        //       salesExPro.startQRScanningProcessForCoupon(
                                                        //         productsList: salesManPro.couponsDataList,
                                                        //         context: context,
                                                        //       );
                                                        //     }
                                                        //     salesExPro.calculateOrderTotal(context);
                                                        //     salesExPro.clearPaymentSelections();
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
                                          //
                                          //       // Price row
                                          //       Row(
                                          //         children: [
                                          //           Text_Widget(
                                          //             text:
                                          //                 "${item.couponPrice} ${item.symbol}",
                                          //             fontSize: font12,
                                          //             fontweight: wt500,
                                          //           ),
                                          //           sizedBoxWT5,
                                          //           if (item.couponOfferPrice >
                                          //               0)
                                          //             Expanded(
                                          //               child: TextLine_Widget(
                                          //                 text:
                                          //                     "${item.couponOfferPrice} ${item.symbol}",
                                          //                 fontSize: font11,
                                          //               ),
                                          //             ),
                                          //         ],
                                          //       ),
                                          //     ],
                                          //   ),
                                          // ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                            if (totalCoupons > 4) ...[
                              const SizedBox(height: 10),
                              Container(
                                width: width,
                                margin: const EdgeInsets.symmetric(vertical: 4),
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
                                        : Icons.keyboard_arrow_down_outlined,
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
                      }),
                    ],
                  ),
                ),

                Consumer2<SalesExecutiveProvider, SalesManProvider>(
                    builder: (context56, value1, salesManPro, child) {
                  return !value1.isCreditCustomer
                      ?
                      // value1.currentIndexName != "Corporate Customer"?
                      Container(
                          margin: const EdgeInsets.only(
                              right: 16, left: 16, top: 16),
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
                                    text: 'Payment Type',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                              // Row(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              // children: <Widget>[
                              //   Transform.scale(
                              //     scale: 1.3,
                              //     child: Radio<String>(
                              //       value: 'Cash',
                              //       activeColor: blue8ED0,
                              //       groupValue: value1.salesPaymentType,
                              //       onChanged:(String? value){
                              //         value1.setSelectedPaymentType(value);
                              //       },
                              //     ),
                              //   ),
                              //   Text_Widget(
                              //     text: 'Cash',
                              //     fontSize: font14,
                              //     fontweight: wt600,
                              //   ),
                              //   sizedBoxWT50,
                              //   Transform.scale(
                              //     scale: 1.3,
                              //     child: Radio<String>(
                              //       value: 'Card',
                              //       activeColor: blue8ED0,
                              //       groupValue: value1.salesPaymentType,
                              //       onChanged:(String? value){
                              //         value1.setSelectedPaymentType(value);
                              //       },
                              //     ),
                              //   ),
                              //   Text_Widget(
                              //     text: 'Card',
                              //     fontSize: font14,
                              //     fontweight: wt600,
                              //   ),
                              // ],
                              //                         ),
                              GridView.count(
                                shrinkWrap: true,
                                crossAxisCount: 2,
                                childAspectRatio: 3.5,
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  buildPaymentCheckbox(context, 'Cash'),
                                  buildPaymentCheckbox(context, 'Card'),
                                  // FutureBuilder(
                                  //   future: value1.getJobRole(),
                                  //   builder: (context, snapshot) {
                                  //     if (!snapshot.hasData) return SizedBox();
                                  //     return Visibility(
                                  //       visible: snapshot.data == 'SALESMAN',
                                  //       child: buildPaymentCheckbox(context, 'Coupon'),
                                  //     );
                                  //   },
                                  // ),
                                  buildPaymentCheckbox(context, 'Coupon'),
                                  buildPaymentCheckbox(context, 'Online'),
                                ],
                              ),
                              if (value1.salesPaymentType.isNotEmpty)
                                Column(
                                  children: [
                                    // ----------------------------------------------------
                                    // ⭐ MULTI–COUPON PICKER BUTTON
                                    // ----------------------------------------------------
                                    if (value1.salesPaymentType
                                        .contains("Coupon"))
                                      InkWell(
                                        onTap: () async {
                                          // // ----------------------------------------------------
                                          // // Remove stale customer coupons from selectedCoupons:
                                          // // If a coupon is marked isCustomerCoupon but its ID no
                                          // // longer exists in customerCouponList, remove it.
                                          // // ----------------------------------------------------
                                          // if (value1
                                          //     .selectedCoupons.isNotEmpty) {
                                          //   final validCustomerCouponIds =
                                          //       salesManPro
                                          //           .selectedCustomerCoupons
                                          //           .map((c) => c.id)
                                          //           .toSet();

                                          //   value1.selectedCoupons.removeWhere(
                                          //       (selected) =>
                                          //           selected.isCustomerCoupon &&
                                          //           !validCustomerCouponIds
                                          //               .contains(
                                          //                   selected.couponId));

                                          //   value1.calculateOrderTotal(context);
                                          //   value1.checkGrandTotalAmount(
                                          //       "COUPON_UPDATE", context);
                                          // }

                                          final combinesList = [
                                            ...salesManPro.allCouponsList,
                                            ...salesManPro
                                                .selectedCustomerCoupons
                                          ];

                                          final coupons =
                                              await showMultiCouponDialog(
                                            context,
                                            // salesManPro.allCouponsList, // All available coupons
                                            combinesList, // All available coupons
                                            value1.selectedCoupons,
                                            widget.customerTaxCategory,
                                            salesmanPro,
                                          );

                                          if (coupons != null) {
                                            value1.selectedCoupons = coupons;

                                            value1.calculateOrderTotal(
                                                context); // Recalculate invoice
                                            value1.checkGrandTotalAmount(
                                                "COUPON_UPDATE", context);
                                            value1.notifyListeners();
                                          }
                                        },
                                        child: Container(
                                          width: width * 0.85,
                                          height: 45,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            gradient: LinearGradient(
                                              colors: [
                                                blue0DED,
                                                blue0DED.withOpacity(0.7)
                                              ],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.all(5),
                                                decoration: BoxDecoration(
                                                  color: Colors.white
                                                      .withOpacity(0.2),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                    Icons.local_offer,
                                                    color: Colors.white,
                                                    size: 18),
                                              ),
                                              const SizedBox(width: 12),
                                              Text(
                                                'Select From Coupons',
                                                style: GoogleFonts.poppins(
                                                  color: Colors.white,
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                    const SizedBox(height: 10),

                                    // ----------------------------------------------------
                                    // ⭐ SELECTED COUPONS LIST
                                    // ----------------------------------------------------
                                    ...value1.selectedCoupons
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
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 12, horizontal: 16),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.blue.shade50,
                                                Colors.blue.shade100
                                              ],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.all(10),
                                                decoration: const BoxDecoration(
                                                  color: Colors.white,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                    Icons.local_offer,
                                                    color: Colors.blue,
                                                    size: 20),
                                              ),

                                              const SizedBox(width: 15),

                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      c.couponName,
                                                      style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontSize: 15),
                                                    ),
                                                    Text(
                                                      "Quantity: ${c.redeemedCount}",
                                                      style: const TextStyle(
                                                          color:
                                                              Colors.black54),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              // Text(
                                              //   "${(c.leafPrice * c.redeemedCount).toStringAsFixed(2)}AED",
                                              //   style: const TextStyle(
                                              //       fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blue),
                                              // ),

                                              const SizedBox(width: 10),

                                              InkWell(
                                                onTap: () {
                                                  value1.removeSelectedCoupon(
                                                      index);
                                                  value1.calculateOrderTotal(
                                                      context);
                                                  value1.checkGrandTotalAmount(
                                                      "COUPON_UPDATE", context);
                                                },
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(8),
                                                  decoration:
                                                      const BoxDecoration(
                                                    color: Colors.redAccent,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: const Icon(Icons.close,
                                                      size: 18,
                                                      color: Colors.white),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }),

                                    // ----------------------------------------------------
                                    // ⭐ OTHER PAYMENT FIELDS (Cash, Card)
                                    // ----------------------------------------------------
                                    if (value1.salesPaymentType.length > 1)
                                      ...value1.salesPaymentType
                                          .where(
                                              (payment) => payment != "Coupon")
                                          .map((payment) {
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
                                              controller: value1
                                                      .salesPaymentControllers[
                                                  payment],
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
                                                errorText: payment == "Cash"
                                                    ? value1.errorText1
                                                    : payment == "Card"
                                                        ? value1.errorText2
                                                        : null,
                                                border:
                                                    const OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.all(
                                                          Radius.circular(20)),
                                                  borderSide: BorderSide(
                                                      color: Colors.black12),
                                                ),
                                              ),
                                              onChanged: (value) =>
                                                  value1.checkGrandTotalAmount(
                                                      payment, context),
                                              keyboardType:
                                                  TextInputType.number,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                  ],
                                ),
                            ],
                          ),
                        )
                      : const SizedBox.shrink();
                }),
                Container(
                  margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      sizedBoxHT3,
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
                      Consumer<SalesExecutiveProvider>(
                        builder: (context32, provider, child) {
                          final totalCount = provider.depositQuantity +
                              provider.facilityQuantity;

                          // ------------------------------
                          // COUPON CALCULATIONS (MULTI-COUPON)
                          // ------------------------------
                          int totalCouponUnits = provider.selectedCoupons.fold(
                            0,
                            (sum, c) => sum + c.redeemedCount,
                          );

                          double totalCouponDiscount = totalCouponUnits *
                              double.parse(
                                  provider.enquiryCustomerWaterPriceCt.text);

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // ---------------------------------------
                              // WATER ROW  (apply coupon deduction)
                              // ---------------------------------------
                              if (totalCount != 0)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Water ($totalCount)',
                                        fontSize: font14,
                                      ),

                                      // Water total minus water-price * couponUnits
                                      Text_Widget(
                                        text:
                                            "${((double.parse(provider.enquiryCustomerWaterPriceCt.text) * totalCount) - totalCouponDiscount).toStringAsFixed(2)} AED",
                                        fontSize: font14,
                                      ),
                                    ],
                                  ),
                                ),

                              // ---------------------------------------
                              // FOC WATER
                              // ---------------------------------------
                              if (provider.approvedFocBottles > 0)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text:
                                            'FOC Water (${provider.approvedFocBottles})',
                                        fontSize: font14,
                                      ),
                                      Text_Widget(
                                        text: "0.0 AED",
                                        fontSize: font14,
                                      ),
                                    ],
                                  ),
                                ),

                              // ---------------------------------------
                              // COUPON SUMMARY ROW
                              // ---------------------------------------
                              // Visibility(
                              //   visible: totalCouponUnits > 0,
                              //   child: Padding(
                              //     padding: const EdgeInsets.only(bottom: 4),
                              //     child: Row(
                              //       mainAxisAlignment: MainAxisAlignment.end,
                              //       children: [
                              //         Text_Widget(
                              //           text: "Coupon ($totalCouponUnits)",
                              //           fontSize: font14,
                              //         ),
                              //         // Uncomment if you want amount shown:
                              //         // const SizedBox(width: 4),
                              //         // Text_Widget(
                              //         //   text: "-${totalCouponDiscount.toStringAsFixed(2)} AED",
                              //         //   fontSize: font14,
                              //         //   fontweight: FontWeight.w600,
                              //         // ),
                              //       ],
                              //     ),
                              //   ),
                              // ),
                              Visibility(
                                visible: totalCouponUnits > 0,
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Column(
                                    children: provider.selectedCoupons.map((coupon) {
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
                                  ),
                                ),
                              ),
                              // ---------------------------------------
                              // FIVE GALLON – DEPOSIT
                              // ---------------------------------------
                              if (provider.depositQuantity != 0)
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text:
                                          'Five Gallon - Deposit (${provider.depositQuantity})',
                                      fontSize: font14,
                                    ),
                                    Text_Widget(
                                      text:
                                          '${(provider.depositQuantity * provider.fiveGallonBottlePrice).toStringAsFixed(2)} AED',
                                      fontSize: font14,
                                    ),
                                  ],
                                ),

                              // ---------------------------------------
                              // FIVE GALLON – FACILITY
                              // ---------------------------------------
                              if (provider.facilityQuantity != 0)
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text:
                                          'Five Gallon - Facility (${provider.facilityQuantity})',
                                      fontSize: font14,
                                    ),
                                    Text_Widget(
                                      text: '0 AED',
                                      fontSize: font14,
                                    ),
                                  ],
                                ),
                            ],
                          );
                        },
                      ),

                      Consumer2<SalesExecutiveProvider, SalesManProvider>(
                          builder: (context3, provider, salesmanPro, child) {
                        return provider.petBottleList
                                    .where((product) => product.isSelected)
                                    .toList()
                                    .isNotEmpty ||
                                salesmanPro.getSelectedCouponItems().isNotEmpty
                            ? Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  children: [
                                    Container(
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
                            : const SizedBox.shrink();
                      }),
                      sizedBoxHT5,
                      // Consumer<SalesExecutiveProvider>(
                      //     builder: (context3,provider,child) {
                      //     return ListView.builder(
                      //       shrinkWrap: true,
                      //       itemCount:provider.petBottleList.where((product) => product.isSelected).length,
                      //       itemBuilder: (BuildContext context55,int index) {
                      //         var item=provider.petBottleList.where((product) => product.isSelected).toSet().toList()[index];
                      //         return Padding(
                      //           padding: const EdgeInsets.only(top: 5),
                      //           child: Row(
                      //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //             children: [
                      //               Text_Widget(
                      //                 text: "${item.productName}(${item.salesCount})",
                      //                 fontSize: font14,
                      //               ),
                      //               Text_Widget(
                      //                 text: "${item.price*item.salesCount} AED",
                      //                 fontSize: font14,
                      //               ),
                      //             ],
                      //           ),
                      //         );
                      //       }
                      //     );
                      //   }
                      // ),
                      Consumer<SalesExecutiveProvider>(
                        builder: (context3, provider, child) {
                          return ListView.builder(
                            shrinkWrap: true,
                            itemCount: provider.petBottleList
                                .where((product) => product.isSelected)
                                .toList()
                                .length,
                            itemBuilder: (BuildContext context55, int index) {
                              final item = provider.petBottleList
                                  .where((product) => product.isSelected)
                                  .toList()[index];
                              final totalPrice = (item.price * item.salesCount)
                                  .toStringAsFixed(2);

                              return Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text_Widget(
                                        text:
                                            "${item.productName} - Sale (${item.salesCount})",
                                        fontSize: font14,
                                      ),
                                    ),
                                    Text_Widget(
                                      text: "$totalPrice AED",
                                      fontSize: font14,
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context3, provider, child) {
                        return ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: provider.accessoriesList
                                .where((product) => product.isSelected)
                                .length,
                            itemBuilder: (BuildContext context55, int index) {
                              var item = provider.accessoriesList
                                  .where((product) => product.isSelected)
                                  .toSet()
                                  .toList()[index];
                              return Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text_Widget(
                                        text:
                                            "${item.productName}-${item.plans}(${item.salesCount})",
                                        // text: '60 bottle + Cooler Coupon',
                                        fontSize: font14,
                                      ),
                                    ),
                                    Text_Widget(
                                      text: item.plans == 'Facility'
                                          ? '0 AED'
                                          : "${item.price * item.salesCount} AED",
                                      fontSize: font14,
                                    ),
                                  ],
                                ),
                              );
                            });
                      }),
                      if (salesExecutiveProvider.approvedFocBottles > 0)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:
                                    'FOC Bottle (${salesExecutiveProvider.approvedFocBottles})',
                                fontSize: font14,
                              ),
                              Text_Widget(
                                text: "0.0 AED",
                                fontSize: font14,
                              ),
                            ],
                          ),
                        ),
                      if (salesExecutiveProvider.approvedMarketingFocBottles >
                          0)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text:
                                    'M-FOC Bottle (${salesExecutiveProvider.approvedMarketingFocBottles})',
                                fontSize: font14,
                              ),
                              Text_Widget(
                                text: "0.0 AED",
                                fontSize: font14,
                              ),
                            ],
                          ),
                        ),
                      sizedBoxHT5,
                      Consumer<SalesManProvider>(
                          builder: (context33, salesmanPro, child) {
                        return salesmanPro.getSelectedCouponItems().isNotEmpty
                            ? Padding(
                                padding: const EdgeInsets.only(bottom: 10),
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
                                                text: '${item.couponName} (${item.selectedQuantity})',
                                                fontSize: font13,
                                                fontweight: FontWeight.w400,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: '${(item.couponPrice * item.selectedQuantity).toStringAsFixed(2)} AED',
                                              fontSize: font13,
                                            )
                                          ],
                                        ),
                                      );
                                    }),
                              )
                            : const SizedBox.shrink();
                      }),

                      sizedBoxHT5,
                      const Divider(
                        color: grey9B9B,
                        thickness: 1,
                      ),
                      sizedBoxHT3,
                      Consumer<SalesExecutiveProvider>(
                        builder: (context56, provider, child) {
                          return Column(
                            children: [
                              // Show Subtotal and VAT breakdown ONLY for EXCLUDING customers
                              if ((widget.customerTaxCategory == "EXCLUDING" ||
                                      (widget.customerTaxCategory.isEmpty ||
                                          widget.customerTaxCategory == "")) &&
                                  provider.taxableTotal > 0) ...[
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
                                          '${(provider.saleGrandTotalAmount - provider.vatValue).toStringAsFixed(2)} AED',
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
                                          '${provider.vatValue.toStringAsFixed(2)} AED',
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                                if (provider.depositTotal > 0) ...[
                                  sizedBoxHT5,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Deposit (No VAT)',
                                        fontSize: font14,
                                        fontweight: wt500,
                                      ),
                                      Text_Widget(
                                        text:
                                            '${provider.depositTotal.toStringAsFixed(2)} AED',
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
                                        '${provider.saleGrandTotalAmount.toStringAsFixed(2)} AED',
                                    fontSize: font14,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                sizedBoxHT15,
                // PrimaryButton_Widget(
                //     text: 'Gesdadast OTP',
                //     width: width / 1.1,
                //     onPressed: () async {
                //       await salesExecutiveProvider.allSerialNumbersAdd();
                //     }
                // ),
                Consumer3<SalesExecutiveProvider, SalesManProvider,
                        AuthProviderForSalesMan>(
                    builder:
                        (context23, provider, salesmanPro, authPro, child) {
                  // provider.isContinueEnquiry=false;
                  return provider.petBottleList
                              .where((product) => product.isSelected)
                              .isNotEmpty ||
                          provider.accessoriesList
                              .where((product) => product.isSelected)
                              .isNotEmpty ||
                          (provider.depositQuantity != 0 ||
                              provider.facilityQuantity != 0)
                      ? Padding(
                          padding: const EdgeInsets.only(
                              top: 16, left: 16, right: 16),
                          child: provider.isContinueEnquiry
                              ? const SizedBox(
                                  height: 28,
                                  width: 28,
                                  child: CircularProgressIndicator(
                                    color: blue0DED,
                                  ))
                              : PrimaryButton_Widget(
                                  text: 'Get OTP',
                                  width: width / 1.1,
                                  onPressed: () => runOnce(() async {
                                    bool hasValidationErrors = false;
                                    if (provider.petBottleList.any((element) =>
                                        element.isSelected &&
                                        element.plans.isEmpty)) {
                                      showSnackbar(context,
                                          "Please select pet bottle sale type");
                                      hasValidationErrors = true;
                                    }

                                    if (provider.accessoriesList.any(
                                        (element) =>
                                            element.isSelected &&
                                            element.plans.isEmpty)) {
                                      showSnackbar(context,
                                          "Please select accessories sale type");
                                      hasValidationErrors = true;
                                    }

                                    if (provider.salesPaymentType.isEmpty &&
                                        provider.isCreditCustomer == false) {
                                      showSnackbar(context,
                                          "Please select payment type");
                                      hasValidationErrors = true;
                                    }
                                    // Validate coupon selection if "Coupon" is selected
                                    if (provider.salesPaymentType
                                        .contains("Coupon")) {
                                      // if (provider.selectedCoupons.isNotEmpty) {
                                      //   final validCustomerCouponIds =
                                      //       salesmanPro.selectedCustomerCoupons
                                      //           .map((c) => c.id)
                                      //           .toSet();

                                      //   provider.selectedCoupons.removeWhere(
                                      //       (selected) =>
                                      //           selected.isCustomerCoupon &&
                                      //           !validCustomerCouponIds
                                      //               .contains(
                                      //                   selected.couponId));

                                      //   provider.calculateOrderTotal(context);
                                      //   provider.checkGrandTotalAmount(
                                      //       "COUPON_UPDATE", context);
                                      // }
                                      // 1️⃣ No coupon selected
                                      if (provider.selectedCoupons.isEmpty) {
                                        showOverlayNotification(
                                          context,
                                          'Please select at least one coupon',
                                          Colors.black,
                                        );
                                        hasValidationErrors = true;
                                      } else {
                                        // 2️⃣ Check if any selected coupon has ZERO quantity
                                        bool hasZeroQty = provider
                                            .selectedCoupons
                                            .any((c) => c.redeemedCount == 0);

                                        if (hasZeroQty) {
                                          showSnackbar(context,
                                              "Coupon quantity cannot be zero");
                                          hasValidationErrors = true;
                                        }
                                      }
                                    }

                                    if (provider.checkGrandAmountEqual) {
                                      showSnackbar(context,
                                          "The entered amount does not match the total amount");
                                      hasValidationErrors = true;
                                    }
                                    //   bool isStockSufficient = await provider.checkStockAndShowAlert(context);
                                    // if (!hasValidationErrors) {
                                    //  if (!isStockSufficient) {
                                    //    showStockWarningDialog(
                                    //      context: context,
                                    //      message: "Low stock warning!",
                                    //      onContinue: () {
                                    //        if (authPro.fixedOtpList.contains("8590022047")){
                                    //          callNextReplacement(NewAgreementOtpScreenForSalesScreen(phoneNumber:"8590022047", docId: docId, customerId: customerId, fromWhere: fromWhere, userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId, route: route,), context);
                                    //        }else{
                                    //          salesmanPro.sendOTPForNewAgreement(context,provider.enquiryCustomerPhoneCt.text,'',docId,customerId,fromWhere,userId,userName,userPhone,region,regionId,route);
                                    //        }
                                    //      },
                                    //    );
                                    // }
                                    // }
                                    final bool seStockOk = await provider.checkStockAvailabilityForSalesExecutive(context);
                                    if (!seStockOk) return;
                                    if (!hasValidationErrors) {
                                      if (authPro.fixedOtpList.contains("8590022047")) {
                                        print("ifsectoin,,");
                                        callNextReplacement(
                                            NewAgreementOtpScreenForSalesScreen(
                                              phoneNumber: "8590022047",
                                              docId: widget.docId,
                                              customerId: widget.customerId,
                                              fromWhere: widget.fromWhere,
                                              userId: widget.userId,
                                              userName: widget.userName,
                                              userPhone: widget.userPhone,
                                              customerPhone: widget.customerPhone,
                                              region: widget.region,
                                              regionId: widget.regionId,
                                              route: widget.route,
                                              taskId: widget.taskId,
                                              enquiryId: widget.docId,
                                              isFromTask: widget.isFromTask,
                                              callType: widget.callType,
                                            ),
                                            context);
                                      } else {
                                        print('elseeeeeeeeeeeeeee');
                                        salesmanPro.sendOTPForNewAgreement(
                                            context,
                                            provider
                                                .enquiryCustomerPhoneCt.text,
                                            '',
                                            widget.docId,
                                            widget.customerId,
                                            widget.fromWhere,
                                            widget.userId,
                                            widget.userName,
                                            widget.userPhone,
                                            widget.region,
                                            widget.regionId,
                                            widget.route,
                                            widget.taskId,
                                            widget.isFromTask,
                                            null);
                                      }
                                    }
                                  }),
                                ),
                        )
                      : const SizedBox.shrink();
                }),
                sizedBoxHT20,
              ],
            );
          }),
        ),
      ),
    );
  }

  Future<List<SelectedCouponModel>?> showMultiCouponDialog(
    BuildContext context,
    List<CouponPurchaseModel> couponList,
    List<SelectedCouponModel> alreadySelected,
    String? customerTaxCategory,
    SalesManProvider salesManProvider,
  ) {
    TextEditingController countController = TextEditingController();
    CouponPurchaseModel? selectedCoupon;

    // Load previous selections into dialog
    List<SelectedCouponModel> selectedCoupons = alreadySelected
        .map(
          (c) => SelectedCouponModel(
            couponId: c.couponId,
            couponName: c.couponName,
            leafCount: c.leafCount,
            leafPrice: c.leafPrice,
            redeemedCount: c.redeemedCount,
            currentStock: c.currentStock,
            totalLeaf: c.totalLeaf,
          ),
        )
        .toList();

    return showDialog<List<SelectedCouponModel>>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              title: const Text(
                "Select Coupons",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // --------------------------
                    // COUPON DROPDOWN
                    // --------------------------
                    DropdownButtonFormField<CouponPurchaseModel>(
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: "Choose Coupon",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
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
                          items.add(const DropdownMenuItem<CouponPurchaseModel>(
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
                          items.add(const DropdownMenuItem<CouponPurchaseModel>(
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

                    // --------------------------
                    // COUPON COUNT
                    // --------------------------
                    TextField(
                      controller: countController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Enter No. of Coupons",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // --------------------------
                    // ADD BUTTON
                    // --------------------------
                    Consumer<SalesExecutiveProvider>(
                        builder: (contextsss, excePro, chiild) {
                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.add),
                          label: const Text("Add Coupon"),
                          onPressed: () {
                            if (selectedCoupon == null ||
                                countController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text("Select a coupon and enter count"),
                                ),
                              );
                              return;
                            }

                            int qty = int.parse(countController.text);

                            // NEW VALIDATION
                            if (qty <= 0) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        "Coupon count must be greater than 0")),
                              );
                              return; // stop dialog close
                            }
                            // ---------------------------------------------------
                            // 🔥 SAME VALIDATION AS BEFORE
                            // TOTAL COUPON UNITS MUST NOT EXCEED TOTAL WATER COUNT
                            // ---------------------------------------------------

                            // Total water delivered today
                            int totalWaterCount = excePro.depositQuantity +
                                excePro.facilityQuantity;

                            // Current total coupons already selected
                            int currentTotal = selectedCoupons.fold(
                              0,
                              (sum, c) => sum + c.redeemedCount,
                            );

                            // If editing an existing coupon, remove previous quantity
                            int previousQty = 0;
                            int existingIndex = selectedCoupons.indexWhere(
                              (e) => e.couponId == selectedCoupon!.id,
                            );

                            if (existingIndex != -1) {
                              previousQty =
                                  selectedCoupons[existingIndex].redeemedCount;
                            }

                            int newTotal = currentTotal - previousQty + qty;

                            if (newTotal > totalWaterCount) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "Total coupons cannot exceed water count ($totalWaterCount)",
                                  ),
                                ),
                              );
                              return;
                            }

                            // ---------------------------------------------------
                            // CUSTOMER COUPON STOCK VALIDATION
                            // ---------------------------------------------------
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
                                return;
                              }
                            }

                            // ---------------------------------------------------
                            // PROCEED WITH ADD / UPDATE LOGIC
                            // ---------------------------------------------------
                            if (existingIndex != -1) {
                              // Update qty AND refresh currentStock from source coupon
                              selectedCoupons[existingIndex].redeemedCount =
                                  qty;
                              selectedCoupons[existingIndex].currentStock =
                                  selectedCoupon!.currentStock;
                            } else {
                              selectedCoupons.add(
                                SelectedCouponModel(
                                  couponId: selectedCoupon!.id,
                                  couponName: selectedCoupon!.couponName,
                                  leafCount: selectedCoupon!.leafCount,
                                  // leafPrice: selectedCoupon!.price / selectedCoupon!.leafCount,
                                  leafPrice:
                                      salesManProvider.calculateLeafPrice(
                                          selectedCoupon!, customerTaxCategory),
                                  redeemedCount: qty,
                                  isCustomerCoupon:
                                      selectedCoupon!.isCustomerCoupon,
                                  currentStock: selectedCoupon!.currentStock,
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

                    const SizedBox(height: 16),

                    // --------------------------
                    // SELECTED COUPON LIST
                    // --------------------------
                    Flexible(
                      child: selectedCoupons.isEmpty
                          ? const SizedBox.shrink()
                          : ListView.builder(
                              shrinkWrap: true,
                              itemCount: selectedCoupons.length,
                              itemBuilder: (context, index) {
                                final c = selectedCoupons[index];

                                return Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: ListTile(
                                    title: Text(
                                      "${c.couponName} × ${c.redeemedCount}",
                                    ),
                                    subtitle: Text(
                                      "Total: ${(c.leafPrice * c.redeemedCount).toStringAsFixed(2)}AED",
                                    ),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.delete,
                                          color: Colors.red),
                                      onPressed: () {
                                        setState(() {
                                          selectedCoupons.removeAt(index);
                                        });
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, null),
                  child: const Text("Cancel"),
                ),
                Consumer<SalesExecutiveProvider>(
                    builder: (context33, excePro, ccj) {
                  return ElevatedButton(
                    onPressed: () {
                      // ---------------------------------------------
                      //  AUTO-ADD LAST SELECTED COUPON (if valid)
                      // ---------------------------------------------
                      if (selectedCoupon != null &&
                          countController.text.trim().isNotEmpty) {
                        int qty = int.parse(countController.text);
                        // NEW VALIDATION
                        if (qty <= 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    "Coupon count must be greater than 0")),
                          );
                          return; // stop dialog close
                        }
                        // Total water delivered today
                        int totalWaterCount =
                            excePro.depositQuantity + excePro.facilityQuantity;

                        // Current total coupons already selected
                        int currentTotal = selectedCoupons.fold(
                          0,
                          (sum, c) => sum + c.redeemedCount,
                        );

                        // Check if it's an update
                        int previousQty = 0;
                        int existingIndex = selectedCoupons.indexWhere(
                          (e) => e.couponId == selectedCoupon!.id,
                        );
                        if (existingIndex != -1) {
                          previousQty =
                              selectedCoupons[existingIndex].redeemedCount;
                        }

                        int newTotal = currentTotal - previousQty + qty;

                        // VALIDATION
                        if (newTotal > totalWaterCount) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Total coupons cannot exceed water count ($totalWaterCount)",
                              ),
                            ),
                          );
                          return;
                        }

                        // CUSTOMER COUPON STOCK VALIDATION
                        if (selectedCoupon!.isCustomerCoupon) {
                          int totalCurrentStock = selectedCoupon!.currentStock;
                          log("totalCurrentStock $totalCurrentStock and qty $qty");

                          if (qty > totalCurrentStock) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    "You can only redeem ${selectedCoupon!.currentStock} more for this coupon"),
                              ),
                            );
                            return;
                          }
                        }

                        // ADD / UPDATE LOGIC
                        if (existingIndex != -1) {
                          // Update qty AND refresh currentStock from source coupon
                          selectedCoupons[existingIndex].redeemedCount = qty;
                          selectedCoupons[existingIndex].currentStock =
                              selectedCoupon!.currentStock;
                        } else {
                          selectedCoupons.add(
                            SelectedCouponModel(
                              couponId: selectedCoupon!.id,
                              couponName: selectedCoupon!.couponName,
                              leafCount: selectedCoupon!.leafCount,
                              // leafPrice: selectedCoupon!.price / selectedCoupon!.leafCount,
                              leafPrice: salesManProvider.calculateLeafPrice(
                                  selectedCoupon!, customerTaxCategory),
                              redeemedCount: qty,
                              isCustomerCoupon:
                                  selectedCoupon!.isCustomerCoupon,
                              currentStock: selectedCoupon!.currentStock,
                              totalLeaf: selectedCoupon!.totalLeaf,
                            ),
                          );
                        }
                      }

                      // Close with final list
                      Navigator.pop(context, selectedCoupons);
                    },
                    child: const Text("Done"),
                  );
                }),
              ],
            );
          },
        );
      },
    );
  }
}

Widget CouponListWidget(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return Container(
    margin: const EdgeInsets.symmetric(vertical: 8),
    width: width,
    decoration: BoxDecoration(
      color: Colors.white,
      image: const DecorationImage(
        image: AssetImage("assets/images/bg.png"),
        fit: BoxFit.cover,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding:
          EdgeInsets.symmetric(horizontal: width / 30, vertical: height / 50),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sizedBoxHT10,
                Text_Widget(
                  text: "ID - 98754258",
                  fontSize: 14,
                  fontweight: FontWeight.w400,
                  color: black1111,
                ),
                sizedBoxHT5,
                Text_Widget(
                  text: "Coupon",
                  fontSize: 36,
                  fontweight: FontWeight.w600,
                  color: black1111,
                  textOverflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 3),
                Text_Widget(
                  text: "60 5gal Bottles",
                  fontSize: 16,
                  fontweight: FontWeight.w600,
                  color: black1111,
                  textOverflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text_Widget(
                  text: "58 Coupons (Save AED 57)",

                  fontSize: 10.5,
                  fontweight: FontWeight.w400,
                  color: Colors.black54,
                  // textOverflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Right Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.only(right: 30),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    color: Color(0xffD64700),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "10 Bottles Free",
                      color: Colors.white,
                      fontSize: 12,
                      fontweight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "420 AED",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: blue3F9D,
                ),
              ),
              Text(
                "325 AED",
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: blue3F9D,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget buildPaymentCheckbox(BuildContext context, String paymentType) {
  return Consumer<SalesExecutiveProvider>(
      builder: (context32, provider, child) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Transform.scale(
          scale: 1.2,
          child: Checkbox(
            value: provider.salesPaymentType.contains(paymentType),
            activeColor: Colors.blue,
            onChanged: (bool? value) {
              if (paymentType == 'Coupon') provider.clearSelectedCouponsList();
              provider.setSelectedPaymentType(paymentType);
              if (!value! && provider.salesPaymentType.length > 1) {
                provider.checkGrandTotalAmount(
                  paymentType,
                  context,
                );
              }
              if (paymentType == 'Coupon') {
                provider.calculateOrderTotal(context);
                provider.checkGrandTotalAmount(
                  paymentType,
                  context,
                );
              }
              if (paymentType == 'Online') {
                if (value == true) {
                  showBankTransferDialogExecutive(context, provider);
                } else {
                  provider.bankTransferTypeNew = null;
                  provider.bankTransferAmountNew = 0.0;
                  provider.checkGrandTotalAmount(paymentType, context);
                }
              }
              if (paymentType == 'Card') {
                if (value == true) {
                  showCardPaymentDialogExecutive(context, provider);
                } else {
                  provider.cardTypeNew = null;
                  provider.checkGrandTotalAmount(paymentType, context);
                }
              }
            },
          ),
        ),
        Text(paymentType,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      ],
    );
  });
}

void showEditPriceDialog(
  BuildContext context,
  CouponDetailsModel item,
) {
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
                provider.notifyListeners();

                // provider.salesDetailsGrandTotalSum(customerData);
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
Future<void> showBankTransferDialogExecutive(
    BuildContext context,
    SalesExecutiveProvider provider,
    ) {
  final List<String> bankTypes = ['Payment Link', 'Insta Shop', 'Bank Transfer'];
  String? selectedType = provider.bankTransferTypeNew;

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
          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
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
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 14), // ← reduced
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Top Icon (smaller)
                      Container(
                        height: 52, // ← reduced from 70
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
                          size: 26, // ← reduced
                        ),
                      ),
                      const SizedBox(height: 12), // ← reduced

                      // Title
                      Text_Widget(
                        text: "Online",
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                      const SizedBox(height: 4), // ← reduced
                      Text(
                        "Choose your preferred payment method",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 16), // ← reduced

                      // Section Title
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Select Payment Method',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ),
                      const SizedBox(height: 10), // ← reduced

                      // Payment Options
                      ...bankTypes.map((t) {
                        final bool isSelected = selectedType == t;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedType = t;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.only(bottom: 10), // ← reduced
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 12, // ← reduced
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
                                Container(
                                  height: 40, // ← reduced
                                  width: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? Colors.white.withOpacity(.18)
                                        : Colors.blue.shade50,
                                  ),
                                  child: Icon(
                                    bankTypeIcons[t],
                                    color: isSelected ? Colors.white : blue0DED,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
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
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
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

                      const SizedBox(height: 12), // ← reduced

                      // Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 13), // ← reduced
                                side: BorderSide(color: Colors.grey.shade400),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                provider.setSelectedPaymentType('Online');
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
                              height: 46, // ← reduced from 52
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
                                  provider.checkGrandTotalAmount('Online', context);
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

Future<void> showCardPaymentDialogExecutive(
  BuildContext context,
  SalesExecutiveProvider provider,
) {
  final List<String> cardTypes = ['NETWORK PAYMENT', 'ADCB MERCHANT'];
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
            insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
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
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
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
                                Container(
                                  height: 40,
                                  width: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? Colors.white.withOpacity(.18)
                                        : Colors.blue.shade50,
                                  ),
                                  child: Icon(
                                    cardTypeIcons[t],
                                    color: isSelected ? Colors.white : blue0DED,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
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
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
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
                                padding: const EdgeInsets.symmetric(vertical: 13),
                                side: BorderSide(color: Colors.grey.shade400),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              onPressed: () {
                                provider.setSelectedPaymentType('Card');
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
                                  provider.checkGrandTotalAmount('Card', context);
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