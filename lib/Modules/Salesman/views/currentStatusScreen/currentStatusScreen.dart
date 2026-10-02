
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/appCachedImage.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog1.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../controllers/customerStatusScreenController.dart';
import '../../controllers/saleReportScreenController.dart';
import '../CouponPage/SalesmanCouponListingPage.dart';
import '../salesReportScreen.dart/views/product_wise_sale_screen.dart';

class CurrentStatusScreen extends StatelessWidget {
  final String userId;
  const CurrentStatusScreen({super.key, required this.userId});

  final List<double> scales = const [
    3,
    2.6,
    2.3,
    1,
  ];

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
    } else {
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
    //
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
    } else if (folder == 'al_barsha') {  // ← Changed to lowercase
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

    print("Returning default Al barsha A coupon");
    String defaultPath = 'assets/coupon_offer_UPDATED/al_barsha/A-COUPON-AED65.jpeg';
    print("Default path: $defaultPath");
    return defaultPath;
  }


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final provider = Provider.of<CustomerStatusScreenProvider>(context);
    // CustomAlertDialogNewScreen alertDialog = CustomAlertDialogNewScreen();
    // alertDialog.show(
    //   context: context,
    //   message: "This section will commence only after the successful completion of all tasks and functionalities related to the driver module, ensuring that all required processes are fully implemented and operational",
    // );
    return Scaffold(
        backgroundColor: greyF3F3,
        body: Padding(
          padding: const EdgeInsets.all(14.55),
          child: Consumer<SalesManProvider>(
            builder: (context12,salesmanPro,child) {
              return ListView(
                children: [
                  ///Daily Closing Status
                  if(salesmanPro.dailyClosingStatus.isNotEmpty)
                  Container(
                    height: 41,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                        color: whiteFFFF, borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text_Widget(
                          text: " : ",
                          fontSize: 12,
                          color: grey5454,
                        ),
                        Text_Widget(
                          text: salesmanPro.dailyClosingStatus,
                          // text: "Pending",
                          fontSize: 12,
                          color: salesmanPro.dailyClosingStatus=="CLOSED"?red30000:orange9500,
                        )
                      ],
                    ),
                  ),


                  Consumer<DriverProvider>(
                      builder: (context12,driverPro,child) {
                        final status = driverPro.driverCurrentStatus;
                        if (status == null||driverPro.istockLoading) {
                          return  Center(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 110),
                              child: Image.asset('assets/loading.gif', scale: 4.5,),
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
                                                      text: '${driverPro.driverCurrentStatus!.filledFiveGallonStock}',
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
                                                      text: '${driverPro.driverCurrentStatus!.emptyFiveGallonStock}',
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
                                                      '${driverPro.finalDamagedCount}',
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
                          const SizedBox(
                            height: 13,
                          ),
                          Consumer<SalesManProvider>(
                              builder: (context,salesPro,_) {
                                return Container(
                                  width: width,
                                    padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                                    decoration: BoxDecoration(
                                      color: blueF3FF,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text("Total Sales : ${salesPro.totalSold.toStringAsFixed(0)}",
                                      style: GoogleFonts.poppins(
                                        textStyle: GoogleFonts.poppins(
                                            color: blue3F9D,
                                            fontWeight:FontWeight.w500,
                                            fontSize: 15),
                                      ),));
                              }
                          ),
                          sizedBoxHT16,
                          Consumer2<SaleReportScreenProvider,SalesManProvider>(
                              builder: (context13,salesReportPro,salesmanPro,child) {
                                return InkWell(
                                  onTap: () async {
                                    DateTime day = DateTime.now();
                                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                    String formattedDate = DateFormat('dd-MM-yyyy').format(day);
                                    salesmanPro.updateHomeDate(formattedDate,day);
                                    SharedPreferences prefs = await SharedPreferences.getInstance();
                                    List<String>? routeId = prefs.getStringList('routeId')??[];
                                    salesReportPro.fetchProductCounts(userId: userId,startDate:firstDate ,endDate: endDate, routeId:routeId.first );
                                    callNext(ProductWiseSaleScreen(userId: userId, routeId:routeId.first ,), context);
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.only(left: 15,top: 5,bottom: 5),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: blue8ED0,
                                    ),
                                    child: Row(
                                      children: [
                                        Image.asset('assets/icons/inventory_Icon.png',height: 20,width: 20,),
                                        sizedBoxWT10,
                                        Text_Widget(
                                          text: 'Product wise sales ',
                                          fontSize: font14,
                                          fontweight: wt500,
                                          color: whiteFFFF,
                                        ),
                                        const Spacer(),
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
                          sizedBoxHT16,
                          Consumer2<SaleReportScreenProvider, SalesManProvider>(
                            builder: (context13, salesReportPro, salesmanPro, child) {
                              return salesmanPro.isLoadingSalesmanCouponPending
                                  ? Center(
                                child: Image.asset('assets/loading.gif', scale: 4.5),
                              )
                                  : InkWell(
                                onTap: () async {
                                  await salesmanPro.getSalesmanPendingCoupons(userId);
                                  if (!context13.mounted) return;
                                  callNext(
                                    SalesmanCouponListingPage(salesmanId: userId),
                                    context,
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.only(left: 15, top: 5, bottom: 5),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: blue8ED0,
                                  ),
                                  child: Row(
                                    children: [
                                     const Icon(
                                          CupertinoIcons.ticket_fill,
                                          color: Colors.white,
                                          size:  20,
                                        ),
                                      sizedBoxWT10,
                                      Text_Widget(
                                        text: 'Coupons',
                                        fontSize: font14,
                                        fontweight: wt500,
                                        color: whiteFFFF,
                                      ),
                                      const Spacer(),
                                      const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Icon(
                                          Icons.navigate_next_outlined,
                                          color: whiteFFFF,
                                          size: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          sizedBoxHT16,
                          Text_Widget(
                            text: 'Pet Bottles',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: driverPro.driverCurrentStatus!.petBottles.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final petBottle = driverPro.driverCurrentStatus!.petBottles[index];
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
                                      margin: const EdgeInsets.only(right: 10),
                                      padding: const EdgeInsets.all(3),
                                      decoration: BoxDecoration(

                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x4D9E9E9E),
                                            blurRadius: 1,
                                            spreadRadius: 1,
                                          ),
                                        ],
                                        color: whiteFFFF,
                                      ),
                                      child: AppCachedImage(
                                        imageUrl: petBottle.productImage,
                                        fit: BoxFit.contain,
                                        errorWidget: const Icon(Icons.image_not_supported, size: 20),
                                      ),
                                      // child:Image.asset('assets/petBottles/petBottle.png',scale: 3,
                                      //   // scale: scales[index]
                                      // ),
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
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: driverPro.driverCurrentStatus!.accessories.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context58, int index) {
                              final accessory = driverPro.driverCurrentStatus!.accessories[index];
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
                                      margin: const EdgeInsets.only(right: 10),
                                      padding: EdgeInsets.all(() {
                                        String name = accessory.name.toLowerCase();
                                        if (name.contains("manual") && name.contains("pump")) return 4.0;
                                        if (name.contains("hot") && name.contains("cool") && name.contains("dispenser")) return 4.0;
                                        if (name.contains("mini") && name.contains("water") && name.contains("dispenser")) return 4.0;
                                        if (name.contains("4") && name.contains("gallon") && name.contains("bottle")) return 4.0;
                                        return 6.0;
                                      }()),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x4D9E9E9E),
                                            blurRadius: 1,
                                            spreadRadius: 1,
                                          ),
                                        ],
                                        color: whiteFFFF,
                                      ),
                                      child: AppCachedImage(
                                        imageUrl: accessory.productImage,
                                        fit: BoxFit.contain,
                                        errorWidget: const Icon(Icons.image_not_supported, size: 20),
                                      ),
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
                            itemCount: driverPro.driverCurrentStatus!.others.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final otherItem = driverPro.driverCurrentStatus!.others[index];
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
                                      margin: const EdgeInsets.only(right: 10),
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x4D9E9E9E),
                                            blurRadius: 1,
                                            spreadRadius: 1,
                                          ),
                                        ],
                                        color: whiteFFFF,
                                      ),
                                      child: AppCachedImage(
                                        imageUrl: otherItem.productImage,
                                        fit: BoxFit.contain,
                                        errorWidget: const Icon(Icons.image_not_supported, size: 20),
                                      ),
                                    ),
                                    Text_Widget(
                                      text: otherItem.name,
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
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
                            height: 13,
                          ),

                          // Service Cooler Section
                          Text_Widget(
                            text: 'Service Cooler',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          const SizedBox(height: 13),
                          ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: driverPro.driverCurrentStatus!.serviceCoolers.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final serviceItem = driverPro.driverCurrentStatus!.serviceCoolers[index];
                              return Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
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
                                      margin: const EdgeInsets.only(right: 10),
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x4D9E9E9E),
                                            blurRadius: 1,
                                            spreadRadius: 1,
                                          ),
                                        ],
                                        color: whiteFFFF,
                                      ),
                                      child: Image.asset(
                                        getProductAssetImage(serviceItem.name, 'service'),
                                        fit: BoxFit.contain,
                                        errorBuilder: (context, error, stackTrace) =>
                                        const Icon(Icons.inventory_2, size: 24, color: Colors.grey),
                                      ),
                                    ),
                                    Text_Widget(
                                      text: serviceItem.name,
                                      fontSize: font14,
                                    ),
                                    const Spacer(),
                                    Text_Widget(
                                      text: '${serviceItem.stock}',
                                      fontSize: font16,
                                      fontweight: wt600,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 20),
                          Text_Widget(
                            text: 'Coupons',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          const SizedBox(height: 13),

                          driverPro.staffCoupons.isEmpty
                              ? Container(
                            padding: const EdgeInsets.all(16),
                            margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                            ),
                            child: const Center(
                              child: Text(
                                'No Coupons Available',
                                style: TextStyle(color: Colors.grey, fontSize: 14),
                              ),
                            ),
                          )
                              : ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: driverPro.staffCoupons.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              final coupon = driverPro.staffCoupons[index];
                              final isExpanded = driverPro.expandedCouponId == coupon.couponId;
                              final isLoadingNumbers = driverPro.loadingCouponIds.contains(coupon.couponId);
                              final numbers = driverPro.couponNumbersCache[coupon.couponId] ?? [];

                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(15),
                                    border: isExpanded
                                        ? Border.all(
                                            color: Colors.green.shade600.withValues(alpha: 0.5),
                                            width: 1.2,
                                          )
                                        : null,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          // Coupon Image
                                          Container(
                                            height: 40,
                                            width: 50,
                                            margin: const EdgeInsets.only(right: 10),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(5),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Color(0x4D9E9E9E),
                                                  blurRadius: 1,
                                                  spreadRadius: 1,
                                                ),
                                              ],
                                              color: whiteFFFF,
                                            ),
                                            child: FutureBuilder<String>(
                                              future: getCouponAssetImage(coupon.name, driverPro.driverCurrentStatus?.regionName ?? ""),
                                              builder: (context, snapshot) {
                                                if (snapshot.hasData) {
                                                  return AppCachedImage(
                                                    imageUrl: coupon.image,
                                                    fit: BoxFit.cover,
                                                    errorWidget: Image.asset(
                                                      'assets/coupen_Img.png',
                                                      fit: BoxFit.cover,
                                                    ),
                                                  );
                                                }
                                                return Image.asset(
                                                  'assets/coupen_Img.png',
                                                  fit: BoxFit.cover,
                                                );
                                              },
                                            ),
                                          ),

                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                  text: coupon.name,
                                                  fontSize: font14,
                                                  fontweight: wt600,
                                                ),
                                                const SizedBox(height: 4),
                                                Row(
                                                  children: [
                                                    Text(
                                                      'Serial: ${coupon.serialNumber}',
                                                      style: TextStyle(
                                                        fontSize: 11,
                                                        color: Colors.grey.shade600,
                                                      ),
                                                    ),
                                                    const SizedBox(width: 10),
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

                                          // Stock Count with interactive arrow down
                                          InkWell(
                                            onTap: () => driverPro.toggleCouponExpanded(userId, coupon.couponId),
                                            borderRadius: BorderRadius.circular(8),
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                              decoration: BoxDecoration(
                                                color: isExpanded
                                                    ? greenFFBA.withValues(alpha: 0.35)
                                                    : greenFFBA.withValues(alpha: 0.2),
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(
                                                  color: isExpanded ? Colors.green.shade700 : Colors.green.withValues(alpha: 0.3),
                                                  width: 1,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text_Widget(
                                                    text: '${driverPro.couponNumbersCache.containsKey(coupon.couponId) ? driverPro.couponNumbersCache[coupon.couponId]!.length : (coupon.stock < 0 ? 0 : coupon.stock)}',
                                                    fontSize: font16,
                                                    fontweight: wt600,
                                                    color: Colors.green.shade800,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Icon(
                                                    isExpanded
                                                        ? Icons.keyboard_arrow_up_rounded
                                                        : Icons.keyboard_arrow_down_rounded,
                                                    size: 18,
                                                    color: Colors.green.shade800,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      // Accordion expansion: Current Held Coupon Numbers
                                      if (isExpanded) ...[
                                        const SizedBox(height: 10),
                                        const Divider(height: 1),
                                        const SizedBox(height: 8),
                                        if (isLoadingNumbers)
                                          const Padding(
                                            padding: EdgeInsets.symmetric(vertical: 8),
                                            child: Center(
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  SizedBox(
                                                    width: 14,
                                                    height: 14,
                                                    child: CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                      color: Colors.green,
                                                    ),
                                                  ),
                                                  SizedBox(width: 8),
                                                  Text(
                                                    "Loading coupon numbers...",
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      color: Color(0xFF64748B),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          )
                                        else if (numbers.isEmpty)
                                          const Padding(
                                            padding: EdgeInsets.symmetric(vertical: 6),
                                            child: Text(
                                              "No specific coupon numbers found in stock.",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey,
                                                fontStyle: FontStyle.italic,
                                              ),
                                            ),
                                          )
                                        else ...[
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "Current Held Books (${numbers.length}):",
                                                style: const TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w600,
                                                  color: Color(0xFF64748B),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          Wrap(
                                            spacing: 6,
                                            runSpacing: 6,
                                            children: numbers.map((numStr) {
                                              return Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFF1F5F9),
                                                  borderRadius: BorderRadius.circular(6),
                                                  border: Border.all(color: const Color(0xFFCBD5E1)),
                                                ),
                                                child: Text(
                                                  numStr,
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w600,
                                                    color: Color(0xFF334155),
                                                  ),
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                        ],
                                      ],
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
                  ///5 Gallon Bottles - 50

                  // if (_showSpecialOrderSection) SpecialOrderSection(),
                  // SizedBox(
                  //   height: 13,
                  // ),
                  if (provider.isOrderSubmitted) const SpecialOrderSection(),

                  ///Special Order Request
                  const SizedBox(
                    height: 13,
                  ),
                  // InkWell(
                  //     onTap: () {
                  //       provider.clearFields();
                  //       callNext(CustomAlertDialog1(), context);
                  //     },
                  //     // onTap: () => SpecialOrderDialog(context),
                  //     child: ButtonContainer(ButtonName: 'Special Order Request')),
                  const SizedBox(
                    height: 13,
                  ),

                  ///Coupon Book Report
                  // InkWell(
                  //     onTap: () {
                  //       callNext(CouponBookReport(), context);
                  //     },
                  //     child: ButtonContainer(
                  //       ButtonName: 'Coupon Book Report',
                  //       buttonColor: whiteFFFF,
                  //     )),
                ],
              );
            }
          ),
        ));
  }

  void SpecialOrderDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return callNext(CustomAlertDialog1, context);
      },
    );
  }
  // void SpecialOrderDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (context) {
  //       return AlertDialog(
  //         backgroundColor: greyF3F3,
  //         insetPadding:
  //             const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
  //         shape: RoundedRectangleBorder(
  //           borderRadius: BorderRadius.circular(20),
  //         ),
  //         content: CustomAlertDialog1(
  //           onSubmit: () {
  //             setState(() {
  //               // Update the state to show the special order section
  //               _showSpecialOrderSection =
  //                   true; // Assuming this variable controls visibility
  //             });
  //           },
  //         ),
  //       );
  //     },
  //   );
  // }
}

