import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/shortageWidgets.dart';
import 'package:riviere/Modules/Sales%20Executive/views/vehicleStatusScreen/productionDistributionReport.dart';
import 'package:riviere/Modules/Sales%20Executive/views/vehicleStatusScreen/productionDistributionScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../Driver/views/homeScreen.dart/homeScreen.dart';
import '../../../SalesManager/Widgets/showBottomSheet/showBottomSheetSalesManager.dart';
import '../../../Store Operator/modals/class.dart';
import '../../../Store Operator/views/stockTransferScreen/stockTranscferWithContinue2_ForStoreOperator.dart';
import '../../controller/salesExecutiveProvider.dart';
import '../../inventoryNewReport_screen.dart';
import '../CouponPage/ExecutiveCouponReportPage.dart';

class VehicleStatusScreen extends StatelessWidget {
  String userId,region,regionId;
  VehicleStatusScreen({super.key,required this.userId,required this.region,required this.regionId});
  // List<String> PetBottlesImages = [
  //   "assets/petBottles/petBottle.png",
  //   "assets/petBottles/petBottle.png",
  //   "assets/petBottles/petBottle.png",
  //   "assets/petBottles/petBottle.png",
  // ];
  // List<String> petbottlesName = [
  //   "220 ml x 1 Carton",
  //   "330 ml x 24 Pcs",
  //   "500 ml x 24 Pcs",
  //   "1.5 Ltr x 12 Pcs",
  // ];
  // List<double> scales = [
  //   3,
  //   2.6,
  //   2.3,
  //   1,
  // ];
  // List<double> petbottlesScale = [3.6, 3.4, 3.2, 3];
  // List<String> petbottlesImg = [
  //   'assets/petBottles/220ml.png',
  //   'assets/petBottles/220ml.png',
  //   'assets/petBottles/220ml.png',
  //   'assets/petBottles/220ml.png',
  // ];
  // List<String> accessoriesName = [
  //   "Hot & Cool Dispenser",
  //   "Bottle Rak",
  //   "Mini Water Dispenser",
  //   "Manual Pump",
  //   "Tissue 1*5 150 double ply",
  // ];
  // List<String> accessoriesImg = [
  //   'assets/hot&Cool Dispenser.png',
  //   "assets/images/bottle rak.png",
  //   "assets/miniwaterdispenser.png",
  //   "assets/manual pump.png",
  //   "assets/Tissue.png"
  // ];
  // CustomAlertDialogNewScreen alertDialog = CustomAlertDialogNewScreen();

