import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/approvedFOCRequestsScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/pendingFOCRequestsScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/pendingMarketingFOCRequestsScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Widgets/CustomTabBar_ForRoute.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';

class FocRequestsScreen extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String addedRegionId;

  const FocRequestsScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.addedRegionId,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    var isWeb = width > 600;
    return Scaffold(
      appBar: Appbar_Widget(
        title: "FOC Requests",
        fontSize: 16,
        fontWeight: wt600,
        actions: [
          Consumer<SalesManagerMainProvider>(builder: (context57, pro, child) {
            return GestureDetector(
                onTap: () {
                  // provider.setHideTotalCount(true);
                  pro.toggleFocRequestOverViewVisible();
                },
                child: const Icon(Icons.summarize_outlined));
          }),
          const SizedBox(
            width: 8,
          )
        ],
      ),
      backgroundColor: whiteF4F4,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Consumer<MainProvider>(builder: (context55, value, child) {
            String selectedCategory = value.selectedFocScreenCategory;
            return Column(
              children: [
                //foc overview
                Consumer<SalesManagerMainProvider>(
                    builder: (context, pro, child) {
                  if (!pro.focRequestOverViewVisible) return const SizedBox();
                  final pending = pro.focRequestOverViewList
                      .where((e) => e.status == 'PENDING')
                      .length;
                  final approved = pro.focRequestOverViewList
                      .where((e) => e.status == 'APPROVED')
                      .length;
                  final rejected = pro.focRequestOverViewList
                      .where((e) => e.status == 'REJECTED')
                      .length;
                  return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      height: 65,
                      width: width,
                      decoration: BoxDecoration(
                        border: Border.all(color: whiteE6E6),
                        borderRadius: BorderRadius.circular(10.91),
                        color: blue3F9D,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Center(
                                    child: Text("Pending",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600)),
                                  ),
                                ),
                                VerticalDivider(
                                    color: Colors.white,
                                    thickness: 1,
                                    endIndent: 5,
                                    indent: 5),
                                Expanded(
                                  child: Center(
                                    child: Text("Approved",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600)),
                                  ),
                                ),
                                VerticalDivider(
                                    color: Colors.white,
                                    thickness: 1,
                                    endIndent: 5,
                                    indent: 5),
                                Expanded(
                                  child: Center(
                                    child: Text("Rejected",
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Center(
                                    child: Text("$pending",
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w300)),
                                  ),
                                ),
                                const VerticalDivider(
                                  color: Colors.white,
                                  thickness: 1,
                                  endIndent: 5,
                                  indent: 5,
                                ),
                                Expanded(
                                  child: Center(
                                    child: Text("$approved",
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w300)),
                                  ),
                                ),
                                const VerticalDivider(
                                    color: Colors.white,
                                    thickness: 1,
                                    endIndent: 5,
                                    indent: 5),
                                Expanded(
                                  child: Center(
                                    child: Text("$rejected",
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w300)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ));
                }),
                Consumer<SalesManagerMainProvider>(
                  builder: (context, salesManagerPro, child) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                salesManagerPro.setSelectedFocType('FOC');
                                salesManagerPro.selectRouteNumber("All",
                                    displayName: 'All', type: 'route');
                                _fetchDataForCategory(
                                    context, selectedCategory, salesManagerPro);
                                salesManagerPro
                                    .fetchFOCRequestOverView(addedRegion);
                              },
                              child: Container(
                                // height: height/20,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 4),
                                decoration: BoxDecoration(
                                  color:
                                      salesManagerPro.selectedFocType == 'FOC'
                                          ? blue3F9D
                                          : whiteFFFF,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: blue3F9D),
                                ),
                                child: Center(
                                  child: FittedBox(
                                    child: Text(
                                      'Standard FOC',
                                      style: TextStyle(
                                          color:
                                              salesManagerPro.selectedFocType ==
                                                      'FOC'
                                                  ? whiteFFFF
                                                  : blue3F9D,
                                          fontWeight: FontWeight.w600,
                                          fontSize: isWeb ? 14 : 10),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                salesManagerPro
                                    .setSelectedFocType('MARKETING_FOC');
                                salesManagerPro.selectRouteNumber("All",
                                    displayName: 'All', type: 'route');
                                _fetchDataForCategory(
                                    context, selectedCategory, salesManagerPro);
                                salesManagerPro
                                    .fetchFOCRequestOverView(addedRegion);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 4),
                                decoration: BoxDecoration(
                                  color: salesManagerPro.selectedFocType ==
                                          'MARKETING_FOC'
                                      ? blue3F9D
                                      : whiteFFFF,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: blue3F9D),
                                ),
                                child: Center(
                                  child: FittedBox(
                                    child: Text(
                                      'Marketing FOC',
                                      style: TextStyle(
                                          color:
                                              salesManagerPro.selectedFocType ==
                                                      'MARKETING_FOC'
                                                  ? whiteFFFF
                                                  : blue3F9D,
                                          fontWeight: FontWeight.w600,
                                          fontSize: isWeb ? 14 : 10),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                salesManagerPro
                                    .setSelectedFocType('PETBOTTLE_FOC');
                                salesManagerPro
                                    .fetchFOCRequestOverView(addedRegion);
                                _fetchDataForCategory(
                                    context, selectedCategory, salesManagerPro);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 4),
                                decoration: BoxDecoration(
                                  color: salesManagerPro.selectedFocType ==
                                          'PETBOTTLE_FOC'
                                      ? blue3F9D
                                      : whiteFFFF,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: blue3F9D),
                                ),
                                child: Center(
                                  child: FittedBox(
                                    child: Text(
                                      'Pet Bottle FOC',
                                      style: TextStyle(
                                          color:
                                              salesManagerPro.selectedFocType ==
                                                      'PETBOTTLE_FOC'
                                                  ? whiteFFFF
                                                  : blue3F9D,
                                          fontWeight: FontWeight.w600,
                                          fontSize: isWeb ? 14 : 10),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                sizedBoxHT10,
                Consumer<SalesManagerMainProvider>(
                  builder: (context25, salesManagerPro, child) {
                    return CustomToggleSwitchForRoute(
                      // categories: const ['Pending', 'Requested','Approved'],
                      categories: const ['Pending', 'Approved', 'Rejected'],
                      selectedCategory: selectedCategory,
                      onCategorySelected: (category) {
                        final salesManagerPro =
                            Provider.of<SalesManagerMainProvider>(context,
                                listen: false);
                        salesManagerPro.selectRouteNumber("All",
                            displayName: 'All', type: 'route');
                        value.setFocScreenCategory(category);
                        _fetchDataForCategory(
                            context, category, salesManagerPro);
                      },
                      onToggleIndexChanged: (index) {
                        // No need for this since onCategorySelected handles data fetching
                      },
                    );
                  },
                ),
                Consumer<SalesManagerMainProvider>(
                    builder: (context52, salesManagerPro, child) {
                  return Expanded(
                    child: salesManagerPro.isLoadingForFoc
                        ? Center(
                            child:
                                Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5))
                        : salesManagerPro.errorMessage.isNotEmpty
                            ? Center(
                                child: Text(
                                  salesManagerPro.errorMessage,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              )
                            : _getContentForSelectedCategory(
                                selectedCategory,
                                context,
                                addedById,
                                addedByName,
                                addedByPhone,
                              ),
                  );
                }),
              ],
            );
          }),
        ),
      ),
    );
  }

  void _fetchDataForCategory(BuildContext context, String category,
      SalesManagerMainProvider salesManagerPro) async {
    try {
      if (salesManagerPro.isLoadingForFoc) {
        print("Still loading... ignoring duplicate click");
        // return;
      }
      print(
          "🔴 _fetchDataForCategory CALLED - type: ${salesManagerPro.selectedFocType}, category: $category");
      salesManagerPro.setLoading(true);
      salesManagerPro.clearFocData(); // Clear previous data
      print("🔴 After clearFocData - originalList length: ????");
      salesManagerPro.errorMessage = ''; // Error message reset

      DateTime? fromDate = salesManagerPro.salesReportFromDateTime;
      DateTime? toDate = salesManagerPro.salesReportToDateTime;
      DateTime day = DateTime.now();
      DateTime firstDate = fromDate ?? DateTime(day.year, day.month, day.day);
      DateTime endDate = toDate ??
          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

      salesManagerPro.selectedRoute = '';
      salesManagerPro.selectedName = '';
      salesManagerPro.selectedType = '';
      // salesManagerPro.salesReportFromDate = '';
      // salesManagerPro.salesReportToDate = '';
      // salesManagerPro.salesReportFromDateTime = null;
      // salesManagerPro.salesReportToDateTime = null;

      if (salesManagerPro.selectedFocType == 'MARKETING_FOC') {
        await salesManagerPro.fetchMarketingFOCStatusWiseData(
            addedRegion, category.toUpperCase(), firstDate, endDate, context);
      } else if (salesManagerPro.selectedFocType == 'PETBOTTLE_FOC') {
        print("🔴 Calling fetchPetBottleFOCStatusWiseData");
        await salesManagerPro.fetchPetBottleFOCStatusWiseData(
            addedRegion, category.toUpperCase(), firstDate, endDate, context);
      } else {
        await salesManagerPro.fetchFOCStatusWiseData(
            addedRegion, category.toUpperCase(), firstDate, endDate, context);
      }
    } catch (e) {
      salesManagerPro.errorMessage = 'Failed to load data: $e';
    } finally {
      salesManagerPro.setLoading(false);
    }
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context,
      String addedById, String addedByName, String addedByPhone) {
    final salesManagerPro =
        Provider.of<SalesManagerMainProvider>(context, listen: false);

    switch (category) {
      case "Pending":
        if (salesManagerPro.selectedFocType == 'MARKETING_FOC') {
          return PendingMarketingFocRequestsScreen(
            addedById: addedById,
            addedByName: addedByName,
            addedByPhone: addedByPhone,
            addedRegion: addedRegion,
            regionId: addedRegionId,
            fromWhere: 'Pending',
          );
        }
        return PendingFocRequestsScreen(
          addedById: addedById,
          addedByName: addedByName,
          addedByPhone: addedByPhone,
          addedRegion: addedRegion,
          regionId: addedRegionId,
          fromWhere: 'Pending',
        );
      case "Rejected":
        if (salesManagerPro.selectedFocType == 'MARKETING_FOC') {
          return PendingMarketingFocRequestsScreen(
            addedById: addedById,
            addedByName: addedByName,
            addedByPhone: addedByPhone,
            addedRegion: addedRegion,
            regionId: addedRegionId,
            fromWhere: 'Rejected',
          );
        }
        return PendingFocRequestsScreen(
          addedById: addedById,
          addedByName: addedByName,
          addedByPhone: addedByPhone,
          addedRegion: addedRegion,
          regionId: addedRegionId,
          fromWhere: 'Rejected',
        );
      case "Approved":
        if (salesManagerPro.selectedFocType == 'MARKETING_FOC') {
          return PendingMarketingFocRequestsScreen(
            addedById: addedById,
            addedByName: addedByName,
            addedByPhone: addedByPhone,
            addedRegion: addedRegion,
            regionId: addedRegionId,
            fromWhere: 'Approved',
          );
        }
        return ApprovedFocRequestsScreen(
            addedRegion: addedRegion,
            regionId: addedRegionId,
            fromWhere: 'Approved');
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}

class CustomerCardWidgetForSalesManager extends StatelessWidget {
  const CustomerCardWidgetForSalesManager(
      {super.key,
      this.roomType,
      this.roomNumber,
      this.customereName,
      this.customerPhone,
      this.customerId,
      this.floor,
      this.building,
      this.price,
      this.bottlecount,
      this.customerlat,
      this.customerlong,
      this.routenumber,
      this.showContactButtons,
      this.customerTaxCategory});
  final String? roomType;
  final String? roomNumber;
  final String? customereName;
  final String? customerPhone;
  final String? customerId;
  final String? floor;
  final String? building;
  final String? price;
  final String? bottlecount;
  final String? customerlat;
  final String? customerlong;
  final String? routenumber;
  final bool? showContactButtons;
  final String? customerTaxCategory;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Stack(
                children: [
                  Container(
                    height: height / 13,
                    width: width / 5.5,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      color: blue8ED0,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text_Widget(
                          text: roomType ?? 'Room',
                          fontSize: font14,
                          color: whiteFFFF,
                          fontweight: wt500,
                        ),
                        Text_Widget(
                          text: roomNumber ?? '',
                          fontSize: 20,
                          fontweight: wt700,
                          color: whiteFFFF,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: -2,
                    left: 20,
                    right: 20,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(2),
                          bottomRight: Radius.circular(2)),
                      child: Container(
                        height: 4,
                        width: 15,
                        decoration: const BoxDecoration(
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Stack(
                children: [
                  Container(
                    height: height / 30,
                    width: width / 5.5,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(10),
                        bottomRight: Radius.circular(10),
                      ),
                      color: blue8ED0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/icons/water_bottle.png",
                          scale: 3.5,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: bottlecount ?? "",
                          fontSize: font16,
                          color: whiteFFFF,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    bottom: -2,
                    left: 15,
                    right: 15,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(2),
                          topRight: Radius.circular(2)),
                      child: Container(
                        height: 4,
                        width: 20,
                        decoration: const BoxDecoration(
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
          const SizedBox(
            width: 14,
          ),
          Expanded(
            child: Column(
              children: [
                Container(
                  // width: width / 1.44,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromARGB(125, 244, 244, 245),
                  ),
                  padding:
                      const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text_Widget(
                                text: customereName ?? 'Customer Name',
                                color: black0000,
                                fontweight: wt500,
                                fontSize: font13),
                          ),
                          if ((customerTaxCategory ?? '').isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    "assets/icons/tax.png",
                                    scale: 33,
                                    color: blue3F9D,
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Text_Widget(
                                    text: (customerTaxCategory ==
                                                "EXCLUDING" ||
                                            customerTaxCategory ==
                                                "EXCL VAT" ||
                                            (customerTaxCategory
                                                    ?.toUpperCase()
                                                    .contains("EXCL") ??
                                                false))
                                        ? "EXCL VAT"
                                        : (customerTaxCategory ==
                                                    "INCLUDING" ||
                                                customerTaxCategory ==
                                                    "INC VAT" ||
                                                (customerTaxCategory
                                                        ?.toUpperCase()
                                                        .contains("INC") ??
                                                    false))
                                            ? "INC VAT"
                                            : customerTaxCategory ?? "",
                                    fontSize: font10,
                                    color: blue3F9D,
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      sizedBoxHT5,
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: customerPhone ?? "",
                                  fontSize: font13,
                                  color: grey5A5A,
                                  textOverflow: TextOverflow.ellipsis,
                                  maxLine: 1,
                                ),
                                Text_Widget(
                                  text: customerId ?? "",
                                  fontSize: font13,
                                  color: grey5A5A,
                                  textOverflow: TextOverflow.ellipsis,
                                  maxLine: 1,
                                ),
                              ],
                            ),
                          ),
                          showContactButtons == true
                              ? Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        print('map Button clicked');
                                        final double latitude =
                                            double.tryParse(
                                                    customerlat.toString()) ??
                                                0.0;
                                        final double longitude =
                                            double.tryParse(customerlong
                                                    .toString()) ??
                                                0.0;

                                        launchMaps(latitude, longitude);
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: Image.asset(
                                          'assets/mapButton.png',
                                          scale: 2.7,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        whatsappLaunch(
                                            number: customerPhone,
                                            message: '');
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: Image.asset(
                                          'assets/whatsAppButton.png',
                                          scale: 2.8,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        launchUrl(Uri.parse(
                                            "tel://$customerPhone"));
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: Image.asset(
                                          'assets/callButton.png',
                                          scale: 2.6,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : const SizedBox()
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 13,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// Left part wrapped in Flexible and horizontal scroll
                    Flexible(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(42),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.corporate_fare_outlined,
                                    color: black0000,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 2),
                                  Text_Widget(
                                    text: building ?? "",
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(42),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    "assets/icons/route-03New.png",
                                    color: Colors.black,
                                    scale: 4,
                                  ),
                                  const SizedBox(width: 2),
                                  Text_Widget(
                                    text: floor ?? '',
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(42),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.route,
                                    color: black0000,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 2),
                                  Text_Widget(
                                    text: routenumber ?? "0",
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// Price on the right side
                    Text_Widget(
                      text: price != null ? '$price AED' : '',
                      fontSize: font16,
                      fontweight: wt600,
                      color: blue3F9D,
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
