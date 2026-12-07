import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/cancelledDSRScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/newEnqueryDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/productWiseSalesReport_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreement_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/DsrClearanceRequestsForSM_screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/discountPrice_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../Constants/myColors.dart';
import '../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import 'assignedToMe_Screen.dart';
import 'focRequestsScreen.dart';
import 'missing_excess_Adjustment_Screen.dart';

class SalesManagerHomeScreen extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String regionId;
  SalesManagerHomeScreen(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.addedRegion,
      required this.regionId});
  List<String> productType = [
    'Customers',
    'Bottles',
    'PhoneOrders',
    // 'PetBottles'
  ];

  final ScrollController pageScrollController = ScrollController();
  final ScrollController calendarScrollController = ScrollController();
  List<String> listItems = [
    "assets/images/user-group.png",
    "assets/images/waterbottle.png",
    "assets/images/orderbox.png",
    // "assets/images/petBottle.png"
  ];
  Future<void> _refreshData(BuildContext context) async {
    try {
      SalesManagerHomeScreenProvider smHomePro =
          Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
      SalesManagerMainProvider smMainPro =
          Provider.of<SalesManagerMainProvider>(context, listen: false);
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      await smHomePro.fetchAllTabsCount(
          addedById, regionId, firstDate, endDate);
      // await smHomePro.fetchTodayDeliveriesCount(regionId, firstDate, endDate);
      smMainPro.fetchProductSalesReportForSm(
          regionId: regionId,
          regionName: addedRegion,
          startDate: firstDate,
          endDate: endDate);
      smMainPro.finalTotalProductSales(
          regionId, addedRegion, firstDate, endDate);
    } catch (e) {
      print("Refresh error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Refresh failed: ${e.toString()}"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: RefreshIndicator(
          onRefresh: () => _refreshData(context),
          color: Colors.blue,
          backgroundColor: Colors.white,
          strokeWidth: 3.0,
          child: SingleChildScrollView(
            controller: pageScrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                sizedBoxHT10,
                Consumer2<SalesManagerMainProvider,
                        SalesManagerHomeScreenProvider>(
                    builder: (context55, managerPro, homePro, _) {
                  return Container(
                    width: double.infinity,
                    height: 250,
                    decoration: BoxDecoration(
                      image: const DecorationImage(
                          image: AssetImage("assets/graph.png"),
                          fit: BoxFit.cover,
                          opacity: 0.93),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white.withOpacity(0.9),
                          foregroundColor: Colors.blue.shade800,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                        ),
                        onPressed: () async {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => Center(
                              child:
                                  Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5),
                            ),
                          );

                          SalesManagerHomeScreenProvider smHomePro =
                              Provider.of<SalesManagerHomeScreenProvider>(
                                  context,
                                  listen: false);
                          SalesManagerMainProvider smMainPro =
                              Provider.of<SalesManagerMainProvider>(context,
                                  listen: false);

                          DateTime day = DateTime.now();
                          DateTime firstDate =
                              DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(
                              hours: 23, seconds: 59, minutes: 59));

                          await smHomePro.fetchTodayDeliveriesCountBigQuery(
                              regionId, firstDate, endDate);

                          if (context.mounted) Navigator.of(context).pop();

                          callNext(
                            SalesOverview(
                              addedRegion: regionId,
                              addedById: addedById,
                              addedByPhone: addedByPhone,
                              addedByName: addedByName,
                            ),
                            context,
                          );
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              "assets/salesicon.png",
                              height: 24,
                              width: 24,
                              color: blue3F9D,
                              colorBlendMode: BlendMode.srcIn,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              "Sales overview",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: blue3F9D,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 18,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(
                  height: 16,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Consumer2<MainProvider, SalesManagerMainProvider>(
                          builder:
                              (context, value, salesManagerProvider, child) {
                        return Consumer<SalesManagerHomeScreenProvider>(
                            builder: (context2, sPro, child) {
                          return InkWell(
                            onTap: () async {
                              value.setRouteForAssignedToMeCategory("Pending");
                              sPro.setTodayFilter();
                              sPro.fetchCustomerTask(addedById);

                              callNext(
                                  AssignedToMeScreen(
                                    addedById: addedById,
                                    addedByName: addedByName,
                                    addedByPhone: addedByPhone,
                                    addedRegion: addedRegion,
                                    regionId: regionId,
                                  ),
                                  context);

                              // salesManagerProvider.fetchShiftLocationRequests();
                            },
                            child: Container(
                              width: width / 2.25,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 12),
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(10)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/images/notePad.png",
                                    scale: 3.6,
                                  ),
                                  const SizedBox(
                                    width: 7,
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(sPro.taskCount.toString(),
                                          style: GoogleFonts.inter(
                                            color: black1111,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                          )),
                                      Text("Tasks",
                                          style: GoogleFonts.inter(
                                            color: grey5454,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 10,
                                          )),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        });
                      }),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: Consumer2<SalesManagerMainProvider,
                              SalesManagerHomeScreenProvider>(
                          builder: (context32, salesManagerPro, smPro, child) {
                        return InkWell(
                          onTap: () {
                            print("rfff$regionId");
                            salesManagerPro.selectedRoute = 'All';
                            salesManagerPro.salesReportFromDate = '';
                            salesManagerPro.salesReportToDate = '';
                            DateTime day = DateTime.now();
                            DateTime firstDate =
                                DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(
                                hours: 23, seconds: 59, minutes: 59));
                            salesManagerPro.fetchCancelledDsr(
                                firstDate, endDate, regionId);
                            salesManagerPro
                                .getSalesManagerRoutesAndExecutives(regionId);
                            salesManagerPro.selectRouteNumber("All",
                                displayName: 'All', type: 'route');

                            callNext(
                                Cancelleddsrscreen(
                                  regionId: regionId,
                                ),
                                context);
                          },
                          child: Container(
                            width: width / 2.25,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 13),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/icons/canceldsricon.png",
                                  scale: 3.6,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(smPro.cancelledDRSCount.toString(),
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("Withdrawn Deliveries",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 14,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Consumer2<MainProvider, SalesManagerHomeScreenProvider>(
                        builder: (context25, mainpro, smPro, child) {
                      return Expanded(
                        child: InkWell(
                          onTap: () async {
                            final dateProvider = Provider.of<
                                    ServiceAgreementProviderForSalesMan>(
                                context,
                                listen: false);
                            final smPro = Provider.of<SalesManagerMainProvider>(
                                context,
                                listen: false);
                            DateTime now = DateTime.now();
                            DateTime firstDate =
                                DateTime(now.year, now.month, now.day);
                            DateTime endDate = DateTime(
                                now.year, now.month, now.day, 23, 59, 59, 999);
                            dateProvider.initializeServiceAgreementDate(now);
                            smPro.getSalesManagerRoutesAndExecutives(regionId);
                            smPro.selectedRoute = "All";
                            // Optionally, fetch data before navigation
                            mainpro.fetchServiceAgreementsForSalesManager(
                              regionId,
                              "NEW",
                              firstDate,
                              endDate,
                            );

                            // Navigate to ServiceAgreementScreen
                            callNext(
                              ServiceAgreementScreen(
                                userId: addedById,
                                userPhone: addedByPhone,
                                userName: addedByName,
                                userRegion: addedRegion,
                                userRegionId: regionId,
                              ),
                              context,
                            );
                          },
                          child: Container(
                            width: width / 2.25,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 13),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/agreement.png",
                                  scale: 3.6,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(smPro.serviceAgreementCount.toString(),
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("Service Agreements",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(
                      width: 13,
                    ),
                    Expanded(
                      child: Consumer2<SalesManagerMainProvider,
                              SalesManagerHomeScreenProvider>(
                          builder: (context32, salesManagerPro, smPro, child) {
                        return InkWell(
                          onTap: () {
                            MainProvider mainPro = Provider.of<MainProvider>(
                                context,
                                listen: false);
                            DateTime day = DateTime.now();
                            DateTime firstDate =
                                DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(
                                hours: 23, seconds: 59, minutes: 59));
                            mainPro.resetShortageToDefault();
                            mainPro.setRouteCategoryForMissingOrExcessAdjust(
                                "Missing");
                            salesManagerPro.selectRouteNumber("All",
                                type: 'route', displayName: "All");
                            salesManagerPro.fetchMissingProducts(firstDate,
                                endDate, regionId, "All", 'route', "Pending");
                            salesManagerPro.fetchMissingCounts(
                              firstDate,
                              endDate,
                              regionId,
                              'All',
                              'route',
                            );
                            salesManagerPro
                                .getSalesManagerRoutesAndExecutives(regionId);
                            callNext(
                                MissingExcessAdjustmentScreen(
                                  regionId: regionId,
                                ),
                                context);
                          },
                          child: Container(
                            width: width / 2.25,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 13),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/playlist_add_check.png",
                                  scale: 3.6,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(smPro.missingExcessCount.toString(),
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("Missing / Excess",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 14,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Consumer3<SalesManagerMainProvider,
                              SaleReportScreenProvider, SalesManProvider>(
                          builder: (context33, smMainPro, salesReportPro,
                              salesmanPro, child) {
                        return InkWell(
                          onTap: () {
                            smMainPro.clearProductWiseSalesReportFilters();
                            DateTime day = DateTime.now();
                            DateTime firstDate =
                                DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(
                                hours: 23, seconds: 59, minutes: 59));
                            smMainPro.setSalesReportFromDate(day);
                            smMainPro
                                .getSalesManagerRoutesAndExecutives(regionId);
                            smMainPro.setSalesReportToDate(day);
                            smMainPro.fetchProductSalesReportForSm(
                                regionId: regionId,
                                startDate: firstDate,
                                endDate: endDate,
                                regionName: addedRegion);
                            callNext(
                                ProductWiseSalesReportScreenForSalesManager(
                                  regionId: regionId,
                                  regionName: addedRegion,
                                ),
                                context);

                            // DateTime day = DateTime.now();
                            // DateTime firstDate = DateTime(day.year, day.month, day.day);
                            // DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                            // String formattedDate = DateFormat('dd-MM-yyyy').format(day);
                            // salesmanPro.updateHomeDate(formattedDate,day);
                            // salesmanPro.fetchCoupons(regionId);
                            // salesReportPro.fetchProductCountsForSalesManager(regionId: regionId,startDate:firstDate ,endDate: endDate);
                            // callNext(ProductWiseSalesReportScreenForSalesManager(regionId: regionId,), context);
                          },
                          child: Container(
                            width: width / 2.3,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 11),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/sales_Report.png",
                                  scale: 3.8,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Consumer<SalesManagerMainProvider>(
                                        builder: (context32, smMainPro, child) {
                                      return Text(
                                          "${amountFormat(smMainPro.totalProductSales)} AED",
                                          style: GoogleFonts.inter(
                                            color: black1111,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 15,
                                          ));
                                    }),
                                    Text("Product Wise Sales Report",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width / 45.66,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(
                      width: 13,
                    ),
                    Expanded(
                      child: Consumer2<SalesManagerMainProvider,
                              SalesManagerHomeScreenProvider>(
                          builder: (context32, salesManagerPro, smPro, child) {
                        return InkWell(
                          onTap: () {
                            MainProvider mainPro = Provider.of<MainProvider>(
                                context,
                                listen: false);
                            salesManagerPro.selectedRoute = 'All';
                            salesManagerPro.resetFocDate();
                            mainPro.setFocScreenCategory('Pending');
                            DateTime day = DateTime.now();
                            DateTime firstDate =
                                DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(
                                hours: 23, seconds: 59, minutes: 59));
                            // salesManagerPro.fetchSalesManagerRoutes(regionId);
                            // salesManagerPro.getRouteNumbersForChange(regionId);
                            salesManagerPro.fetchFOCStatusWiseData(addedRegion,
                                'PENDING', firstDate, endDate, context);
                            salesManagerPro.resetFocDate();
                            salesManagerPro
                                .getSalesManagerRoutesAndExecutives(regionId);
                            salesManagerPro.selectRouteNumber("All",
                                displayName: 'All', type: 'route');
                            salesManagerPro
                                .fetchFOCRequestOverView(addedRegion);
                            // callNext(FocRequestsScreen(addedById: addedById,addedByName: addedByName,addedByPhone: addedByPhone, addedRegion: addedRegion,addedRegionId: regionId,), context);
                            // await salesManagerPro.getRouteNumbersForChange(addedRegion);
                            callNext(
                                FocRequestsScreen(
                                  addedById: addedById,
                                  addedByName: addedByName,
                                  addedByPhone: addedByPhone,
                                  addedRegion: addedRegion,
                                  addedRegionId: regionId,
                                ),
                                context);
                          },
                          child: Container(
                            width: width / 2.3,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 11),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/emptyBottle.png",
                                  scale: 3.0,
                                  color: blue3F9D,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        // salesManagerPro.countFOC,
                                        smPro.focRequestCount.toString(),
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("FOC Requests",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 14,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Consumer2<SalesManagerMainProvider,
                              SalesManagerHomeScreenProvider>(
                          builder: (context58, salesManagerPro, smpro, child) {
                        return InkWell(
                          onTap: () {
                            salesManagerPro.clearFilter();
                            DateTime day = salesManagerPro.homeSelectedDate;
                            DateTime firstDate =
                                DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(
                                hours: 23, seconds: 59, minutes: 59));
                            salesManagerPro
                                .getSalesManagerRoutesAndExecutives(regionId);
                            salesManagerPro.fetchEnquiries(
                                regionId, firstDate, endDate);

                            callNext(
                                Newenquerydetailscreen(
                                    addedRegion: addedRegion,
                                    regionId: regionId),
                                context);
                          },
                          child: Container(
                            width: width / 2.3,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 11),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/person.png",
                                  scale: 2.8,
                                  color: blue3F9D,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        // salesManagerPro.countString,
                                        smpro.newEnquiryCount.toString(),
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("New Enquiries",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(
                      width: 13,
                    ),
                    Expanded(
                      child: Consumer2<SalesManagerMainProvider,
                              SalesManagerHomeScreenProvider>(
                          builder: (context54, salesManagerPro, salesHomePro,
                              child) {
                        return InkWell(
                          onTap: () {
                            salesHomePro.updateDsrClearanceHome("Pending");
                            DateTime day = DateTime.now();
                            DateTime firstDate =
                                DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(
                                hours: 23, seconds: 59, minutes: 59));
                            salesHomePro.dsrClearReqControllers();
                            salesHomePro.fetchDsrClearanceRequests(
                                firstDate, endDate, "PENDING", regionId, "All");
                            // salesHomePro.fetchDsrClearanceRequests(firstDate,endDate,"REQUESTED",regionId,"All");
                            callNext(
                                DsrClearanceScreenForSM(
                                  regionId: regionId,
                                  addedbyid: addedById,
                                  addedbyname: addedByName,
                                ),
                                context);
                          },
                          child: Container(
                            width: width / 2.3,
                            padding: const EdgeInsets.only(
                                left: 9, top: 11, bottom: 11, right: 5),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.do_not_disturb,
                                  color: blue3F9D,
                                  size: 22,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        salesHomePro.dSRClearenceRequestCount
                                            .toString(),
                                        // salesManagerPro.countString,
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("DSR Clearance Requests",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 14,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Consumer<SalesManagerHomeScreenProvider>(
                          builder: (context, smHPro, __) {
                        return InkWell(
                          onTap: () {
                            DateTime day = DateTime.now();
                            DateTime firstDate =
                                DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(
                                hours: 23, seconds: 59, minutes: 59));
                            smHPro.fetchDiscountPrice(
                                'PENDING', firstDate, endDate);
                            smHPro.updateDiscountPrice('Pending');
                            smHPro.setSelectedDiscountPriceType("WATER_PRICE");
                            smHPro.fetchDiscountPriceOverView();
                            callNext(
                                DiscountPriceScreen(
                                  regionId: regionId,
                                ),
                                context);
                          },
                          child: Container(
                            width: width / 2.3,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 11),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/icons/discount-tag.png",
                                  scale: 3.8,
                                  color: blue3F9D,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(smHPro.discountPriceCount.toString(),
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("Discount Price",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(
                      width: 13,
                    ),
                    Expanded(child: sizedBoxHT3)
                  ],
                ),
                const SizedBox(
                  height: 14,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgressSection({
    required int flex,
    required Color color,
    required BorderRadius borderRadius,
    required double percentage,
  }) {
    return Expanded(
      flex: flex,
      child: Container(
        height: 22,
        decoration: BoxDecoration(
          color: color,
          borderRadius: borderRadius,
        ),
        child: percentage != 0
            ? Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 3),
                  child: Text(
                    "${percentage.toStringAsFixed(0)}",
                    style: GoogleFonts.inter(
                      color: whiteFFFF,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              )
            : SizedBox(),
      ),
    );
  }
}

class StatsColumn extends StatelessWidget {
  const StatsColumn({
    super.key,
    required this.label,
    required this.first,
    required this.second,
  });

  final String label;
  final int Function(SalesManagerHomeScreenProvider) first;
  final int Function(SalesManagerHomeScreenProvider) second;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            color: greyDEDEDE,
            fontWeight: FontWeight.w500,
            fontSize: 11,
          ),
        ),
        Consumer<SalesManagerHomeScreenProvider>(
          builder: (_, p, __) => Text(
            first(p).toString(),
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: whiteFFFF,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
        ),
        Consumer<SalesManagerHomeScreenProvider>(
          builder: (_, p, __) => Text(
            second(p).toString(),
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: whiteFFFF,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
