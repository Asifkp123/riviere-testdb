import 'dart:convert';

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
import 'package:riviere/Modules/Driver/views/specialOrderRequest.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog2.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Widgets/AccessoriesWidget.dart';
import 'package:riviere/Widgets/petBottlesWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../Sales Executive/views/homeScreen/view/TaskScreenForSe/locationShiftCustomers.dart';
import '../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../Salesman/views/salesReportScreen.dart/views/product_wise_sale_screen.dart';
import '../../../Store Operator/Provider/DbProviderForStoreOperator.dart';
import '../../../Store Operator/modals/class.dart';
import '../CouponPage/DriverCouponReportPage.dart';

class HomeScreen_Driver extends StatefulWidget {
  String userId;
  String userName;
  String userPhone;
  String userRoute;
  String userRouteId;
  String userRegionId;
  String userRegion;
  String userDesignation;
  HomeScreen_Driver({
    super.key,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.userRoute,
    required this.userRouteId,
    required this.userRegionId,
    required this.userRegion,
    required this.userDesignation,
  });

  @override
  State<HomeScreen_Driver> createState() => _HomeScreen_DriverState();
}

class _HomeScreen_DriverState extends State<HomeScreen_Driver> {
  String? cachedRegion;

  @override
  void initState() {
    super.initState();
    _loadRegion();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final driverPro = Provider.of<DriverProvider>(context, listen: false);
        driverPro.getStaffCouponsHome(widget.userId);
        driverPro.fetchDriverStatus(widget.userRouteId);
      }
    });
  }

  Future<void> _loadRegion() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      cachedRegion = prefs.getString("region") ?? widget.userRegion;
    });
  }

  String getProductAssetImage(String productName, String categoryName) {
    String name = productName.toLowerCase();
    String category = categoryName.toLowerCase();
    if (category == 'accessories') {
      if (name.contains("hot") && name.contains("cool"))
        return 'assets/hotandcool.png';
      if (name.contains("manual") && name.contains("pump"))
        return 'assets/manual pump.png';
      if (name.contains("mini")) return 'assets/miniwaterdispenser.png';
      if (name.contains("rack") || name.contains("stand"))
        return 'assets/bottleRak.png';
      if (name.contains("gallon")) return 'assets/bottleFilled_Img.png';
      if (name.contains("cup")) return 'assets/cupholder.png';
    }
    return 'assets/petBottles/petBottle.png';
  }

  String getSyncCouponImage(String couponName) {
    if (cachedRegion == null) return 'assets/coupen_Img.png';

    String region = cachedRegion!.toLowerCase();
    String normalizedName = couponName.toLowerCase();
    String folder = '';
    if (region.contains('abu dhabi'))
      folder = 'abudhabi';
    else if (region.contains('ajman'))
      folder = 'ajman';
    else if (region.contains('al ain'))
      folder = 'al ain';
    else if (region.contains('dubai') || region.contains('sharjah'))
      folder = 'dxb and srj';
    else if (region.contains('fujairah'))
      folder = 'fujairah';
    else if (region.contains('al barsha'))
      folder = 'al_barsha';
    else
      return 'assets/coupen_Img.png';

    RegExp couponPattern =
        RegExp(r'([a-z])\s+coupon|coupon\s+([a-z])', caseSensitive: false);
    Match? match = couponPattern.firstMatch(normalizedName);
    String letter = (match?.group(1) ?? match?.group(2) ?? 'a').toLowerCase();
    if (folder == 'al_barsha') {
      if (['m', 't', 'y'].contains(letter))
        return 'assets/coupon_offer_UPDATED/Fujairah/C-COUPON-AED315.jpeg';
      if (['l', 's', 'w', 'x', 'v', 'q'].contains(letter))
        return 'assets/coupon_offer_UPDATED/Fujairah/B-COUPON-AED155.jpeg';
      return 'assets/coupon_offer_UPDATED/al_barsha/A-COUPON-AED65.jpeg';
    }

    return 'assets/coupon_offer_UPDATED/$folder/${letter.toUpperCase()}-COUPON.jpg';
  }

  @override
  Widget build(BuildContext context) {
    int phoneOrderCount = 11;
    bool showPhoneOrderCount = phoneOrderCount == 0 ? false : true;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final driverProvider = Provider.of<DriverProvider>(context, listen: false);
    return Scaffold(
        backgroundColor: whiteF7F7,
        body: Consumer<DriverProvider>(builder: (context2, driver, child) {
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            const Text_Widget(
                              text: "Daily Closing Status : ",
                              fontSize: 14,
                              color: grey5454,
                              fontweight: FontWeight.w400,
                            ),
                            Text_Widget(
                              text: driver.dailyClosingStatus,
                              fontSize: 14,
                              color: orange9500,
                              fontweight: FontWeight.w400,
                            ),
                            sizedBoxWT8,
                          ],
                        ),
                        const SizedBox(
                          height: 13,
                        ),
                        driver.shortageItemsForReport.isEmpty
                            ? SizedBox.shrink()
                            : Container(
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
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
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: driver.shortageStatus ==
                                                      'APPROVED'
                                                  ? Colors.green
                                                  : Colors.orange,
                                              borderRadius:
                                                  BorderRadius.circular(15),
                                            ),
                                            child: Text(
                                              driver.shortageStatus,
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
                                    if (driver
                                        .shortageItemsForReport.isNotEmpty)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 12),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[100],
                                          border: Border(
                                            bottom: BorderSide(
                                                color: Colors.grey[300]!,
                                                width: 1),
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
                                    if (driver.shortageItemsForReport.isEmpty)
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
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: driver
                                            .shortageItemsForReport.length,
                                        itemBuilder: (context, index) {
                                          final item = driver
                                              .shortageItemsForReport[index];
                                          final amount =
                                              (item['price'] ?? 0.0) *
                                                  (item['count'] ?? 0);
                                          final isLastItem = index ==
                                              driver.shortageItemsForReport
                                                      .length -
                                                  1;

                                          return Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 12),
                                            decoration: BoxDecoration(
                                              border: !isLastItem
                                                  ? Border(
                                                      bottom: BorderSide(
                                                          color:
                                                              Colors.grey[200]!,
                                                          width: 1))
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
                                                      fontWeight:
                                                          FontWeight.w600,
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
                                                      fontWeight:
                                                          FontWeight.w600,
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
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    if (driver.shortageRemarks.isNotEmpty)
                                      Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: Border(
                                            top: BorderSide(
                                                color: Colors.grey[300]!,
                                                width: 1),
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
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
                                            ...driver.shortageRemarks
                                                .map((remark) => Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 6),
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            "• ",
                                                            style: TextStyle(
                                                              color: Colors
                                                                  .black54,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Text(
                                                              remark,
                                                              style:
                                                                  const TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 15,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ))
                                                .toList(),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                        const SizedBox(height: 16),
                        driver.excessItemsForReport.isEmpty
                            ? SizedBox.shrink()
                            : Container(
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
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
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
                                    if (driver.excessItemsForReport.isNotEmpty)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 12),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[100],
                                          border: Border(
                                            bottom: BorderSide(
                                                color: Colors.grey[300]!,
                                                width: 1),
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
                                    if (driver.excessItemsForReport.isEmpty)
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
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount:
                                            driver.excessItemsForReport.length,
                                        itemBuilder: (context, index) {
                                          final item = driver
                                              .excessItemsForReport[index];
                                          final amount =
                                              (item['price'] ?? 0.0) *
                                                  (item['count'] ?? 0);
                                          final isLastItem = index ==
                                              driver.excessItemsForReport
                                                      .length -
                                                  1;

                                          return Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 12),
                                            decoration: BoxDecoration(
                                              border: !isLastItem
                                                  ? Border(
                                                      bottom: BorderSide(
                                                          color:
                                                              Colors.grey[200]!,
                                                          width: 1))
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
                                                      fontWeight:
                                                          FontWeight.w600,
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
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 2,
                                                  child: Text(
                                                    amount.toString(),
                                                    textAlign: TextAlign.end,
                                                    style: const TextStyle(
                                                      color: Colors.green,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    if (driver.excessRemarks.isNotEmpty)
                                      Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: Border(
                                            top: BorderSide(
                                                color: Colors.grey[300]!,
                                                width: 1),
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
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
                                            ...driver.excessRemarks
                                                .map((remark) => Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              bottom: 6),
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          const Text(
                                                            "• ",
                                                            style: TextStyle(
                                                              color: Colors
                                                                  .black54,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                            ),
                                                          ),
                                                          Expanded(
                                                            child: Text(
                                                              remark,
                                                              style:
                                                                  const TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 15,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ))
                                                .toList(),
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
                  Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
                      builder: (context44, salesManPro, salesHomePro, child) {
                    return Container(
                      padding: const EdgeInsets.only(top: 10),
                      child: InkWell(
                        onTap: () async {
                          DateTime now = DateTime.now();
                          DateTime firstDate =
                              DateTime(now.year, now.month, now.day);
                          DateTime endDate = firstDate.add(const Duration(
                              hours: 23, minutes: 59, seconds: 59));
                          salesManPro.updatePhoneOrderDate(now);
                          salesManPro.resetSaleState();
                          await salesManPro.fetchPhoneOrdersForSalesMan(
                              widget.userRegionId,
                              widget.userDesignation,
                              widget.userRoute,
                              "PENDING",
                              firstDate,
                              endDate);
                          salesHomePro.selectCategoryPhoneOrder('Pending');
                          print(
                              "${widget.userRegionId}  dckmdckmdc ${widget.userRouteId}");
                          callNext(
                              PhoneOrderScreen(
                                addedByName: widget.userName,
                                addedById: widget.userId,
                                addedByPhone: widget.userPhone,
                                userRouteNumber: widget.userRoute,
                                fromWhere: 'DRIVER',
                                userDesignation: widget.userDesignation,
                              ),
                              context);
                          await salesManPro.markOrdersAsViewed(widget.userId);
                        },
                        child: Container(
                          width: width / 1,
                          height: height / 20,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: blue8ED0,
                              borderRadius: BorderRadius.circular(12)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.phone_outlined,
                                size: 18,
                                color: whiteFFFF,
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              const Text_Widget(
                                color: whiteFFFF,
                                text: "Phone Orders",
                                fontSize: 13,
                                fontweight: FontWeight.w700,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              StreamBuilder<int>(
                                  stream: salesManPro
                                      .getNotViewedPendingOrdersStreamSalesMan(
                                          widget.userRoute,
                                          widget.userRegionId,
                                          widget.userId),
                                  initialData: 0,
                                  builder: (context, snapshot) {
                                    int notViewedCount = snapshot.data ?? 0;
                                    return notViewedCount > 0
                                        ? CircleAvatar(
                                            backgroundColor:
                                                const Color.fromARGB(
                                                    255, 250, 78, 78),
                                            radius: 9,
                                            child: Text(
                                              notViewedCount.toString(),
                                              style: const TextStyle(
                                                  color: whiteFFFF,
                                                  fontSize: 10),
                                            ),
                                          )
                                        : const SizedBox.shrink();
                                  }),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                  sizedBoxHT10,
                  Consumer<DriverProvider>(
                      builder: (context12, driverPro, child) {
                    final status = driverPro.driverCurrentStatus;
                    print("status:1111111111111 $status");
                    if (status == null) {
                      return const Center(
                        child: SizedBox(
                            width: 30,
                            height: 30,
                            child: CircularProgressIndicator(
                              color: blue2C3F,
                            )),
                      ); // or a placeholder widget
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                                                driverProvider.istockLoading
                                                    ? Text(
                                                        "Loading...",
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 12),
                                                      )
                                                    : FittedBox(
                                                        child: Text_Widget(
                                                          text:
                                                              '${driverPro.driverCurrentStatus!.filledFiveGallonStock}',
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
                                                driverProvider.istockLoading
                                                    ? Text(
                                                        "Loading...",
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 12),
                                                      )
                                                    : FittedBox(
                                                        child: Text_Widget(
                                                          text:
                                                              '${driverPro.driverCurrentStatus!.emptyFiveGallonStock}',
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
                                                driverProvider.istockLoading
                                                    ? Text(
                                                        "Loading...",
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 13),
                                                      )
                                                    : FittedBox(
                                                        child: Text_Widget(
                                                          text:
                                                              '${driverProvider.finalDamagedCount}',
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
                          height: 20,
                        ),

                        Text_Widget(
                          text: 'Pet Bottles',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount:
                              driverPro.driverCurrentStatus!.petBottles.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            final petBottle = driverPro
                                .driverCurrentStatus!.petBottles[index];
                            final base64Str =
                                petBottle.productImageBase64.split(',').last;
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
                                          color: grey0D0D,
                                          blurRadius: 1,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                      color: whiteFFFF,
                                    ),
                                    child: Image.asset(
                                      'assets/petBottles/petBottle.png',
                                      scale: 3,
                                      // scale: scales[index]
                                    ),
                                  ),
                                  Text_Widget(
                                    text: petBottle.name,
                                    fontSize: font14,
                                  ),
                                  const Spacer(),
                                  driverProvider.istockLoading
                                      ? Text(
                                          "Loading...",
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 13),
                                        )
                                      : Text_Widget(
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
                          itemCount:
                              driverPro.driverCurrentStatus!.accessories.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            final accessory = driverPro
                                .driverCurrentStatus!.accessories[index];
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
                                    padding: EdgeInsets.all(() {
                                      String name =
                                          accessory.name.toLowerCase();
                                      if (name.contains("manual") &&
                                          name.contains("pump")) return 4.0;
                                      if (name.contains("hot") &&
                                          name.contains("cool") &&
                                          name.contains("dispenser"))
                                        return 4.0;
                                      if (name.contains("mini") &&
                                          name.contains("water") &&
                                          name.contains("dispenser"))
                                        return 4.0;
                                      if (name.contains("4") &&
                                          name.contains("gallon") &&
                                          name.contains("bottle")) return 4.0;
                                      return 6.0;
                                    }()),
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
                                    child: Image.asset(
                                      getProductAssetImage(accessory.name,
                                          accessory.categoryName),
                                      fit: BoxFit.contain,
                                      errorBuilder:
                                          (context, error, stackTrace) => Icon(
                                              Icons.inventory_2,
                                              size: 24,
                                              color: Colors.grey),
                                    ),
                                  ),
                                  Text_Widget(
                                    text: accessory.name,
                                    fontSize: font14,
                                  ),
                                  const Spacer(),
                                  driverProvider.istockLoading
                                      ? Text(
                                          "Loading...",
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 13),
                                        )
                                      : Text_Widget(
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
                          height: 10,
                        ),
                        Text_Widget(
                          text: 'Others',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount:
                              driverPro.driverCurrentStatus!.others.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            final otherItem =
                                driverPro.driverCurrentStatus!.others[index];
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
                                          color: grey0D0D,
                                          blurRadius: 1,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                      color: whiteFFFF,
                                    ),
                                    child: Image.asset(
                                      getProductAssetImage(otherItem.name,
                                          otherItem.categoryName),
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) => Icon(
                                              Icons.inventory_2,
                                              size: 24,
                                              color: Colors.grey),
                                    ),
                                  ),
                                  Text_Widget(
                                    text: otherItem.name,
                                    fontSize: font14,
                                  ),
                                  const Spacer(),
                                  driverProvider.istockLoading
                                      ? Text(
                                          "Loading...",
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 13),
                                        )
                                      : Text_Widget(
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
                          height: 10,
                        ),
                        // Service Cooler Section
                        Text_Widget(
                          text: 'Service Cooler',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: driverPro
                              .driverCurrentStatus!.serviceCoolers.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            final serviceItem = driverPro
                                .driverCurrentStatus!.serviceCoolers[index];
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
                                    padding: const EdgeInsets.all(4),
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
                                    child: Image.asset(
                                      getProductAssetImage(
                                          serviceItem.name, 'service'),
                                      fit: BoxFit.contain,
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              const Icon(Icons.inventory_2,
                                                  size: 24, color: Colors.grey),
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
                        const SizedBox(
                          height: 20,
                        ),
                        Text_Widget(
                          text: 'Coupons',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        const SizedBox(height: 13),

                        driverPro.staffCoupons.isEmpty
                            ? Container(
                                padding: const EdgeInsets.all(16),
                                margin: const EdgeInsets.symmetric(
                                    horizontal: 3, vertical: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: whiteFFFF,
                                ),
                                child: Center(
                                  child: Text(
                                    'No Coupons Available',
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 14),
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
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 3, vertical: 4),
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
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      color: grey0D0D,
                                                      blurRadius: 1,
                                                      spreadRadius: 1,
                                                    ),
                                                  ],
                                                  color: whiteFFFF,
                                                ),
                                                child: Image.network(
                                                  coupon.image,
                                                  errorBuilder:
                                                      (context, error, stackTrace) {
                                                    return Container(
                                                      color: Colors.grey[200],
                                                      child: const Icon(
                                                        Icons.broken_image_outlined,
                                                        color: Colors.grey,
                                                        size: 32,
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),

                                              // Coupon Details
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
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
                                                            color: Colors
                                                                .grey.shade600,
                                                          ),
                                                        ),
                                                        const SizedBox(width: 10),
                                                        Text(
                                                          'Leafs: ${coupon.leafCount}',
                                                          style: TextStyle(
                                                            fontSize: 11,
                                                            color: Colors
                                                                .grey.shade600,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              // Stock Count with interactive arrow down
                                              InkWell(
                                                onTap: () => driverPro.toggleCouponExpanded(widget.userId, coupon.couponId),
                                                borderRadius: BorderRadius.circular(8),
                                                child: Container(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 10, vertical: 6),
                                                  decoration: BoxDecoration(
                                                    color: isExpanded
                                                        ? greenFFBA.withValues(alpha: 0.35)
                                                        : greenFFBA.withValues(alpha: 0.2),
                                                    borderRadius:
                                                        BorderRadius.circular(8),
                                                    border: Border.all(
                                                      color: isExpanded ? Colors.green.shade700 : Colors.green.withValues(alpha: 0.3),
                                                      width: 1,
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize: MainAxisSize.min,
                                                    children: [
                                                      driverProvider.istockLoading
                                                          ? const Text(
                                                              "Loading...",
                                                              style: TextStyle(
                                                                  color: Colors.green,
                                                                  fontSize: 13),
                                                            )
                                                          : Text_Widget(
                                                              text: '${driverProvider.couponNumbersCache.containsKey(coupon.couponId) ? driverProvider.couponNumbersCache[coupon.couponId]!.length : (coupon.stock < 0 ? 0 : coupon.stock)}',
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

                        Consumer2<SaleReportScreenProvider, SalesManProvider>(
                            builder: (context13, salesReportPro, salesmanPro,
                                child) {
                          return InkWell(
                            onTap: () async {
                              DateTime day = DateTime.now();
                              DateTime firstDate =
                                  DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(
                                  hours: 23, seconds: 59, minutes: 59));
                              String formattedDate =
                                  DateFormat('dd-MM-yyyy').format(day);
                              salesmanPro.updateHomeDate(formattedDate, day);
                              SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              List<String>? routeId =
                                  prefs.getStringList('routeId') ?? [];
                              print(routeId);
                              print("routeId11");
                              salesReportPro.fetchProductCounts(
                                  userId: widget.userId,
                                  startDate: firstDate,
                                  endDate: endDate,
                                  routeId: routeId.first);
                              callNext(
                                  ProductWiseSaleScreen(
                                    userId: widget.userId,
                                    routeId: routeId.first,
                                  ),
                                  context);
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.only(
                                  left: 15, top: 5, bottom: 5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: blue8ED0,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: width / 20,
                                    height: height / 40,
                                    decoration: const BoxDecoration(
                                        image: DecorationImage(
                                      image: AssetImage(
                                          'assets/icons/inventory_Icon.png'),
                                      fit: BoxFit.cover,
                                    )),
                                  ),
                                  sizedBoxWT10,
                                  Text_Widget(
                                    text: 'Product wise sales ',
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
                        }),
                        sizedBoxHT10,
                        Consumer3<SaleReportScreenProvider, SalesManProvider,
                                DriverProvider>(
                            builder: (context13, salesReportPro, salesmanPro,
                                driver, child) {
                          return InkWell(
                            onTap: () async {
                              driver.driverSelectedReportDate = DateTime.now();
                              driver.driverSelectedReportCoupon = 'All';
                              driver.driverFilteredReportData.clear();
                              driver.driverReportCouponList.clear();
                              callNext(
                                  DriverCouponReportPage(
                                      driverId: widget.userId),
                                  context);
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              padding: const EdgeInsets.only(
                                  left: 15, top: 5, bottom: 5),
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
                        }),
                      ],
                    );
                  }),
                  sizedBoxHT25,
                  // const SpecialOrderSection(),
                  // const SizedBox(
                  //   height: 13,
                  // ),
                  // // SpecialOrderDialog
                  // InkWell(
                  //     onTap: () {
                  //       driver.loadingFiveGallonBottleController.clear();
                  //       driver.loadedEmptyFiveGallonBottleController.clear();
                  //       callNext(const specialOrderRequest(), context);
                  //     },
                  //     child: const ButtonContainer(
                  //         ButtonName: 'Special Order Request')
                  // ),
                  // sizedBoxHT15,

                  InkWell(
                      onTap: () {
                        driver.loadingFiveGallonBottleController.clear();
                        driver.loadedEmptyFiveGallonBottleController.clear();
                        callNext(const markExess(), context);
                      },
                      child: const ButtonContainer(
                          ButtonName: 'Mark Shortage and Excess')),
                  const SizedBox(
                    height: 13,
                  ),
                  InkWell(
                    onTap: () async {
                      callNext(MarkDamagePage(), context);
                    },
                    child: ButtonContainer(
                      ButtonName: "Mark Damage",
                    ),
                  ),
                ],
              ),
            ),
          );
        }));
  }

  // void SpecialOrderDialog(BuildContext context) {
  void markStorageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: CustomAlertDialog2(
            onSubmit: () {},
          ),
        );
      },
    );
  }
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
      height: 71,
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
            width: 100,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            height: 43,
            decoration: BoxDecoration(
                color: greyF4F5, borderRadius: BorderRadius.circular(6)),
            child: Row(
              children: [
                Image.asset(
                  "assets/icons/package-sent.png",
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
                const Spacer(),
                const Text(' ')
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonContainer extends StatelessWidget {
  const ButtonContainer({super.key, required this.ButtonName});
  final String ButtonName;

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 51,
        decoration: BoxDecoration(
            color: blueF3FF,
            border: Border.all(color: blue3F9D),
            borderRadius: BorderRadius.circular(25)),
        child: Center(
            child: Text_Widget(
          color: blue3F9D,
          text: ButtonName,
          fontSize: 13,
          fontweight: FontWeight.w500,
        )));
  }
}

class SpecialOrderSection extends StatelessWidget {
  const SpecialOrderSection({super.key});

  final List<Map<String, dynamic>> items = const [
    {'label': 'Five Gallon Bottle', 'count': '2'},
    {'label': 'Mini Water Dispenser', 'count': '3'},
    {'label': '500 ML Bottle', 'count': '5'},
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<DriverProvider>(builder: (context1, value, child) {
      return Column(
        children: [
          Row(
            children: [
              Image.asset("assets/icons/package-sent.png", scale: 4),
              sizedBoxWT8,
              const Text_Widget(
                text: "Special Orders",
                fontSize: 13,
                color: black0000,
                fontweight: FontWeight.w600,
              ),
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              color: blueF3FF,
              borderRadius: BorderRadius.circular(11),
            ),
            child: value.isLoadingSpecialOrders
                ? const Center(child: CircularProgressIndicator())
                : (() {
                    print("UI Rebuilding. Items: ${value.specialOrderItems}");
                    return value.specialOrderItems.isEmpty
                        ? Center(
                            child: Text_Widget(
                              text: "No special orders",
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          )
                        : Wrap(
                            spacing: 5,
                            runSpacing: 5,
                            children: value.specialOrderItems.map((item) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: whiteFFFF,
                                ),
                                child: Text_Widget(
                                  text: "${item['label']} : ${item['count']}",
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                              );
                            }).toList(),
                          );
                  })(),
          ),
        ],
      );
    });
  }
}

class NotificationScreen_Driver extends StatelessWidget {
  NotificationScreen_Driver({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isWeb = width > 600;
    return Consumer<DriverProvider>(builder: (context1, value, child) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: Appbar_Widget(
          title: "Notification",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  sizedBoxHT5,
                  Consumer<SalesManProvider>(builder: (context, salesPro, _) {
                    return InkWell(
                      onTap: () async {
                        final prefs = await SharedPreferences.getInstance();
                        String userId = prefs.getString('userId') ?? "";
                        callNext(const LocationShiftCustomers(), context);
                        salesPro.fetchAssignedShiftedLocationTasks(userId);
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        padding: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 9),
                        width: context.width,
                        decoration: BoxDecoration(
                          color: clFFFFFF,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            Image.asset('assets/icons/shiftLocation.png',
                                scale: isWeb ? 2 : 3),
                            sizedBoxWT8,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    "Location Shifted Customers",
                                    style: GoogleFonts.inter(
                                      fontSize: isWeb ? 16 : 14,
                                      color: black5454,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: Colors.black,
                              size: isWeb ? 30 : 25,
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  sizedBoxHT10,
                  sizedBoxHT5,
                  value.notificationList.isEmpty
                      ? const Center(child: Text("No Notification"))
                      : ListView.builder(
                          itemCount: value.notificationList.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final item = value.notificationList[index];
                            return Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 20),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(23),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.10),
                                    blurRadius: 8,
                                    spreadRadius: 1,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title ?? ' noTitle',
                                    style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: wt500,
                                      color: Colors.black,
                                    ),
                                  ),
                                  sizedBoxHT5,
                                  Padding(
                                    padding: const EdgeInsets.only(right: 23),
                                    child: Text(
                                      item.message ?? "noMessage",
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        fontWeight: wt400,
                                        color: black5454,
                                        // letterSpacing: 1.4
                                      ),
                                    ),
                                  ),
                                  sizedBoxHT5,
                                  Text(
                                    DateFormat('dd/MM/yyyy h:mm a')
                                        .format(item.time!),
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      fontWeight: wt400,
                                      color: grey8585,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        )
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
