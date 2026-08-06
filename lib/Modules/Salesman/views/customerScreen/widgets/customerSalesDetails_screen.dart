// ignore_for_file: curly_braces_in_flow_control_structures, avoid_print, deprecated_member_use

import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Constants/NewAgreementOtpScreenForSales_screen.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Models/couponModel.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Services/PrefsHelper.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/TextLine_widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/controller/serviceAgreementControllerForSE.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/AgreementRecieptScreen.dart';
import '../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addProductScreen_AddEnquirySE.dart';
import '../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/salesDetailsScreen_AddEnquirySE.dart';
import '../../../controllers/authProviderForSalesMan.dart';
import '../../../controllers/salesManProvider.dart';
import '../../../models/CouponListModel.dart';
import 'package:riviere/Modules/Salesman/models/selectedCoupon_model.dart';

class CustomerSalesDetailsScreen extends StatefulWidget {
  String userId,
      userName,
      userPhone,

      region,
      regionId,
      route,
      fromWhere,
      loginUserType,
      customerId;
  String docId, fromAddedEnquiry, customerCategory, taskId;
  final CustomerDetailsModel customerData;
  CustomerSalesDetailsScreen({
    super.key,
    required this.docId,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    required this.route,
    required this.fromWhere,
    required this.loginUserType,
    required this.customerId,
    required this.fromAddedEnquiry,
    required this.customerCategory,
    required this.taskId,
    required this.customerData,
  });

  @override
  State<CustomerSalesDetailsScreen> createState() =>
      _CustomerSalesDetailsScreenState();
}