  @override
  Widget build(BuildContext context) {


    String getProductAssetImage(String productName, String categoryName) {
      String name = productName.toLowerCase();
      String category = categoryName.toLowerCase();

      if (category == 'accessories') {

        if (name.contains("hot") && name.contains("cool") && name.contains("dispenser")) {
          return 'assets/hotandcool.png';
        }
        if (name.contains("manual") && name.contains("pump")) {
          return 'assets/manual pump.png';
        }
        if (name.contains("mini") && name.contains("water") && name.contains("dispenser")) {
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

    Future<String> getCouponAssetImage(String couponName, String regionName) async {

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
      } else if (region.contains('dubai') || region.contains('sharjah') || region.contains('dxb') || region.contains('srj')) {
        folder = 'dxb and srj';
      } else if (region.contains('fujairah')) {
        folder = 'fujairah';  // ← Changed to lowercase
      } else if (region.contains('al barsha')) {
        folder = 'al_barsha';  // ← Changed to lowercase
      }
      else if (region.contains('test region')) {
        folder = 'Test_region';
      }

      else {
        return 'assets/coupen_Img.png';
      }

      // Helper to check for coupon type letter only
      bool isType(String type) {
        // Look for pattern: single letter followed by space and "coupon"
        // OR "coupon" followed by space and single letter
        RegExp couponPattern = RegExp(r'(?:^|[\s\d]+)([a-z])[\s\-]+coupon|coupon[\s\-]+([a-z])(?:\s|$)', caseSensitive: false);
        Match? match = couponPattern.firstMatch(normalizedName);
        String? couponLetter = (match?.group(1) ?? match?.group(2))?.toLowerCase();

        // print("Check isType : $type - coupon letter is '$couponLetter' - match: ${couponLetter == type}");
        return couponLetter == type;
      }

      // print("Region: $region");
      // print("Folder value: '$folder'");

      if (folder == 'abudhabi') {
        if (isType('a')) return 'assets/coupon_offer_UPDATED/abudhabi/A-COUPON-AED65.jpg';
        if (isType('b')) return 'assets/coupon_offer_UPDATED/abudhabi/B-COUPON-AED160.jpg';
        if (isType('c')) return 'assets/coupon_offer_UPDATED/abudhabi/C-COUPON-AED320.jpg';
        if (isType('j')) return 'assets/coupon_offer_UPDATED/abudhabi/J-COUPON-AED425.jpg';
        if (isType('n')) return 'assets/coupon_offer_UPDATED/abudhabi/N-COUPON-AED250.jpeg';
        if (isType('p')) return 'assets/coupon_offer_UPDATED/abudhabi/P-COUPON-AED500.jpeg';
      } else if (folder == 'ajman') {
        if (isType('a')) return 'assets/coupon_offer_UPDATED/ajman/A-COUPON-AED70.jpg';
        if (isType('b')) return 'assets/coupon_offer_UPDATED/ajman/B-COUPON-AED170.jpg';
        if (isType('c')) return 'assets/coupon_offer_UPDATED/ajman/C-COUPON-AED320.jpg';
        if (isType('j')) return 'assets/coupon_offer_UPDATED/ajman/J-COUPON-AED425.jpg';
        if (isType('n')) return 'assets/coupon_offer_UPDATED/ajman/N-COUPON-AED250.jpeg';
        if (isType('p')) return 'assets/coupon_offer_UPDATED/ajman/P-COUPON-AED500.jpeg';
      } else if (folder == 'al ain') {
        if (isType('a')) return 'assets/coupon_offer_UPDATED/al ain/A-COUPON-AED60.jpg';
        if (isType('b')) return 'assets/coupon_offer_UPDATED/al ain/B-COUPON-AED150.jpg';
        if (isType('c')) return 'assets/coupon_offer_UPDATED/al ain/C-COUPON-AED300.jpg';
        if (isType('j')) return 'assets/coupon_offer_UPDATED/al ain/J-COUPON-AED375.jpg';
        if (isType('n')) return 'assets/coupon_offer_UPDATED/al ain/N-COUPON-AED250.jpeg';
        if (isType('p')) return 'assets/coupon_offer_UPDATED/al ain/P-COUPON-AED500.jpeg';
      } else if (folder == 'dxb and srj') {
        if (isType('a')) return 'assets/coupon_offer_UPDATED/dxb and srj/A-COUPON-AED70.jpg';
        if (isType('b')) return 'assets/coupon_offer_UPDATED/dxb and srj/B-COUPON-AED175.jpeg';
        if (isType('c')) return 'assets/coupon_offer_UPDATED/dxb and srj/C-COUPON-AED350.jpg';
        if (isType('j')) return 'assets/coupon_offer_UPDATED/dxb and srj/J-COUPON-AED425.jpg';
        if (isType('n')) return 'assets/coupon_offer_UPDATED/dxb and srj/N-COUPON-AED250.jpeg';
        if (isType('p')) return 'assets/coupon_offer_UPDATED/dxb and srj/P-COUPON-AED500.jpeg';
      } else if (folder == 'fujairah') {  // ← Changed to lowercase
        if (isType('a')) return 'assets/coupon_offer_UPDATED/Fujairah/A-COUPON-AED65.jpeg';
        if (isType('b')) return 'assets/coupon_offer_UPDATED/Fujairah/B-COUPON-AED155.jpeg';
        if (isType('c')) return 'assets/coupon_offer_UPDATED/Fujairah/C-COUPON-AED315.jpeg';
        if (isType('j')) return 'assets/coupon_offer_UPDATED/Fujairah/J-COUPON-AED425.jpeg';
        if (isType('n')) return 'assets/coupon_offer_UPDATED/Fujairah/N-COUPON-AED250.jpeg';
        if (isType('p')) return 'assets/coupon_offer_UPDATED/Fujairah/P-COUPON-AED500.jpeg';
      }
      else if (folder == 'al_barsha') {  // ← Changed to lowercase
        print("Entered Al barsha block");

        // if (isType('a')) return 'assets/accessForGrid.png';
        if (isType('a')) {

          // String path = 'assets/accessForGrid.png';
          String path = 'assets/coupon_offer_UPDATED/al_barsha/A-COUPON-AED65.jpeg';
          print("Returning path for Al barsha A coupon: $path");
          return path;
        }
        if (isType('b')) return 'assets/coupon_offer_UPDATED/Fujairah/B-COUPON-AED155.jpeg';
        if (isType('c')) return 'assets/coupon_offer_UPDATED/Fujairah/C-COUPON-AED315.jpeg';
        if (isType('j')) return 'assets/coupon_offer_UPDATED/Fujairah/J-COUPON-AED425.jpeg';
        if (isType('n')) return 'assets/coupon_offer_UPDATED/Fujairah/N-COUPON-AED250.jpeg';
        if (isType('p')) return 'assets/coupon_offer_UPDATED/Fujairah/P-COUPON-AED500.jpeg';

        // Heuristic mapping for other types
        if (isType('m') || isType('t') || isType('y')) {
          print("Heuristic C triggered for $normalizedName");
          return 'assets/coupon_offer_UPDATED/Fujairah/C-COUPON-AED315.jpeg';
        }
        if (isType('l') || isType('s') || isType('w') || isType('x') || isType('v') || isType('q')) {
          print("Heuristic B triggered for $normalizedName");
          return 'assets/coupon_offer_UPDATED/Fujairah/B-COUPON-AED155.jpeg';
        }
        if (isType('g') || isType('k') || isType('r') || isType('u')) {
          print("Heuristic A triggered for $normalizedName");
          return 'assets/coupon_offer_UPDATED/Fujairah/A-COUPON-AED65.jpeg';
        }

        print("Fallthrough for $normalizedName in Al barsha");
      }
      else if (folder == 'Test_region') {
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



      print("Returning default Al barsha A coupon");
      String defaultPath = 'assets/coupon_offer_UPDATED/al_barsha/A-COUPON-AED65.jpeg';
      print("Default path: $defaultPath");
      return defaultPath;
    }
    // alertDialog.show(
    //   context: context,
    //   message: "This section will commence only after the successful completion of all tasks and functionalities related to the Operator module, ensuring that all required processes are fully implemented and operational",
    // );
    int phoneOrderCount = 11;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesExecutiveProvider>(builder: (context2, value, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        body:Consumer<SalesExecutiveProvider>(
          builder: (context2, executive, child) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(14.55),
            child: Column(
              children: [
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(8)),
                  child: Column(

                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Text_Widget(
                            text: "Daily closing status : ",
                            fontSize: 14,
                            color: grey5454,
                            fontweight: FontWeight.w400,
                          ),
                          Text_Widget(
                            text: executive.dailyClosingStatus,
                            fontSize: 14,
                            color: executive.dailyClosingStatus == "Closed"?
                            Colors.green : orange9500,
                            fontweight: FontWeight.w400,
                          ),
                          sizedBoxWT8,
                        ],
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                      executive.shortageItemsForReport.isEmpty?
                      const SizedBox.shrink():
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Header Section
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(0.17),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Shortage",
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: executive.shortageStatus == 'APPROVED' ? Colors.green : Colors.orange,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Text(
                                      executive.shortageStatus,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Table Header
                            if (executive.shortageItemsForReport.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  border: Border(
                                    bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                                  ),
                                ),
                                child: const Row(
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        "Product",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Quantity",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Amount",
                                        textAlign: TextAlign.end,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            // Data Rows
                            if (executive.shortageItemsForReport.isEmpty)
                              Container(
                                padding: const EdgeInsets.all(20),
                                child: const Text(
                                  "No shortage items",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              )
                            else
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: executive.shortageItemsForReport.length,
                                itemBuilder: (context, index) {
                                  final item = executive.shortageItemsForReport[index];
                                  final amount = (item['price'] ?? 0.0) * (item['count'] ?? 0);
                                  final isLastItem = index == executive.shortageItemsForReport.length - 1;

                                  return Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      border: !isLastItem
                                          ? Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1))
                                          : null,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Text(
                                            item['name'] ?? "",
                                            style: const TextStyle(
                                              color: Colors.red,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            "${item['count'] ?? 0}",
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              color: Colors.red,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            "${amount.toString()}",
                                            textAlign: TextAlign.end,
                                            style: const TextStyle(
                                              color: Colors.red,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            if (executive.shortageRemarks.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border(
                                    top: BorderSide(color: Colors.grey[300]!, width: 1),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Reason",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...executive.shortageRemarks.map((remark) => Padding(
                                      padding: const EdgeInsets.only(bottom: 6),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            "• ",
                                            style: TextStyle(
                                              color: Colors.black54,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              remark,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 15,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )).toList(),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      executive.excessItemsForReport.isEmpty?
                      SizedBox.shrink():
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            // Header Section
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.green.withOpacity(0.17),
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "Excess",
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Table Header
                            if (executive.excessItemsForReport.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  border: Border(
                                    bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                                  ),
                                ),
                                child: const Row(
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Text(
                                        "Product",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Quantity",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text(
                                        "Amount",
                                        textAlign: TextAlign.end,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                            // Data Rows
                            if (executive.excessItemsForReport.isEmpty)
                              Container(
                                padding: const EdgeInsets.all(20),
                                child: const Text(
                                  "No excess items",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              )
                            else
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: executive.excessItemsForReport.length,
                                itemBuilder: (context, index) {
                                  final item = executive.excessItemsForReport[index];
                                  final amount = (item['price'] ?? 0.0) * (item['count'] ?? 0);
                                  final isLastItem = index == executive.excessItemsForReport.length - 1;

                                  return Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                    decoration: BoxDecoration(
                                      border: !isLastItem
                                          ? Border(bottom: BorderSide(color: Colors.grey[200]!, width: 1))
                                          : null,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 3,
                                          child: Text(
                                            item['name'] ?? "",
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            "${item['count'] ?? 0}",
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            "${amount.toString()}",
                                            textAlign: TextAlign.end,
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            if (executive.excessRemarks.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border(
                                    top: BorderSide(color: Colors.grey[300]!, width: 1),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Reason",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...executive.excessRemarks.map((remark) => Padding(
                                      padding: const EdgeInsets.only(bottom: 6),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            "• ",
                                            style: TextStyle(
                                              color: Colors.black54,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Expanded(
                                            child: Text(
                                              remark,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 15,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )).toList(),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Consumer<SalesExecutiveProvider>(
                    builder: (context12,salesExPro,child) {
                      final status = salesExPro.driverCurrentStatus;

                      if (status == null||salesExPro.currentStatusLoader) {
                        return const Padding(
                          padding: EdgeInsets.only(top:55),
                          child: Center(
                            child: SizedBox(
                                width: 30,
                                height: 30,
                                child: CircularProgressIndicator(color: blue2C3F,)),
                          ),
                        ); // or a placeholder widget
                      }
                      return Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          const SizedBox(
                            height: 13,
                          ),

                          Container(
                            height: 108,
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                vertical: 14, horizontal: 26),
                            // margin: const EdgeInsets.symmetric(
                            //   horizontal: 16,
                            // ),
                            decoration: BoxDecoration(
                                color: blue4E9E,
                                borderRadius: BorderRadius.circular(17),
                                image: const DecorationImage(
                                  image:
                                  AssetImage('assets/bottleStatusBG_Img.png'),
                                  fit: BoxFit.cover,
                                )),
                            child: Column(
                              children: [
                                FittedBox(
                                  child: Text_Widget(
                                    text: '5 Gallon Bottles ',
                                    color: whiteFFFF,
                                    fontSize: font14,
                                    fontweight: wt600,
                                  ),
                                ),
                                sizedBoxHT10,
                                SizedBox(
                                  height: 50,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            const SizedBox(
                                                height: 50,
                                                child: Image(
                                                    image: AssetImage(
                                                        'assets/bottleFilled_Img.png'))),
                                            sizedBoxWT10,
                                            Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                children: [
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: '${salesExPro.driverCurrentStatus!.filledFiveGallonStock}',
                                                      fontSize: font14,
                                                      fontweight: wt600,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: "Filled",
                                                      fontSize: font12,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            const SizedBox(
                                                height: 50,
                                                child: Image(
                                                    image: AssetImage(
                                                        'assets/bottleEmpty_Img.png'))),
                                            sizedBoxWT10,
                                            Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                children: [
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: '${salesExPro.driverCurrentStatus!.emptyFiveGallonStock}',
                                                      fontSize: font14,
                                                      fontweight: wt600,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: 'Empty',
                                                      fontSize: font12,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            const SizedBox(
                                                height: 50,
                                                child: Image(
                                                    image: AssetImage(
                                                        'assets/bottleDamage_Img.png'))),
                                            sizedBoxWT10,
                                            Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                                children: [
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text:
                                                      '${salesExPro.finalDamagedCount}',
                                                      fontSize: font14,
                                                      fontweight: wt600,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                  FittedBox(
                                                    child: Text_Widget(
                                                      text: 'Damaged',
                                                      fontSize: font12,
                                                      color: whiteFFFF,
                                                    ),
                                                  ),
                                                ],
                                              ),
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
                          SizedBox(
                            height: 20,
                          ),

                          Text_Widget(
                            text: 'Pet Bottles',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: salesExPro.driverCurrentStatus!.petBottles.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final petBottle = salesExPro.driverCurrentStatus!.petBottles[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 40,
                                      width: 40,
                                      margin: EdgeInsets.only(right: 10),
                                      padding: EdgeInsets.all(3),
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
                                        child:
                                            Image.asset(getProductAssetImage(petBottle.name, petBottle.categoryName),),
                                        // Image.network(petBottle.productImage)
                                    ),
                                    Text_Widget(
                                      text: petBottle.name,
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: '${petBottle.stock}',
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          Text_Widget(
                            text: 'Accessories',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          const SizedBox(
                            height: 13,
                          ),
                          ListView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: salesExPro.driverCurrentStatus!.accessories.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final accessory = salesExPro.driverCurrentStatus!.accessories[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height:40,
                                      width: 40,
                                      margin: EdgeInsets.only(right: 10),
                                      padding: EdgeInsets.all(6),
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
                                        child:Image.network(accessory.productImage)
                                    ),
                                    Text_Widget(
                                      text: accessory.name,
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: '${accessory.stock}',
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text_Widget(
                            text: 'Others',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          const SizedBox(
                            height: 13,
                          ),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: salesExPro.driverCurrentStatus!.others.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final otherItem = salesExPro.driverCurrentStatus!.others[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 3, vertical: 8),
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 40,
                                      width: 40,
                                      margin: EdgeInsets.only(right: 10),
                                      padding: EdgeInsets.all(6),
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
                                        child:
                                        Image.asset(getProductAssetImage(otherItem.name, otherItem.categoryName),),

                                        // Image.network(otherItem.productImage)
                                    ),
                                    Text_Widget(
                                      text: otherItem.name,
                                      fontSize: font14,
                                    ),
                                    Spacer(),
                                    Text_Widget(
                                      text: '${otherItem.stock}',
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text_Widget(
                            text: 'Coupons',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          const SizedBox(height: 13),
                          value.staffCoupons.isEmpty
                              ? Container(
                            padding: const EdgeInsets.all(16),
                            margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                            ),
                            child: Center(
                              child: Text(
                                'No Coupons Available',
                                style: TextStyle(color: Colors.grey, fontSize: 14),
                              ),
                            ),
                          )
                              : ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: value.staffCoupons.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final coupon = value.staffCoupons[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Row(
                                    children: [
                                      // Coupon Image
                                      Container(
                                        height: 40,
                                        width: 50,
                                        margin: EdgeInsets.only(right: 10),
                                        // padding: EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          boxShadow: const [
                                            BoxShadow(
                                              color: grey0D0D,
                                              blurRadius: 1,
                                              spreadRadius: 1,
                                            ),
                                          ],
                                          color: whiteFFFF,
                                        ),
                                        child: FutureBuilder<String>(
                                          future: getCouponAssetImage(coupon.name, ""),
                                          builder: (context, snapshot) {
                                            if (snapshot.hasData) {
                                              String assetPath = snapshot.data!;
                                              // print("Loading coupon asset: $assetPath");
                                              return Image.asset(
                                                assetPath,
                                                // fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) {
                                                  // print("❌ Error loading asset: $assetPath");
                                                  // print("Error details: $error");
                                                  // print("Stack trace: $stackTrace");
                                                  return Image.asset(
                                                    'assets/coupen_Img.png',
                                                    fit: BoxFit.cover,
                                                  );
                                                },
                                              );
                                            }
                                            return Image.asset(
                                              'assets/coupen_Img.png',
                                              fit: BoxFit.cover,
                                            );
                                          },
                                        ),
                                      ),

                                      // Coupon Details
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: coupon.name,
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            SizedBox(height: 4),
                                            Row(
                                              children: [
                                                Text(
                                                  'Serial: ${coupon.serialNumber}',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    color: Colors.grey.shade600,
                                                  ),
                                                ),
                                                SizedBox(width: 10),
                                                Text(
                                                  'Leafs: ${coupon.leafCount}',
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    color: Colors.grey.shade600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Stock Count
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: greenFFBA.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: value.istockLoading
                                            ? Text(
                                          "Loading...",
                                          style: TextStyle(color: Colors.green, fontSize: 13),
                                        )
                                            : Text_Widget(
                                          text: '${coupon.stock}',
                                          fontSize: font16,
                                          fontweight: wt600,
                                          color: Colors.green,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          sizedBoxHT25,


                        ],
                      );
                    }
                ),
                sizedBoxHT15,
                InkWell(
                    onTap: () {
                      value.loadingFiveGallonBottleController.clear();
                      value.loadedEmptyFiveGallonBottleController.clear();
                      callNext(const markExess(), context);
                    },
                    child: const ButtonContainer(
                        ButtonName: 'Mark Shortage or Excess')),
                const SizedBox(
                  height: 13,
                ),
                InkWell(
                  onTap: () async {
                    callNext(MarkDamagePage(), context);
                  },
                    child: const ButtonContainer(
                        ButtonName: 'Mark Damage')
                ),





                // Image.asset("assets/gif/truck.gif"),
                // // TruckAnimationWidget(),
                // SizedBox(
                //   height: 10,
                // ),
                // Text_Widget(
                //   text: 'Pet Bottles',
                //   fontSize: font14,
                //   fontweight: wt600,
                // ),
                // ListView.builder(
                //   physics: const NeverScrollableScrollPhysics(),
                //   itemCount: petBottlesList.length,
                //   shrinkWrap: true,
                //   itemBuilder: (BuildContext context, int index) {
                //     final petBottle = petBottlesList[index];
                //     return Container(
                //       padding: const EdgeInsets.symmetric(
                //           vertical: 10, horizontal: 10),
                //       margin: const EdgeInsets.symmetric(
                //           horizontal: 3, vertical: 8),
                //       width: width / 1.1,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(15),
                //         color: whiteFFFF,
                //       ),
                //       child: Row(
                //         children: [
                //           Container(
                //             height: 50,
                //             width: 50,
                //             margin: EdgeInsets.only(right: 10),
                //             padding: EdgeInsets.all(3),
                //             decoration: BoxDecoration(
                //               borderRadius: BorderRadius.circular(10),
                //               boxShadow: const [
                //                 BoxShadow(
                //                   color: grey0D0D,
                //                   blurRadius: 1,
                //                   spreadRadius: 1,
                //                 ),
                //               ],
                //               color: whiteFFFF,
                //             ),
                //             child: Image.asset(PetBottlesImages[index],
                //                 scale: scales[index]),
                //           ),
                //           Text_Widget(
                //             text: petBottle.key,
                //             fontSize: font14,
                //           ),
                //           const Spacer(),
                //           Text_Widget(
                //             text: '${petBottle.value.abs()}',
                //             fontSize: font16,
                //             fontweight: wt600,
                //           ),
                //         ],
                //       ),
                //     );
                //   },
                // ),
                // Text_Widget(
                //   text: 'Accessories',
                //   fontSize: font14,
                //   fontweight: wt600,
                // ),
                // SizedBox(
                //   height: 13,
                // ),
                // ListView.builder(
                //   physics: NeverScrollableScrollPhysics(),
                //   itemCount: accessoriesList.length,
                //   shrinkWrap: true,
                //   itemBuilder: (BuildContext context, int index) {
                //     final accessory = accessoriesList[index];
                //     return Container(
                //       padding: const EdgeInsets.symmetric(
                //           vertical: 10, horizontal: 10),
                //       margin: EdgeInsets.symmetric(
                //           horizontal: 3, vertical: 8),
                //       width: width / 1.1,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(15),
                //         color: whiteFFFF,
                //       ),
                //       child: Row(
                //         children: [
                //           Container(
                //             height: height / 19,
                //             width: 50,
                //             margin: EdgeInsets.only(right: 10),
                //             padding: EdgeInsets.all(6),
                //             decoration: BoxDecoration(
                //               borderRadius: BorderRadius.circular(10),
                //               boxShadow: const [
                //                 BoxShadow(
                //                   color: grey0D0D,
                //                   blurRadius: 1,
                //                   spreadRadius: 1,
                //                 ),
                //               ],
                //               color: whiteFFFF,
                //             ),
                //             child: Image(
                //               image:
                //               AssetImage(PetBottlesImages[index]),
                //             ),
                //           ),
                //           Text_Widget(
                //             text: accessory.key,
                //             fontSize: font14,
                //           ),
                //           const Spacer(),
                //           Text_Widget(
                //             text: '${accessory.value.abs()}',
                //             fontSize: font16,
                //             fontweight: wt600,
                //           ),
                //         ],
                //       ),
                //     );
                //   },
                // ),
                sizedBoxHT15,
                Consumer<SalesExecutiveProvider>(
                    builder: (context34,salesExPro,child) {
                    return InkWell(
                      onTap: () {
                        DateTime day=DateTime.now();
                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                        salesExPro.setStockTransferDatesDefault();
                        salesExPro.selectedFilter="All";
                        // salesExPro.fetchStockTransferReport(regionId,userId,firstDate,endDate);
                     // callNext(InventoryScreen(regionId: regionId, userId:userId,), context);
                        salesExPro.fetchStockTransferReport(
                          regionId,
                          userId,
                          firstDate,endDate,
                          salesExPro.selectedProduct,);

                     callNext(InventoryScreenNew(regionId: regionId, userId: userId,), context);
                      },
                      child: Container(
                        height: 45,
                        padding: const EdgeInsets.only(left: 15,right: 15),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: blue8ED0,
                        ),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/icons/inventory_Icon.png',
                              scale: 2.5,
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              // text: 'Inventory',
                              text: 'Transfer Report',
                              fontSize: font14,
                              fontweight: wt500,
                              color: whiteFFFF,
                            ),
                            const Spacer(),
                            const Icon(Icons.navigate_next_outlined,
                                color: whiteFFFF, size: 22),
                          ],
                        ),
                      ),
                    );
                  }
                ),
                sizedBoxHT10,
                Consumer<SalesExecutiveProvider>(
                    builder: (context13,exe,child) {
                      return InkWell(
                        onTap: () async {
                          exe.executiveSelectedReportDate = DateTime.now();
                          exe.executiveSelectedReportCoupon = 'All';
                          exe.executiveFilteredReportData.clear();
                          exe.executiveReportCouponList.clear();
                          callNext(ExecutiveCouponReportPage(executiveId: userId), context);
                        },
                        child: Container(
                          // margin: const EdgeInsets.symmetric(horizontal: 8),
                          padding: const EdgeInsets.only(left: 15,top: 5,bottom: 5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: blue8ED0,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: width / 20,
                                height: height / 40,
                                alignment: Alignment.center,
                                child: Icon(
                                  CupertinoIcons.ticket_fill,
                                  color: CupertinoColors.white,
                                  size: height / 40,
                                ),
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: 'Coupon Report',
                                fontSize: font14,
                                fontweight: wt500,
                                color: whiteFFFF,
                              ),
                              Spacer(),
                              const Padding(
                                padding: EdgeInsets.all(8.0),
                                child: Icon(Icons.navigate_next_outlined,
                                    color: whiteFFFF, size: 20),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                ),
                sizedBoxHT15,
                Consumer<SalesExecutiveProvider>(
                    builder: (context23,saleExPro,child) {
                    return saleExPro.underSalesExecutivesList.isNotEmpty?
                      InkWell(
                      onTap: () {
                        saleExPro.clearDistributionControllers();
                    callNext(const ProductDistributionScreen(), context);
                      },
                      child: Container(
                        padding: const EdgeInsets.only(left: 15),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: blueF3FF,
                            border: Border.all(
                              color: blue3F9D,
                            )),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/icons/production_distribution.png',
                              scale: 4.5,
                              color: blue3F9D,
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              text: 'Product Distribution',
                              fontSize: font14,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () {
                                // callNext(ProductDistributionScreen(), context);
                              },
                              icon: const Icon(Icons.navigate_next_outlined,
                                  color: blue3F9D, size: 17),
                            ),
                          ],
                        ),
                      ),
                    ):const SizedBox();
                  }
                ),
                sizedBoxHT15,
                Consumer<SalesExecutiveProvider>(
                    builder: (context23,saleExPro,child) {
                    return saleExPro.underSalesExecutivesList.isNotEmpty?
                      InkWell(
                      onTap: () {
                        DateTime day=DateTime.now();
                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                        saleExPro.selectedExecutive?.staffName="Select Executive";
                        saleExPro.fetchProductDistributionReport(userId,firstDate,endDate);
                        saleExPro.setDistributionDatesDefault();
                      callNext(ProductionDistributionReport(userId: userId, regionId: regionId,), context);
                      },
                      child: Container(
                        padding: const EdgeInsets.only(left: 15),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: blueF3FF,
                            border: Border.all(
                              color: blue3F9D,
                            )),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/icons/production_distribution_report.png',
                              scale: 4.5,
                              color: blue3F9D,
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              text: 'Product Distribution Report',
                              fontSize: font14,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () {
                                // callNext(ProductionDistributionReport(), context);
                              },
                              icon: const Icon(Icons.navigate_next_outlined,
                                  color: blue3F9D, size: 17),
                            ),
                          ],
                        ),
                      ),
                    ):SizedBox();
                  }
                ),



              ],
            ),
          ),
        );
      })
      );
    });
  }
}


class MarkDamagePage extends StatefulWidget {
  @override
  State<MarkDamagePage> createState() => _MarkDamagePageState();
}

class _MarkDamagePageState extends State<MarkDamagePage> with SingleTickerProviderStateMixin {

  late TabController _tabController;
  int _previousTabIndex = 0;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);

    _tabController.animation!.addListener(() {
      final newIndex = _tabController.animation!.value.round();

      if (newIndex != _previousTabIndex) {
        _previousTabIndex = newIndex;

        final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);

        print("TAB SWITCH TRIGGERED - clearing ${provider.unloadedList.length} items");

        for (var item in provider.unloadedList) {
          print("Clearing controller hash=${item.controller.hashCode} text='${item.controller.text}'");
          item.controller.clear();
          if (item.additionalController != null) {
            item.additionalController!.clear();
          }
        }

        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: Appbar_Widget(
        title: 'Mark Damage',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () => Navigator.pop(context),
      ),

        body: SafeArea(
          child: Consumer<SalesExecutiveProvider>(
            builder: (context, value, child) {
              return Column(
                children: [

                  Container(
                    color: whiteFFFF,
                    child: TabBar(
                      controller: _tabController,
                      indicatorColor: Colors.black,
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.blue,
                      tabs: const [
                        Tab(text: "Filled Gallon"),
                        Tab(text: "Empty Gallon"),
                      ],
                    ),
                  ),


                  sizedBoxHT10,
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _KeepAliveWrapper(
                          child: _buildDamageList(
                            value: value,
                            category: "Five Gallon Filled Damage Bottle",
                          ),
                        ),
                        _KeepAliveWrapper(
                          child: _buildDamageList(
                            value: value,
                            category: "Empty Gallon Damage Bottle",
                          ),
                        ),
                      ],
                    ),
                  ),



                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, -2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: SecondaryButton_Widget(
                            text: "Cancel",
                            onPressed: () {
                              value.loadingFiveGallonBottleController.clear();
                              value.loadedEmptyFiveGallonBottleController.clear();

                              for (var item in value.unloadedList) {
                                item.controller.clear();
                                if (item.additionalController != null) {
                                  item.additionalController!.clear();
                                }
                              }
                              back(context);
                            },
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: PrimaryButton_Widget(
                            text: "Submit",
                            onPressed: () async {
                              bool hasValue = false;
                              for (var item in value.unloadedList) {
                                int quantity = int.tryParse(item.controller.text) ?? 0;
                                if (quantity > 0) {
                                  hasValue = true;
                                  break;
                                }
                              }

                              if (hasValue) {
                                int totalFilledCount = 0;
                                int totalEmptyCount = 0;

                                for (var item in value.unloadedList) {
                                  int quantity = int.tryParse(item.controller.text) ?? 0;
                                  if (quantity > 0) {
                                    if (item.productCategory == "Five Gallon Filled Damage Bottle") {
                                      totalFilledCount += quantity;
                                    } else if (item.productCategory == "Empty Gallon Damage Bottle") {
                                      totalEmptyCount += quantity;
                                    }
                                  }
                                }

                                SharedPreferences prefs = await SharedPreferences.getInstance();
                                String? staffId = prefs.getString('userId');

                                if (staffId == null || staffId.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Staff ID not found"),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                  return;
                                }

                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  useRootNavigator: true,
                                  builder: (BuildContext context) {
                                    return const Center(child: CircularProgressIndicator());
                                  },
                                );

                                bool isStockValid;
                                try {
                                  isStockValid = await value.validateDamageStockBeforeSubmit(
                                    context,
                                    staffId,
                                    totalFilledCount,
                                    totalEmptyCount,
                                  );
                                } catch (e) {
                                  if (mounted) Navigator.of(context, rootNavigator: true).pop();
                                  if (mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: const Text("Stock validation failed. Please try again."),
                                        backgroundColor: Colors.red,
                                        behavior: SnackBarBehavior.floating,
                                        duration: const Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                  print("validateDamageStockBeforeSubmit error: $e");
                                  return;
                                }


                                if (!isStockValid) {
                                  return;
                                }
                                if (mounted) Navigator.of(context, rootNavigator: true).pop();
                                bool? confirm = await showDialog<bool>(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      title: const Text(
                                        "Confirm Submit",
                                        style: TextStyle(fontWeight: FontWeight.w600),
                                      ),
                                      content: SingleChildScrollView(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const Text("Are you sure you want to submit the damage item?"),
                                            const SizedBox(height: 16),

                                            ...value.unloadedList
                                                .where((item) => (int.tryParse(item.controller.text) ?? 0) > 0)
                                                .map((item) {
                                              int qty = int.tryParse(item.controller.text) ?? 0;
                                              return Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 3),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        item.productName,
                                                        style: const TextStyle(fontSize: 14),
                                                      ),
                                                    ),
                                                    Text(
                                                      "$qty",
                                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }),

                                            const Divider(height: 20),

                                            if (totalFilledCount > 0)
                                              Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 4),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    const Text("Total Filled Gallon:",
                                                        style: TextStyle(fontWeight: FontWeight.w600)),
                                                    Text(
                                                      "$totalFilledCount",
                                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                            if (totalEmptyCount > 0)
                                              Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 4),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    const Text("Total Empty Gallon:",
                                                        style: TextStyle(fontWeight: FontWeight.w600)),
                                                    Text(
                                                      "$totalEmptyCount",
                                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context, false),
                                          child: const Text("Cancel"),
                                        ),
                                        TextButton(
                                          onPressed: () => Navigator.pop(context, true),
                                          child: const Text("Submit"),
                                        ),
                                      ],
                                    );
                                  },
                                );

                                if (confirm == true) {
                                  // Loading dialog
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (BuildContext context) {
                                      return WillPopScope(
                                        onWillPop: () async => false,
                                        child: Dialog(
                                          backgroundColor: Colors.transparent,
                                          child: Center(
                                            child: Image.asset(  'assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
                                          ),
                                        ),
                                      );
                                    },
                                  );

                                  try {
                                    value.loadingFiveGallonBottleController.text =
                                        totalFilledCount.toString();
                                    value.loadedEmptyFiveGallonBottleController.text =
                                        totalEmptyCount.toString();

                                    await value.submitDamageSeparately(
                                      totalFilledCount: totalFilledCount,
                                      totalEmptyCount: totalEmptyCount,
                                    );

                                    for (var item in value.unloadedList) {
                                      item.controller.clear();
                                      if (item.additionalController != null) {
                                        item.additionalController!.clear();
                                      }
                                    }

                                    Navigator.pop(context); // Loading dialog close
                                    back(context);
                                  } catch (e) {
                                    Navigator.pop(context); // Loading dialog close even on error
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: const Text("Submission failed. Please try again."),
                                        backgroundColor: Colors.red,
                                        behavior: SnackBarBehavior.floating,
                                        duration: const Duration(seconds: 2),
                                      ),
                                    );
                                    print("submitDamageSeparately error: $e");
                                  }
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Please enter at least one product quantity"),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              }
                            },
                            textColor: whiteFFFF,
                            backgroundColor: blue3F9D,
                            fontSize: 13,
                            fontweight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      );
  }

  Widget _buildDamageList({
    required SalesExecutiveProvider value,
    required String category,
  }) {
    final damageList =
    value.unloadedList.where((item) => item.productCategory == category).toList();

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: damageList.length,
      itemBuilder: (context, index) {
        final item = damageList[index];

        if (item.additionalController == null &&
            item.productName == "Others") {
          item.additionalController = TextEditingController();
        }

        return Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: damageTextFiled(
            controller: item.controller,
            iconData: Icons.arrow_downward_sharp,
            productColor: redD0CA,
            backgroundColor: Colors.white,
            quantityBoxColor: whiteF7F7,
            bottleText: item.productName,
            packageImagePath: 'assets/icons/package-received.png',
            showAdditionalTextField: item.productName == "Others",
            additionalController: item.additionalController,
            additionalHint: 'Type here',
          ),
        );
      },
    );
  }
}
class _KeepAliveWrapper extends StatefulWidget {
  final Widget child;

  const _KeepAliveWrapper({required this.child});

  @override
  State<_KeepAliveWrapper> createState() => _KeepAliveWrapperState();
}

class _KeepAliveWrapperState extends State<_KeepAliveWrapper>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