class StatusCard extends StatelessWidget {
  const StatusCard(
      {super.key,
      required this.text,
      required this.iconName,
      required this.count});
  final String text;
  final String iconName;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      height: 51,
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Container(
            height: 37,
            width: 37,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(9),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 155, 150, 150),
                  spreadRadius: 0.05,
                  offset: Offset(.05, 0.05),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Center(
                child: Image.asset(iconName),
              ),
            ),
          ),
          const SizedBox(
            width: 8,
          ),
          Text_Widget(
            text: text,
            color: black0000,
            fontSize: 13,
            fontweight: FontWeight.w400,
          ),
          const Spacer(),
          Text_Widget(
            color: black0000,
            text: count.toString(),
            fontSize: 15,
            fontweight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}

class SpecialOrderStatusCard extends StatelessWidget {
  const SpecialOrderStatusCard(
      {super.key,
      required this.text,
      required this.iconName,
      required this.count});
  final String text;
  final String iconName;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      height: 65,
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Container(
            height: 37,
            width: 37,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(9),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 155, 150, 150),
                  spreadRadius: 0.05,
                  offset: Offset(.05, 0.05),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(iconName),
            ),
          ),
          const SizedBox(
            width: 8,
          ),
          Text_Widget(
            text: text,
            color: black0000,
            fontSize: 13,
            fontweight: FontWeight.w400,
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            height: 40,
            decoration: BoxDecoration(
                color: greyF4F5, borderRadius: BorderRadius.circular(6)),
            child: Row(
              children: [
                Image.asset(
                  "assets/icons/package-sent.png",
                  scale: 4,
                  color: black0000,
                ),
                const SizedBox(
                  width: 1,
                ),
                Text_Widget(
                  color: black0000,
                  text: count.toString(),
                  fontSize: 15,
                  fontweight: FontWeight.w600,
                ),
                const Text('     ')
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonContainer extends StatelessWidget {
  const ButtonContainer(
      {super.key, required this.ButtonName, this.buttonColor});

  final String ButtonName;
  final Color? buttonColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 51,
      decoration: BoxDecoration(
        color: buttonColor ??
            blueF3FF, // Default color if no buttonColor is provided
        border: Border.all(color: blue3F9D),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Center(
        child: Text_Widget(
          color: blue3F9D,
          text: ButtonName,
          fontSize: 13,
          fontweight: FontWeight.w500,
        ),
      ),
    );
  }
}

class SpecialOrderSection extends StatelessWidget {
  const SpecialOrderSection({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Row(
          children: [
            Image.asset(
              "assets/icons/package-sent.png",
              scale: 4,
            ),
            const Text_Widget(
              text: "Special Orders",
              fontSize: 13,
              color: black0000,
              fontweight: FontWeight.w600,
            ),
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Container(
          width: width,
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          decoration: BoxDecoration(
            color: blueF3FF,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Consumer<CustomerStatusScreenProvider>(
            builder: (context, sValue, child) {
              return Wrap(
                spacing: 10, // Horizontal space between containers
                runSpacing: 10, // Vertical space between rows
                children: sValue.submittedOrders.map<Widget>((order) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisSize:
                          MainAxisSize.min, // Adjust width based on content
                      children: [
                        Text_Widget(
                          text: order['name'],
                          fontSize: 13,
                          fontweight: FontWeight.w500,
                        ),
                        const SizedBox(width: 5),
                        Text_Widget(
                          text: order['count'],
                          fontSize: 13,
                          fontweight: FontWeight.w500,
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
        )
      ],
    );
  }
}

class ShortageOrderSection extends StatelessWidget {
  const ShortageOrderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Image.asset(
              "assets/icons/package-sent.png",
              scale: 4,
            ),
            const Text_Widget(
              text: "Shortages",
              fontSize: 13,
              color: black0000,
              fontweight: FontWeight.w600,
            ),
          ],
        ),
        const SizedBox(
          height: 5,
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
          height: 55,
          decoration: BoxDecoration(
              color: redD0CA, borderRadius: BorderRadius.circular(11)),
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Container(
                height: 26,
                padding: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(5)),
                child: const Center(
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "cooler ",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      ),
                      Text_Widget(
                        text: "2",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxWT10,
              Container(
                height: 26,
                padding: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(5)),
                child: const Center(
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "cooler ",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      ),
                      Text_Widget(
                        text: "2",
                        fontSize: 13,
                        fontweight: FontWeight.w500,
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