class _CustomerSalesDetailsScreenState
    extends State<CustomerSalesDetailsScreen> {
  Map<String, String> couponImages = {};
  bool isLoaded = false;
  @override
  // void initState() {
  //   super.initState();
  //   // Call async functions after first frame is built
  //   WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
  //     final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
  //     final salesExePro = Provider.of<SalesExecutiveProvider>(context, listen: false);
  //     salesmanPro.fetchCouponsStaff(widget.userId);
  //     // Only fetch if list is empty to prevent unnecessary calls
  //     if (salesmanPro.allCouponsList.isEmpty) {
  //       salesmanPro.getAllCoupons();
  //     }
  //     // Call fetch status for Marketing FOC
  //     salesExePro.fetchMarketingFocRequestStatus(widget.customerId);
  //      salesExePro.fetchFocRequestStatus(widget.customerId);
  //
  //     // Clear coupon controller if "Coupon" is not selected in payment type
  //     if (!salesExePro.salesPaymentType.contains("Coupon")) {
  //       salesExePro.salesPaymentControllers['Coupon']?.clear();
  //     }
  //   });
  //   loadCoupons
  // }
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
      final salesExePro =
          Provider.of<SalesExecutiveProvider>(context, listen: false);
      salesmanPro.clearSelectedCouponsInitial();

      if (salesmanPro.allCouponsList.isEmpty) {
        await salesmanPro.getAllCoupons();
      }
      salesmanPro.fetchCouponsStaff(widget.userId);

      await salesmanPro.getFiveGallonProductId();

      salesExePro.fetchMarketingFocRequestStatus(widget.customerId);
      salesExePro.fetchFocRequestStatus(widget.customerId);
      salesExePro.fetchPetBottleFocStatus(widget.customerId);
      salesExePro.clearAllWaterQuantities();

      if (!salesExePro.salesPaymentType.contains("Coupon")) {
        salesExePro.salesPaymentControllers['Coupon']?.clear();
      }

      // loadCoupons();
      salesExePro.calculateOrderTotal(context);
    });
  }

  void loadCoupons() async {
    final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
    for (var item in salesmanPro.couponsDataList) {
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
      folder = 'fujairah'; // ← Changed to lowercase
    } else if (region.contains('al barsha')) {
      folder = 'al_barsha'; // ← Changed to lowercase
    } else if (region.contains('test region')) {
      folder = 'Test_region'; // ← Changed to lowercase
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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final homeProvider =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    SalesManProvider salesmanPro =
        Provider.of<SalesManProvider>(context, listen: true);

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
                          )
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
                                      final prefs =
                                          await SharedPreferences.getInstance();
                                      // final staffRouteId = prefs.getStringList('routeId');
                                      final selectedId =
                                          await PrefsHelper.getSelectedId();

                                      await provider.decreaseDepositQuantity(
                                          context, selectedId, productId!);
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
                                        final int? newVal = int.tryParse(value);
                                        final prefs = await SharedPreferences
                                            .getInstance();
                                        final selectedId =
                                            await PrefsHelper.getSelectedId();
                                        // final stockId = staffRouteId!.first;
                                        final productId =
                                            salesManPro.fiveGallonProductId;

                                        if (newVal != null) {
                                          await provider.setDepositQuantity(
                                              context,
                                              newVal,
                                              selectedId,
                                              productId!);
                                          provider.calculateOrderTotal(context);
                                        } else {
                                          provider.clearDepositQuantity();
                                          provider.calculateOrderTotal(context);
                                        }
                                        // final int? newVal = int.tryParse(value);
                                        // final prefs =
                                        //     await SharedPreferences.getInstance();
                                        // final staffRouteId =
                                        //     prefs.getStringList('routeId');
                                        // final stockId = staffRouteId!.first;
                                        // final productId = provider
                                        //     .fiveGallonList.first.productId;
                                        //
                                        // if (newVal != null) {
                                        //   await provider.setDepositQuantity(
                                        //       context23,
                                        //       newVal,
                                        //       stockId,
                                        //       productId);
                                        //   provider.calculateOrderTotal(context23);
                                        // } else {
                                        //   provider.clearDepositQuantity();
                                        //   provider.calculateOrderTotal(context23);
                                        // }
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

                                      final prefs =
                                          await SharedPreferences.getInstance();
                                      // final staffRouteId = prefs.getStringList('routeId');
                                      final selectedId =
                                          await PrefsHelper.getSelectedId();

                                      print("useerid" + widget.userId);
                                      print(selectedId);
                                      print("selectedId");
                                      await provider.increaseDepositQuantity(
                                          context, selectedId, productId!);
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
                                    final prefs =
                                        await SharedPreferences.getInstance();
                                    // final staffRouteId = prefs.getStringList('routeId');
                                    final selectedId =
                                        await PrefsHelper.getSelectedId();

                                    await provider.decreaseFacilityQuantity(
                                        context, selectedId, productId!);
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
                                      final int? newVal = int.tryParse(value);
                                      final prefs =
                                          await SharedPreferences.getInstance();
                                      final staffRouteId =
                                          prefs.getStringList('routeId');
                                      final stockId = staffRouteId!.first;
                                      final productId =
                                          salesManPro.fiveGallonProductId;

                                      if (newVal != null) {
                                        final selectedId =
                                            await PrefsHelper.getSelectedId();

                                        // await provider.setFacilityQuantity(context, newVal, stockId, productId);
                                        await provider.setFacilityQuantity(
                                            context,
                                            newVal,
                                            selectedId,
                                            productId!);
                                        // provider.calculateOrderTotal(context23);
                                      } else {
                                        provider.clearFacilityQuantity();
                                      }
                                      // final int? newVal = int.tryParse(value);
                                      // final prefs =
                                      //     await SharedPreferences.getInstance();
                                      // final staffRouteId =
                                      //     prefs.getStringList('routeId');
                                      // final stockId = staffRouteId!.first;
                                      // final productId =
                                      //     provider.fiveGallonList.first.productId;
                                      //
                                      // if (newVal != null) {
                                      //   await provider.setFacilityQuantity(
                                      //       context, newVal, stockId, productId);
                                      //   provider.calculateOrderTotal(context23);
                                      // }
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
                                    final prefs =
                                        await SharedPreferences.getInstance();
                                    final productId =
                                        salesManPro.fiveGallonProductId;
                                    // final staffRouteId = prefs.getStringList('routeId');
                                    final selectedId =
                                        await PrefsHelper.getSelectedId();

                                    await provider.increaseFacilityQuantity(
                                        context, selectedId, productId!);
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
                          }),
                        ],
                      ),

                      if (salesExecutiveProvider.approvedFocBottles > 0)
                        Padding(
                          padding: const EdgeInsets.only(top: 20),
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
                          padding: const EdgeInsets.only(top: 20),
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

                sizedBoxHT15,

                ///miniwater dispenser
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      Consumer<SalesExecutiveProvider>(
                          builder: (context3, provider, child) {
                        return ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: provider.petBottleList
                                .where((product) =>
                                    product.isSelected ||
                                    (provider.petBottleFocRequestStatus ==
                                            "APPROVED" &&
                                        provider.petBottleFocProducts?.values
                                                .any((focItem) =>
                                                    focItem['PRODUCT_ID']
                                                        .toString() ==
                                                    product.productId) ==
                                            true))
                                .length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context59, int index) {
                              var item = provider.petBottleList
                                  .where((product) =>
                                      product.isSelected ||
                                      (provider.petBottleFocRequestStatus ==
                                              "APPROVED" &&
                                          provider.petBottleFocProducts?.values
                                              .any((focItem) =>
                                                  focItem['PRODUCT_ID']
                                                          .toString() ==
                                                      product.productId &&
                                                  focItem['FOC_APPROVAL_STATUS'] ==
                                                      'APPROVED') ==
                                          true))
                                  .toList()[index];

                              final focEntry = provider
                                  .petBottleFocProducts?.values
                                  .firstWhere(
                                (f) =>
                                    f['PRODUCT_ID'].toString() ==
                                        item.productId &&
                                    f['FOC_APPROVAL_STATUS'] == 'APPROVED',
                                orElse: () => null,
                              );

                              final int maxApproved = focEntry != null
                                  ? (focEntry['FOC_QUANTITY'] as num).toInt()
                                  : 0;
                              // print("🟡 maxApproved: $maxApproved");
                              // print(
                              //     "🟡 item.focCount before: ${item.focCount}");

                              if (maxApproved > 0 &&
                                  item.focCount > maxApproved) {
                                item.focController.text =
                                    maxApproved.toString();
                                item.focCount = maxApproved;
                              }

                              // print("🟡 item.focCount after: ${item.focCount}");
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            width: width / 3.7,
                                            child: Consumer<MainProvider>(
                                                builder:
                                                    (context, value, child) {
                                              return Row(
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
                                              );
                                            }),
                                          ),
                                          SizedBox(
                                            width: width / 2.4,
                                            child: Row(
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
                                                Consumer<
                                                        SalesExecutiveProvider>(
                                                    builder: (context58, value,
                                                        child) {
                                                  if (item.productSaleQuantity
                                                          .text !=
                                                      item.salesCount
                                                          .toString()) {
                                                    item.productSaleQuantity
                                                            .value =
                                                        TextEditingValue(
                                                      text: item.salesCount
                                                          .toString(),
                                                      selection: TextSelection
                                                          .collapsed(
                                                              offset: item
                                                                  .salesCount
                                                                  .toString()
                                                                  .length),
                                                    );
                                                  }
                                                  return Container(
                                                    key: ValueKey(
                                                        'petbottle_${item.productId}'),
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
                                                          'field_petbottle_${item.productId}'),
                                                      controller: item
                                                          .productSaleQuantity,
                                                      textAlign:
                                                          TextAlign.center,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      onChanged:
                                                          (textValue) async {
                                                        if (textValue.isEmpty) {
                                                          textValue = '0';
                                                        }

                                                        final newCount =
                                                            int.tryParse(
                                                                textValue);

                                                        if (newCount == null ||
                                                            newCount < 0) {
                                                          return;
                                                        }

                                                        final selectedId =
                                                            await PrefsHelper
                                                                .getSelectedId();

                                                        if (selectedId ==
                                                            null) {
                                                          showWarningSnackBar(
                                                              context,
                                                              '⚠️ Route ID not found');
                                                          return;
                                                        }

                                                        final availableStock =
                                                            await value
                                                                .getStockCount(
                                                                    selectedId,
                                                                    item.productId);

                                                        if (newCount <=
                                                            availableStock) {
                                                          item.salesCount =
                                                              newCount;
                                                          value
                                                              .calculateOrderTotal(
                                                                  context);
                                                          value
                                                              .clearPaymentSelections();
                                                          value
                                                              .notifyListeners();
                                                        } else {
                                                          item.salesCount = 0;
                                                          value
                                                              .calculateOrderTotal(
                                                                  context);
                                                          value
                                                              .notifyListeners();
                                                          showWarningSnackBar(
                                                            context,
                                                            '⚠️ Only $availableStock items available in stock',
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
                                                // Text_Widget(
                                                //   text:
                                                //       item.salesCount.toString(),
                                                //   fontSize: font22,
                                                //   fontweight: wt500,
                                                // ),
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
                                          ),
                                        ],
                                      ),
                                      if (maxApproved > 0)
                                        Padding(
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
                                                      // color: greenCF08,
                                                    ),
                                                    Text_Widget(
                                                      text:
                                                          "FOC ($maxApproved)",
                                                      fontSize: font16,
                                                      fontweight: wt600,
                                                      // color: greenCF08,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                width: width / 2.4,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    InkWell(
                                                      onTap: () => provider
                                                          .decrementPetBottleFoc(
                                                              context,
                                                              item.productName,
                                                              item.productId),
                                                      child: const CircleAvatar(
                                                        radius: 15,
                                                        backgroundColor:
                                                            blueF3FF,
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
                                                        controller:
                                                            item.focController,
                                                        textAlign:
                                                            TextAlign.center,
                                                        keyboardType:
                                                            TextInputType
                                                                .number,
                                                        onChanged: (val) {
                                                          final int? q =
                                                              int.tryParse(val);
                                                          if (q != null) {
                                                            provider.setPetBottleFocQuantity(
                                                                context,
                                                                q,
                                                                item.productId,
                                                                maxApproved);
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
                                                    ),
                                                    InkWell(
                                                      onTap: () => provider
                                                          .incrementPetBottleFoc(
                                                              context,
                                                              item.productName,
                                                              item.productId,
                                                              maxApproved),
                                                      child: const CircleAvatar(
                                                        radius: 15,
                                                        backgroundColor:
                                                            blueF3FF,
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
                                        ),
                                      sizedBoxHT15,
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Text_Widget(
                                          text: "${item.price} AED",
                                          fontSize: font16,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                      ),
                                      sizedBoxHT5,
                            // dont remove this comments its used for plan selection if needed in future 
                                      // const Divider(
                                      //   color: grey9B9B,
                                      //   thickness: 1,
                                      // ),
                                      // Consumer<SalesExecutiveProvider>(
                                      //   builder: (context25, value1, child) =>
                                      //       Row(
                                      //     mainAxisAlignment:
                                      //         MainAxisAlignment.spaceEvenly,
                                      //     children: [
                                      //       Expanded(
                                      //         child: Row(
                                      //           mainAxisAlignment:
                                      //               MainAxisAlignment.center,
                                      //           children: [
                                      //             Radio<String>(
                                      //               value: 'One Time',
                                      //               activeColor: blue3F9D,
                                      //               groupValue: item.plans,
                                      //               onChanged: (String? value) {
                                      //                 value1
                                      //                     .setPetBottlesPaymentPlans(
                                      //                         item.productName,
                                      //                         value!);
                                      //               },
                                      //               materialTapTargetSize:
                                      //                   MaterialTapTargetSize
                                      //                       .shrinkWrap,
                                      //             ),
                                      //             Text_Widget(
                                      //               text: 'One Time',
                                      //               fontSize: 12.5,
                                      //               fontweight: wt600,
                                      //             ),
                                      //           ],
                                      //         ),
                                      //       ),
                                      //       Expanded(
                                      //         child: Row(
                                      //           mainAxisAlignment:
                                      //               MainAxisAlignment.center,
                                      //           children: [
                                      //             Radio<String>(
                                      //               value: 'Weekly',
                                      //               activeColor: blue3F9D,
                                      //               groupValue: item.plans,
                                      //               onChanged: (String? value) {
                                      //                 value1
                                      //                     .setPetBottlesPaymentPlans(
                                      //                         item.productName,
                                      //                         value!);
                                      //               },
                                      //               materialTapTargetSize:
                                      //                   MaterialTapTargetSize
                                      //                       .shrinkWrap,
                                      //             ),
                                      //             Text_Widget(
                                      //               text: 'Weekly',
                                      //               fontSize: 12.5,
                                      //               fontweight: wt600,
                                      //             ),
                                      //           ],
                                      //         ),
                                      //       ),
                                      //       Expanded(
                                      //         child: Row(
                                      //           mainAxisAlignment:
                                      //               MainAxisAlignment.center,
                                      //           children: [
                                      //             Radio<String>(
                                      //               value: 'Monthly',
                                      //               activeColor: blue3F9D,
                                      //               groupValue: item.plans,
                                      //               onChanged: (String? value) {
                                      //                 value1
                                      //                     .setPetBottlesPaymentPlans(
                                      //                         item.productName,
                                      //                         value!);
                                      //               },
                                      //               materialTapTargetSize:
                                      //                   MaterialTapTargetSize
                                      //                       .shrinkWrap,
                                      //             ),
                                      //             Text_Widget(
                                      //               text: 'Monthly',
                                      //               fontSize: 12.5,
                                      //               fontweight: wt600,
                                      //             ),
                                      //           ],
                                      //         ),
                                      //       ),
                                      //     ],
                                      //   ),
                                      // )
                                    ],
                                  ),
                                ),
                              );
                            });
                      }),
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
                                          // const Spacer(),
                                          Text_Widget(
                                            text: item.plans == 'Facility'
                                                ? '0 AED'
                                                : '${item.price * item.salesCount} AED',
                                            // text: '${item.price*item.salesCount} AED',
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
                                            child: Consumer<MainProvider>(
                                                builder:
                                                    (context59, value, child) {
                                              return Row(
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
                                              );
                                            }),
                                          ),
                                          SizedBox(
                                            width: width / 2.4,
                                            child: Row(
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
                                                Consumer<
                                                        SalesExecutiveProvider>(
                                                    builder: (context58, value,
                                                        child) {
                                                  if (item.productSaleQuantity
                                                          .text !=
                                                      item.salesCount
                                                          .toString()) {
                                                    item.productSaleQuantity
                                                            .value =
                                                        TextEditingValue(
                                                      text: item.salesCount
                                                          .toString(),
                                                      selection: TextSelection
                                                          .collapsed(
                                                              offset: item
                                                                  .salesCount
                                                                  .toString()
                                                                  .length),
                                                    );
                                                  }
                                                  return Container(
                                                    key: ValueKey(
                                                        'accessory_${item.productId}'),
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
                                                          'field_accessory_${item.productId}'),
                                                      // initialValue: item
                                                      //     .salesCount
                                                      //     .toString(),
                                                      controller: item
                                                          .productSaleQuantity,

                                                      textAlign:
                                                          TextAlign.center,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      onChanged:
                                                          (textValue) async {
                                                        if (textValue.isEmpty) {
                                                          textValue = '0';
                                                        }

                                                        final newCount =
                                                            int.tryParse(
                                                                textValue);

                                                        if (newCount == null ||
                                                            newCount < 0) {
                                                          return;
                                                        }

                                                        final selectedId =
                                                            await PrefsHelper
                                                                .getSelectedId();

                                                        if (selectedId ==
                                                            null) {
                                                          showWarningSnackBar(
                                                              context,
                                                              '⚠️ Route ID not found');
                                                          return;
                                                        }

                                                        final availableStock =
                                                            await value
                                                                .getStockCount(
                                                                    selectedId,
                                                                    item.productId);

                                                        if (newCount <=
                                                            availableStock) {
                                                          item.salesCount =
                                                              newCount;
                                                          value
                                                              .calculateOrderTotal(
                                                                  context);
                                                          value
                                                              .clearPaymentSelections();
                                                          value
                                                              .notifyListeners();
                                                        } else {
                                                          item.salesCount = 0;
                                                          value
                                                              .calculateOrderTotal(
                                                                  context);
                                                          value
                                                              .notifyListeners();
                                                          showWarningSnackBar(
                                                            context,
                                                            '⚠️ Only $availableStock items available in stock',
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
                                                // Text_Widget(
                                                //   text:
                                                //       item.salesCount.toString(),
                                                //   fontSize: font22,
                                                //   fontweight: wt500,
                                                // ),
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
                                                onChanged:
                                                    (String? value) async {
                                                  await value1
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
                                                onChanged:
                                                    (String? value) async {
                                                  await value1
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
                        callNext(
                            AddProductScreen_AddEnquirySE(
                              customerData: widget.customerData,
                            ),
                            context);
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
                                print(item.couponImage);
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
                                          // Expanded(
                                          //   flex: 3,
                                          //   child: Container(
                                          //     width: double.infinity,
                                          //     decoration: BoxDecoration(
                                          //       borderRadius:
                                          //           BorderRadius.circular(8),
                                          //       image: DecorationImage(
                                          //         image: NetworkImage(
                                          //             item.couponImage),
                                          //         fit: BoxFit.cover,
                                          //       ),
                                          //     ),
                                          //   ),
                                          // ),
                                          Expanded(
                                            flex: 3,
                                            child: Container(
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                image: DecorationImage(
                                                  // image: AssetImage(couponImages[item.couponId] ?? 'assets/coupen_Img.png'),
                                                  image: NetworkImage(
                                                      item.couponImage),
                                                  fit: BoxFit.cover,
                                                  onError: (exception, stackTrace) {},
                                                ),
                                              ),
                                            ),
                                          ),

                                          const SizedBox(height: 3),

                                          // Content section
                                          Expanded(
                                            flex: 2,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                // Coupon name
                                                Text_Widget(
                                                  text: item.couponName,
                                                  fontSize: font12,
                                                ),

                                                // Price row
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
                                                    const Spacer(),
                                                    if (!item.isSelected)
                                                      Row(
                                                        children: [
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
                                                            //     salesManPro.decrementSalesCouponQuantity(item.couponId, widget.customerData);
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
                                                            // Padding(
                                                            //   padding: const EdgeInsets.symmetric(horizontal: 4),
                                                            //   child: Text_Widget(
                                                            //     text: "${item.selectedQuantity}",
                                                            //     fontSize: font12,
                                                            //     fontweight: wt600,
                                                            //     color: blue3F9D,
                                                            //   ),
                                                            // ),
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
                                                            //         salesManPro.incrementSalesCouponQuantity(item.couponId, widget.customerData);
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
                  // Show payment type if deposit OR facility has data
                  // Hide payment type only if:
                  // 1. Credit customer (always hide)
                  // 2. No deposit AND no facility AND FOC approved (only FOC, nothing else)
                  final bool hasDepositOrFacility =
                      value1.depositQuantity > 0 || value1.facilityQuantity > 0;

                  final bool shouldHide =
                      widget.customerData.approvedCreditCustomer == "YES" ||
                          (!hasDepositOrFacility &&
                              (value1.approvedFocBottles > 0 ||
                                  value1.approvedMarketingFocBottles > 0));
                  return shouldHide
                      ? const SizedBox.shrink()
                      :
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
                              GridView.count(
                                shrinkWrap: true,
                                crossAxisCount: 2,
                                childAspectRatio: 3.5,
                                physics: const NeverScrollableScrollPhysics(),
                                children: [
                                  buildPaymentCheckbox(context, 'Cash'),
                                  buildPaymentCheckbox(context, 'Card'),
                                  buildPaymentCheckbox(context, 'Coupon'),
                                  buildPaymentCheckbox(context, 'Online'),
                                ],
                              ),
                              if (value1.salesPaymentType.length > 1 ||
                                  value1.salesPaymentType.contains("Coupon"))
                                Column(
                                  children: [
                                    // ----------------------------------------------------
                                    // ⭐ MULTI–COUPON PICKER BUTTON
                                    // ----------------------------------------------------
                                    if (value1.salesPaymentType
                                        .contains("Coupon"))
                                      InkWell(
                                        onTap: () async {
                                          // 1️⃣ Stock lookup from grid-selected coupons
                                          final selectedStockById =
                                              <String, int>{
                                            for (final sc in salesManPro
                                                .selectedCustomerCoupons)
                                              sc.couponId: sc.currentStock,
                                          };

                                          // 2️⃣ Walk combinedFullCoupon — merge stock for customer coupons
                                          final mappedCoupons = salesManPro
                                              .combinedFullCoupon
                                              .map((c) {
                                            if (c.isCustomerCoupon &&
                                                selectedStockById
                                                    .containsKey(c.couponId)) {
                                              return CouponPurchaseModel(
                                                id: c.id,
                                                couponId: c.couponId,
                                                couponName: c.couponName,
                                                price: c.price,
                                                leafCount: c.leafCount,
                                                leafCalculationPrice:
                                                    c.leafCalculationPrice,
                                                usedLeafCount: c.usedLeafCount,
                                                isCustomerCoupon:
                                                    c.isCustomerCoupon,
                                                totalLeaf: c.totalLeaf,
                                                currentStock: c.currentStock +
                                                    selectedStockById[
                                                        c.couponId]!,
                                              );
                                            }
                                            return c;
                                          }).toList();

                                          // 3️⃣ Append grid coupons not in combinedFullCoupon
                                          final existingCustomerIds =
                                              salesManPro.combinedFullCoupon
                                                  .where(
                                                      (c) => c.isCustomerCoupon)
                                                  .map((c) => c.couponId)
                                                  .toSet();
                                          final extraGridCoupons = salesManPro
                                              .selectedCustomerCoupons
                                              .where((sc) =>
                                                  !existingCustomerIds
                                                      .contains(sc.couponId))
                                              .toList();

                                          final combinedListOfCoupons = [
                                            ...mappedCoupons,
                                            ...extraGridCoupons,
                                          ];

                                          log("combinedListOfCoupons: ${combinedListOfCoupons.length} extraGridCoupons: ${extraGridCoupons.length} combinedFullCoupon: ${salesManPro.combinedFullCoupon.length} selectedCustomerCoupons: ${salesManPro.selectedCustomerCoupons.length}");

                                          final coupons =
                                              await showMultiCouponDialog(
                                            context,
                                            combinedListOfCoupons,
                                            value1.selectedCoupons,
                                            widget.customerData
                                                .customerTaxCategory,
                                            salesManPro,
                                          );

                                          if (coupons != null) {
                                            value1.selectedCoupons = coupons;

                                            value1.calculateOrderTotal(context);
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
                                    ...value1.salesPaymentType
                                        .where((payment) => payment != "Coupon")
                                        .map((payment) {
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 10),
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
                                            controller:
                                                value1.salesPaymentControllers[
                                                    payment],
                                            decoration: InputDecoration(
                                              contentPadding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10),
                                              hintText: "Enter $payment Amount",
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
                                              border: const OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(20)),
                                                borderSide: BorderSide(
                                                    color: Colors.black12),
                                              ),
                                            ),
                                            onChanged: (value) =>
                                                value1.checkGrandTotalAmount(
                                                    payment, context),
                                            keyboardType: TextInputType.number,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ],
                                )
                            ],
                          ),
                        );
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
                          // Only use coupon count if "Coupon" is selected as payment type
                          int couponCount = 0;
                          if (provider.salesPaymentType.contains("Coupon")) {
                            couponCount = int.tryParse(provider
                                        .salesPaymentControllers['Coupon']
                                        ?.text ??
                                    '') ??
                                0;
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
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
                                      Text_Widget(
                                        text:
                                            "${(widget.customerData.customerPrice * (provider.facilityQuantity + provider.depositQuantity)) - (couponCount * (widget.customerData.customerPrice))} AED",
                                        fontSize: font14,
                                      ),
                                    ],
                                  ),
                                ),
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
                              if (provider.approvedMarketingFocBottles > 0)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text:
                                            'M-FOC Water (${provider.approvedMarketingFocBottles})',
                                        fontSize: font14,
                                      ),
                                      Text_Widget(
                                        text: "0.0 AED",
                                        fontSize: font14,
                                      ),
                                    ],
                                  ),
                                ),
                              Consumer<SalesExecutiveProvider>(
                                builder: (context200, salesExePro, child) {
                                  // Total coupon units from multi-coupon list
                                  int totalCouponUnits =
                                      salesExePro.selectedCoupons.fold(
                                    0,
                                    (sum, c) => sum + c.redeemedCount,
                                  );

                                  return Visibility(
                                    visible: salesExePro.salesPaymentType
                                            .contains("Coupon") &&
                                        totalCouponUnits > 0,
                                    child: Padding(
                                      padding: const EdgeInsets.only(bottom: 4),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Text_Widget(
                                            text:
                                                "Coupons ($totalCouponUnits) AED",
                                            fontSize: font14,
                                          ),
                                          Text_Widget(
                                            text: "",
                                            fontSize: font14,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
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
                      //
                      Consumer<SalesExecutiveProvider>(
                          builder: (context3, provider, child) {
                        final selectedPetBottles = provider.petBottleList
                            .where((product) => (product.salesCount > 0 ||
                                (product.focCount > 0 &&
                                    provider.petBottleFocRequestStatus ==
                                        "APPROVED")))
                            .toList();
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: selectedPetBottles.length,
                          itemBuilder: (BuildContext context, int index) {
                            final item = selectedPetBottles[index];
                            return Column(
                              children: [
                                if (item.salesCount > 0)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text_Widget(
                                            text:
                                                "${item.productName} (${item.salesCount})",
                                            fontSize: font14,
                                          ),
                                        ),
                                        Text_Widget(
                                          text:
                                              "${(item.price * item.salesCount).toStringAsFixed(2)} AED",
                                          fontSize: font14,
                                        ),
                                      ],
                                    ),
                                  ),
                                if (item.focCount > 0 &&
                                    provider.petBottleFocRequestStatus ==
                                        "APPROVED")
                                  Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text_Widget(
                                            text:
                                                "${item.productName} (${item.focCount}) Foc",
                                            fontSize: font14,
                                          ),
                                        ),
                                        Text_Widget(
                                          text: "0.00 AED",
                                          fontSize: font14,
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            );
                          },
                        );
                      }),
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
                      // if (salesExecutiveProvider.approvedFocBottles>0)
                      //   Padding(
                      //     padding: const EdgeInsets.only(bottom: 4),
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //       children: [
                      //         Text_Widget(
                      //           text: 'FOC Bottle (${salesExecutiveProvider.approvedFocBottles})',
                      //           fontSize: font14,
                      //         ),
                      //         Text_Widget(
                      //           text:
                      //           "0.0 AED",
                      //           fontSize: font14,
                      //         ),
                      //       ],
                      //     ),
                      //   ),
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
                      Consumer2<SalesExecutiveProvider, SalesManProvider>(
                        builder: (context56, provider, salesmanPro, child) {
                          // Calculate deposit amounts (NO VAT on deposits)
                          final double fiveGallonDepositAmount =
                              provider.depositQuantity *
                                  provider.fiveGallonBottlePrice;
                          final double accessoriesDepositAmount = provider
                              .accessoriesList
                              .where((product) =>
                                  product.isSelected &&
                                  product.plans == 'Deposit')
                              .fold(
                                  0.0,
                                  (sum, item) =>
                                      sum + (item.price * item.salesCount));
                          final double totalDepositAmount =
                              fiveGallonDepositAmount +
                                  accessoriesDepositAmount;

                          // Calculate water price
                          final waterPrice = widget.customerData.customerPrice *
                              (provider.facilityQuantity +
                                  provider.depositQuantity);

                          // Calculate Pet Bottles amount (all selected pet bottles)
                          double petBottlesAmount = provider.petBottleList
                              .where((product) => product.isSelected)
                              .fold(
                                  0.0,
                                  (sum, item) =>
                                      sum + (item.price * item.salesCount));

                          // Calculate Accessories amount (Sale plan only, exclude Facility)
                          double accessoriesSaleAmount = provider
                              .accessoriesList
                              .where((product) =>
                                  product.isSelected && product.plans == 'Sale')
                              .fold(
                                  0.0,
                                  (sum, item) =>
                                      sum + (item.price * item.salesCount));

                          // ========== COUPON PRICE CALCULATION ==========
                          // Calculate total coupon price from selected coupons
                          double totalCouponPrice = 0.0;
                          if (salesmanPro.getSelectedCouponItems().isNotEmpty) {
                            totalCouponPrice = salesmanPro
                                .getSelectedCouponItems()
                                .fold(0.0,
                                    (sum, coupon) => sum + coupon.couponPrice);
                          }

                          // Calculate subtotal including coupon prices (for display - excludes deposits)
                          // Subtotal = Water + Pet Bottles + Accessories (Sale) + Coupons
                          // Note: Deposits are NOT included in subtotal - they are shown separately
                          double subtotalIncludingCoupon = waterPrice +
                              petBottlesAmount +
                              accessoriesSaleAmount +
                              totalCouponPrice;

                          // Taxable amount = Subtotal (deposits already excluded, shown separately)
                          // VAT is calculated on the subtotal, not on subtotal minus deposits
                          double taxableAmount = subtotalIncludingCoupon;
                          if (taxableAmount < 0) taxableAmount = 0;

                          double vatAmount = 0.0;
                          double finalTotal = provider.saleGrandTotalAmount;

                          final bool isExcludingTax =
                              widget.customerData.customerTaxCategory ==
                                      "EXCLUDING" ||
                                  (widget.customerData.customerTaxCategory
                                          ?.isEmpty ??
                                      true);

                          // Calculate VAT ONLY on taxable items (excluding deposits)
                          if (isExcludingTax && taxableAmount > 0) {
                            vatAmount = taxableAmount *
                                0.05; // 5% VAT on non-deposit items only
                          }

                          return Column(
                            children: [
                              // Show Subtotal and VAT breakdown ONLY for EXCLUDING customers
                              if (isExcludingTax && taxableAmount > 0) ...[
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
                                          '${subtotalIncludingCoupon.toStringAsFixed(2)} AED',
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
                                          '${vatAmount.toStringAsFixed(2)} AED',
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                                if (totalDepositAmount > 0) ...[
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
                                    text: 'Total ',
                                    fontSize: font14,
                                    fontweight: wt600,
                                  ),
                                  Text_Widget(
                                    text:
                                        '${finalTotal.toStringAsFixed(2)} AED',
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
                sizedBoxHT20,
                Consumer4<SalesExecutiveProvider, SalesManProvider,
                        AuthProviderForSalesMan, MainProvider>(
                    builder: (context23, provider, salesmanPro, authPro,
                        mainPro, child) {
                  // provider.isContinueEnquiry=false;
                  return provider.petBottleList
                              .where((product) => product.isSelected)
                              .isNotEmpty ||
                          provider.accessoriesList
                              .where((product) => product.isSelected)
                              .isNotEmpty ||
                          (provider.depositQuantity != 0 ||
                              provider.facilityQuantity != 0) ||
                          provider.approvedFocBottles > 0 ||
                          provider.approvedMarketingFocBottles > 0 ||
                          provider.petBottleList.any((p) =>
                              p.focCount > 0 &&
                              provider.petBottleFocRequestStatus == "APPROVED")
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
                                  onPressed: () async {
                                    final bool seStockOk = await provider
                                        .checkStockAvailabilityForSalesExecutive(
                                            context);
                                    if (!seStockOk) return;
                                    print(
                                        '${provider.checkGrandAmountEqual} KKLLFKF ');
                                    bool hasValidationErrors = false;
                                    if (provider.petBottleList.any((element) =>
                                        element.isSelected &&
                                        element.plans.isEmpty)) {
                                      showSnackbar(context,
                                          "Please select pet bottle sale type");
                                      hasValidationErrors = true;
                                    }
                                    if (provider.checkGrandAmountEqual &&
                                        widget.customerData.isCreditCustomer !=
                                            'YES') {
                                      showSnackbar(context,
                                          "The entered amount does not match the total amount");
                                      return;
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
                                        widget.customerData
                                                .approvedCreditCustomer ==
                                            "NO" &&
                                        provider.approvedFocBottles <= 0 &&
                                        provider.approvedMarketingFocBottles <=
                                            0) {
                                      showSnackbar(context,
                                          "Please select payment type");
                                      hasValidationErrors = true;
                                    }
                                    // Validate coupon selection if "Coupon" is selected
                                    if (provider.salesPaymentType
                                        .contains("Coupon")) {
                                      // No selected coupons ⇒ error
                                      if (provider.selectedCoupons.isEmpty) {
                                        showOverlayNotification(
                                            context,
                                            'Select at least one coupon',
                                            Colors.black);
                                        hasValidationErrors = true;
                                      }

                                      // Any coupon with invalid count ⇒ error
                                      else if (provider.selectedCoupons
                                          .any((c) => c.redeemedCount <= 0)) {
                                        showSnackbar(context,
                                            "Enter valid coupon quantities");
                                        hasValidationErrors = true;
                                      }
                                    }
                                    if (provider.accessoriesList.any(
                                        (element) =>
                                            element.isSelected &&
                                            element.plans.isEmpty)) {
                                      showSnackbar(context,
                                          "Please select accessories sale type");
                                      hasValidationErrors = true;
                                    }
                                    print(
                                        "ndcjnjjcinsicnidns : ${widget.docId} ${widget.customerId} ");
                                    if (!hasValidationErrors) {
                                      if (!context.mounted) return;
                                      if (authPro.fixedOtpList
                                          .contains("8590022047")) {
                                        callNextReplacement(
                                            NewAgreementOtpScreenForSalesScreen(
                                              phoneNumber: "8590022047",
                                              docId: widget.docId,
                                              customerId: widget.customerId,
                                              fromWhere: 'EnquiryDetails',
                                              userId: widget.userId,
                                              userName: widget.userName,
                                              customerPhone: widget.customerData.customerPhone,
                                              userPhone: widget.userPhone,
                                              region: widget.region,
                                              regionId: widget.regionId,
                                              route: widget.route,
                                              taskId: widget.taskId,
                                              enquiryId: widget.docId,
                                              isFromTask: false,
                                              callType: '',
                                            ),
                                            context);
                                      } else {
                                        salesmanPro.sendOTPForNewAgreement(
                                            context,
                                            provider
                                                .enquiryCustomerPhoneCt.text,
                                            '',
                                            widget.docId,
                                            widget.customerId,
                                            "EnquiryDetails",
                                            widget.userId,
                                            widget.userName,
                                            widget.userPhone,
                                            widget.region,
                                            widget.regionId,
                                            widget.route,
                                            widget.taskId,
                                            false,
                                            widget.customerData);
                                      }
                                    }
                                  }),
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
            isCustomerCoupon: c.isCustomerCoupon,
            currentStock: c.currentStock,
            totalLeaf: c.totalLeaf,
          ),
        )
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
                              items.add(const DropdownMenuItem<
                                  CouponPurchaseModel>(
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
                              items.add(const DropdownMenuItem<
                                  CouponPurchaseModel>(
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
                        // 2. Enter redeemed count
                        // --------------------------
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

                        // --------------------------
                        // 3. Add or Update Coupon Button
                        // --------------------------
                        Consumer<SalesExecutiveProvider>(
                            builder: (contextsss, excePro, chiild) {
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
                                      content:
                                          Text("Select a coupon and enter count"),
                                    ),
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

                                //validate the leaf count validation for only customer coupons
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

                                // PROCEED WITH ADD / UPDATE LOGIC
                                if (existingIndex != -1) {
                                  selectedCoupons[existingIndex].redeemedCount =
                                      qty;
                                } else {
                                  selectedCoupons.add(
                                    SelectedCouponModel(
                                      couponId: selectedCoupon!.id,
                                      couponName: selectedCoupon!.couponName,
                                      leafCount: selectedCoupon!.leafCount,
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

                        const SizedBox(height: 14),

                        // --------------------------
                        // 4. Selected Coupon List
                        // --------------------------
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
                                              color:
                                                  Colors.black.withOpacity(0.03),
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
                                              icon: SvgPicture.string(
                                                '''<svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                                  <polyline points="3 6 5 6 21 6"></polyline>
                                                  <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2 2v2"></path>
                                                  <line x1="10" y1="11" x2="10" y2="17"></line>
                                                  <line x1="14" y1="11" x2="14" y2="17"></line>
                                                </svg>''',
                                                width: 20,
                                                height: 20,
                                                colorFilter:
                                                    const ColorFilter.mode(
                                                        Colors.redAccent,
                                                        BlendMode.srcIn),
                                              ),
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

                        // --------------------------
                        // 5. Action Buttons (Cancel / Done)
                        // --------------------------
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 13),
                                  side: BorderSide(color: Colors.grey.shade400),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                onPressed: () =>
                                    Navigator.pop(context, null),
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
                              child: Consumer<SalesExecutiveProvider>(
                                  builder: (contextsss, excePro, chiild) {
                                return Container(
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
                                      // Auto-add if fields are filled
                                      if (selectedCoupon != null &&
                                          countController.text
                                              .trim()
                                              .isNotEmpty) {
                                        int qty =
                                            int.parse(countController.text);

                                        if (qty <= 0) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                                content: Text(
                                                    "Coupon count must be greater than 0")),
                                          );
                                          return; // stop dialog close
                                        }

                                        int totalWaterCount =
                                            excePro.depositQuantity +
                                                excePro.facilityQuantity;

                                        int currentTotal = selectedCoupons.fold(
                                          0,
                                          (sum, c) => sum + c.redeemedCount,
                                        );

                                        int previousQty = 0;
                                        int existingIndex =
                                            selectedCoupons.indexWhere(
                                          (e) =>
                                              e.couponId == selectedCoupon!.id,
                                        );

                                        if (existingIndex != -1) {
                                          previousQty =
                                              selectedCoupons[existingIndex]
                                                  .redeemedCount;
                                        }

                                        int newTotal =
                                            currentTotal - previousQty + qty;

                                        if (newTotal > totalWaterCount) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                "Total coupons cannot exceed water count ($totalWaterCount)",
                                              ),
                                            ),
                                          );
                                          return;
                                        }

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

                                        if (existingIndex != -1) {
                                          selectedCoupons[existingIndex]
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
                                              isCustomerCoupon:
                                                  selectedCoupon!
                                                      .isCustomerCoupon,
                                              currentStock:
                                                  selectedCoupon!.currentStock,
                                              totalLeaf:
                                                  selectedCoupon!.totalLeaf,
                                            ),
                                          );
                                        }
                                      }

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
                                );
                              }),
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
            insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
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
                    color: Colors.blue.withOpacity(0.35),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text_Widget(
                      text: 'Online',
                      fontSize: font16,
                      fontweight: wt600,
                      color: Colors.white, // for visibility on gradient
                    ),
                    const SizedBox(height: 12),

                    // Content
                    Text_Widget(
                      text: 'Select Payment Method',
                      fontSize: font14,
                      fontweight: wt600,
                      color: Colors.white70,
                    ),
                    const SizedBox(height: 10),

                    ...bankTypes.map((t) {
                      final bool isSelected = selectedType == t;
                      return GestureDetector(
                        onTap: () => setState(() => selectedType = t),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: isSelected
                                ? Colors.white.withOpacity(0.18)
                                : Colors.white.withOpacity(0.10),
                            border: Border.all(
                              color: isSelected ? Colors.white : Colors.white30,
                              width: 1.2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.white.withOpacity(0.25)
                                      : Colors.white.withOpacity(0.12),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  bankTypeIcons[t],
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  t,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              if (isSelected)
                                const Icon(Icons.check_circle, color: Colors.white, size: 18),
                            ],
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 16),

                    // Actions
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            provider.setSelectedPaymentType('Online');
                            Navigator.pop(dialogCtx);
                          },
                          child: const Text(
                            'Cancel',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xff1E3C72),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () {
                            if (selectedType == null) return;
                            provider.bankTransferTypeNew = selectedType;
                            provider.checkGrandTotalAmount('Online', context);
                            Navigator.pop(dialogCtx);
                          },
                          child: const Text('OK'),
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