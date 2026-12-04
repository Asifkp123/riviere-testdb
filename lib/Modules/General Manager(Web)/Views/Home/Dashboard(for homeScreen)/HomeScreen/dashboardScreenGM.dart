import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/views/new%20enquiry/new_enquires_for_admin.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/DashboardScreen/TodaySalesOverView.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/Product_wise_sales_Report.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/New%20Customers/newCustomerScreen.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/EnquiriesScreen_GM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/Views/productWiseSalesReport.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/widgets/datePickerHeaderSection.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/widgets/graphSection.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../../../Admin(web)/controllers/admin_web_controller.dart';
import '../../../../../Branch Manager (web)/Branch Controller/branchProvider.dart';
import '../../../../../Branch Manager (web)/Branch Controller/dashboardScreenProviderforBM.dart';
import '../../../../../Branch Manager (web)/Providers/branch_manager_provider.dart';
import '../../../../../Branch Manager (web)/views/HomeScreen/homeScreen.dart';
import '../../../../../Branch Manager (web)/views/Missing Adjustment/Missing Excess Tab.dart';
import '../../../../../Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import '../../../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../Controllers/dashboardScreenControllerForGM.dart';
import '../../../../Controllers/generalcontroller.dart';
import '../../../../Widgets/regionFilterButton.dart';
import '../../../CRM/Service_Status/Service_Status_Tabbar.dart';
import '../dashboradScreenForGM.dart';

class DashboardScreen_GM extends StatelessWidget {
  const DashboardScreen_GM({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    List<String> regionList = [
      "Dubai",
      "Abu Dhabi",
      "Al Ain",
      "Sharjah",
      "Ajman"
    ];


    return Consumer4<MainProvider, BranchManagerSalesProvider,BranchManagerProvider,DashboardScreenProviderForBM>(
        builder: (context, mainPro, bmSalesPro, value,provider,child) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (mainPro.regions.isEmpty) {
          await mainPro.fetchRegionsForGM();
        }
        DateTime day = DateTime.now();
        DateTime firstDate = DateTime(day.year, day.month, day.day);
        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
        if (!value.isFetchingSalesReportGM &&
            !value.hasFetchedSalesReportGM(firstDate, endDate)) {
          value.fetchManagerSalesReportGM(firstDate, endDate);
        }
      });
      return Consumer<GeneralProvider>(builder: (context, generalValue, child) {
        String selectedFilter = generalValue.selectedFilterBtn;

        ///filter the region list based on selected filter
        List<String> filteredRegionList = [];
        if (selectedFilter == "All") {
          filteredRegionList = List.from(regionList);
        } else {
          filteredRegionList =
              regionList.where((element) => element != selectedFilter).toList();
        }
        return LayoutBuilder(builder: (context, BoxConstraints constraints) {
          return Consumer3<MainProvider, BranchManagerSalesProvider,
                  BranchProvider>(
              builder:
                  (context56, mainpro, bmpsalero, branchController, child) {
            return Scaffold(
              backgroundColor: whiteFFFF,
              body: Padding(
                padding: EdgeInsets.all(4),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                                color: CupertinoColors.inactiveGray
                                    .withOpacity(0.30),
                                width: 1)),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: Consumer2<BranchManagerProvider,MainProvider>(
                                    builder: (context, bmSalesProvider, mainpro,child) {
                                      final List<Map<String, String>> uniqueRegions = [];
                                      final Set<String> seenRegionNames = {};
                                      for (var region in mainpro.regions) {
                                        final name = (region["name"] ?? "").trim();
                                        final id = (region["id"] ?? "").trim();
                                        if (name.isNotEmpty && seenRegionNames.add(name.toLowerCase())) {
                                          uniqueRegions.add({
                                            "name": name,
                                            "id": id.isNotEmpty ? id : name,
                                          });
                                        }
                                      }

                                      return Container(
                                        height: 50,
                                        margin: EdgeInsets.only(bottom: 15),
                                        width: double.infinity,
                                        child: SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          physics: const AlwaysScrollableScrollPhysics(),
                                          child: Wrap(
                                            spacing: 10.0,
                                            runSpacing: 8.0,
                                            alignment: WrapAlignment.start,
                                            children: uniqueRegions.map((region) {
                                              final isSelected = bmSalesProvider.selectedRegionNameForSalesAndStock == region["name"];

                                              return InkWell(
                                                onTap: () {
                                                  bmSalesProvider.selectRegionForSalesAndStock(
                                                    region["name"]!,
                                                    region["id"]!,
                                                  );
                                                },
                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                                      decoration: BoxDecoration(
                                                        color: isSelected ? blue3F9D : whiteFFFF,
                                                        borderRadius: BorderRadius.circular(14),
                                                        border: Border.all(
                                                          color: isSelected ? blue3F9D : grey5454.withOpacity(0.3),
                                                          width: 1.5,
                                                        ),
                                                      ),
                                                      child: Text(
                                                        region["name"]!,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w500,
                                                          color: isSelected ? whiteFFFF : grey5454,
                                                        ),
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.only(left: 8),
                                                      child: Image.asset(
                                                        "assets/images/location.png",
                                                        color: isSelected ? blue3F9D : black1111,
                                                        height: 14,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                sizedBoxHT20,

                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: Container(
                                  width: double.infinity,
                                  height: 400,
                                  decoration: BoxDecoration(
                                    image: const DecorationImage(
                                        image: AssetImage("assets/graph.png"),
                                        fit: BoxFit.cover,
                                        opacity: 0.93
                                    ),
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
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                                      ),
                                      onPressed: () async {
                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (_) => Center(
                                            child:CircularProgressIndicator(),
                                          ),
                                        );

                                        SalesManagerHomeScreenProvider smHomePro = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
                                        SalesManagerMainProvider smMainPro = Provider.of<SalesManagerMainProvider>(context, listen: false);

                                        DateTime day = DateTime.now();
                                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                                        DateTime endDate =
                                        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                        smHomePro.updateSelectedDate(day);
                                        smMainPro.setCurrentDate(day);
                                        await smHomePro.fetchTodayDeliveriesCountGM(firstDate, endDate);

                                        if (context.mounted) Navigator.of(context).pop();
                                        // provider.showTodaysSalesOverviewScreen(regionID);
                                        callNext(SalesOverviewGM(), context);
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
                                          const Icon(Icons.arrow_forward_ios, size: 18,color:blue3F9D,),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                                sizedBoxHT20,
                                Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: InkWell(
                                            onTap: () {
                                              mainpro.fetchRegionsForGM();
                                              bmpsalero.fetchRoutesByRegionGMHome();
                                              bmpsalero.getBranchAllNewCustomersGMHome('', '');
                                              branchController.updateSelectedDriverBmIndex(0);
                                              try {
                                                final gmDashboard = Provider.of<DashboardScreenProviderForGM>(context, listen: false);
                                                gmDashboard.showNewCustomerScreen();
                                              } catch (_) {
                                                callNext(
                                                    NewCustomerScreenGMHome(
                                                      from: 'HOME',
                                                      fromBack: "gm",
                                                    ),
                                                    context);
                                              }
                                            },
                                            child: Container(
                                              width: 150,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 20),
                                              decoration: BoxDecoration(
                                                  color: Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: CupertinoColors
                                                          .inactiveGray
                                                          .withOpacity(0.34),
                                                      width: 1)),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    "assets/web/icons/activeCustomers.png",
                                                    scale: 4,
                                                  ),
                                                  const SizedBox(
                                                    width: 5,
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      // Text(
                                                      //   bmSalesPro
                                                      //           .branchRouteHomeDashBordMap[
                                                      //               'NEW CUSTOMER']
                                                      //           .toString() ??
                                                      //       "",
                                                      //   style:
                                                      //       GoogleFonts.inter(
                                                      //     color: black1111,
                                                      //     fontWeight:
                                                      //         FontWeight.w600,
                                                      //     fontSize: 16,
                                                      //   ),
                                                      // ),
                                                      Text("New Customer",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: grey5454,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 13,
                                                          )),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT15,
                                        Consumer2<AdminWebProvider,AdminProvider>(
                                            builder: (context,adminWebProvider,adminProvider,child) {
                                          return Expanded(
                                            child: InkWell(
                                              onTap: () {
                                                mainpro.fetchRegionsForGM();
                                                try {
                                                  final gmDashboard = Provider.of<DashboardScreenProviderForGM>(context, listen: false);
                                                  gmDashboard.showNewEnquiriesScreen();
                                                } catch (_) {
                                                  callNext(const NewEnquiryScreenGM(), context);
                                                }
                                              },
                                              child: Container(
                                                width: 150,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                        vertical: 20),
                                                decoration: BoxDecoration(
                                                    color: Colors.transparent,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    border: Border.all(
                                                        color: CupertinoColors
                                                            .inactiveGray
                                                            .withOpacity(0.34),
                                                        width: 1)),
                                                child: Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Image.asset(
                                                      "assets/web/icons/person3.png",
                                                      scale: 4,
                                                    ),
                                                    const SizedBox(
                                                      width: 5,
                                                    ),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        // Text(
                                                        //     bmSalesPro
                                                        //             .branchRouteHomeDashBordMap[
                                                        //                 'ENQUIRIES']
                                                        //             .toString() ??
                                                        //         "",
                                                        //     style: GoogleFonts
                                                        //         .inter(
                                                        //       color: black1111,
                                                        //       fontWeight:
                                                        //           FontWeight
                                                        //               .w600,
                                                        //       fontSize: 16,
                                                        //     )),
                                                        Text("Enquiries",
                                                            style: GoogleFonts
                                                                .inter(
                                                              color: grey5454,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontSize: 13,
                                                            )),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          );
                                        }),
                                        sizedBoxWT15,
                                        Expanded(
                                          child: InkWell(
                                            onTap: () async {
                                              final dateProvider = Provider.of<
                                                      ServiceAgreementProviderForSalesMan>(
                                                  context,
                                                  listen: false);
                                              final smPro = Provider.of<
                                                      SalesManagerMainProvider>(
                                                  context,
                                                  listen: false);
                                              final mainpro =
                                                  Provider.of<MainProvider>(
                                                      context,
                                                      listen: false);
                                              DateTime now = DateTime.now();
                                              DateTime firstDate = DateTime(
                                                  now.year, now.month, now.day);
                                              DateTime endDate = DateTime(
                                                  now.year,
                                                  now.month,
                                                  now.day,
                                                  23,
                                                  59,
                                                  59,
                                                  999);
                                              dateProvider
                                                  .initializeServiceAgreementDate(
                                                      now);
                                              mainpro.clearRouteFilter();
                                              mainpro.selectedRoute = "All";
                                              await mainpro.fetchRegionsForGM();
                                              mainpro.selectRegion(
                                                  "All", "all");
                                              dateProvider
                                                  .initializeServiceAgreementDate(
                                                      now);
                                              smPro.selectedRoute = "All";
                                              smPro.fetchSalesManagerRoutesGM();
                                              mainpro
                                                  .fetchServiceAgreementsForGM(
                                                "NEW",
                                                firstDate,
                                                endDate,
                                              );
                                              try {
                                                final gmDashboard = Provider.of<DashboardScreenProviderForGM>(context, listen: false);
                                                gmDashboard.showServiceAgreementScreen();
                                              } catch (_) {
                                                callNext(
                                                    ServiceStatusTabbarGM(
                                                      userPhone: '9999999',
                                                    ),
                                                    context);
                                              }
                                            },
                                            child: Container(
                                              width: 150,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 20),
                                              decoration: BoxDecoration(
                                                  color: Colors.transparent,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: CupertinoColors
                                                          .inactiveGray
                                                          .withOpacity(0.34),
                                                      width: 1)),
                                              child: Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    "assets/images/notePad.png",
                                                    scale: 4,
                                                  ),
                                                  const SizedBox(
                                                    width: 5,
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      // Text(
                                                      //     bmSalesPro
                                                      //             .branchRouteHomeDashBordMap[
                                                      //                 'SERVICE AGREEMENTS']
                                                      //             .toString() ??
                                                      //         "",
                                                      //     style:
                                                      //         GoogleFonts.inter(
                                                      //       color: black1111,
                                                      //       fontWeight:
                                                      //           FontWeight.w600,
                                                      //       fontSize: 16,
                                                      //     )),
                                                      Text("Service Agreement",
                                                          style:
                                                              GoogleFonts.inter(
                                                            color: grey5454,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 13,
                                                          )),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT15,
                                        Expanded(
                                          child: InkWell(
                                            onTap: () {
                                              final salesManagerPro =Provider.of<BranchManagerProvider>(context, listen: false);
                                              DateTime day = DateTime.now();
                                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                              salesManagerPro.clearMissingControllers();
                                              salesManagerPro.clearExcessControllers();
                                              salesManagerPro.fetchRoutesForMissingGmHome();
                                              salesManagerPro.resetShortageToDefault();
                                              salesManagerPro.setRouteCategoryForMissingOrExcessAdjust("Missing");
                                              salesManagerPro.fetchMissingProductsGmHome(firstDate,endDate,"All","Pending");
                                              salesManagerPro.fetchMissingCountsRegionGmHome(firstDate,endDate,'All');
                                              try {
                                                final gmDashboard = Provider.of<DashboardScreenProviderForGM>(context, listen: false);
                                                gmDashboard.showMissingAdjustmentScreen();
                                              } catch (_) {
                                                callNext(MissingAdjustmentAndExcessTabBarGmHome(), context);
                                              }
                                            },
                                            child: Container(
                                              width: 150,
                                              padding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 10,
                                                  vertical: 20),
                                              decoration: BoxDecoration(
                                                  color: Colors.transparent,
                                                  borderRadius:
                                                  BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: CupertinoColors
                                                          .inactiveGray
                                                          .withOpacity(0.34),
                                                      width: 1)),
                                              child: Row(
                                                crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    "assets/images/playlist_add_check.png",
                                                    scale: 4,
                                                  ),
                                                  const SizedBox(
                                                    width: 5,
                                                  ),
                                                  Column(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .start,
                                                    children: [
                                                      // Text(
                                                      //     bmSalesPro.branchRouteHomeDashBordMap["SHORTAGE_OR_EXCESS"].toString()??"",
                                                      //     style:
                                                      //     GoogleFonts.inter(
                                                      //       color: black1111,
                                                      //       fontWeight:
                                                      //       FontWeight.w600,
                                                      //       fontSize: 16,
                                                      //     )),
                                                      Text("Missing Adjustment",
                                                          style:
                                                          GoogleFonts.inter(
                                                            color: grey5454,
                                                            fontWeight:
                                                            FontWeight.w500,
                                                            fontSize: 10,
                                                          )),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        sizedBoxWT15,
                                        Consumer3<SalesManagerMainProvider,SaleReportScreenProvider,SalesManProvider>(
                                            builder: (context33,smMainPro,salesReportPro,salesmanPro,child) {
                                              return Expanded(
                                                child: InkWell(
                                                  onTap: () {
                                                    DateTime day = DateTime.now();
                                                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                                                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                                    smMainPro.setSalesReportFromDate(firstDate);
                                                    smMainPro.setSalesReportToDate(endDate);
                                                    smMainPro.fetchRegionsForGM();
                                                    smMainPro.fetchProductSalesReportForGMhome(startDate: firstDate, endDate: endDate,);
                                                    try {
                                                      final gmDashboard = Provider.of<DashboardScreenProviderForGM>(context, listen: false);
                                                      gmDashboard.showProductWiseSalesReportScreen();
                                                    } catch (_) {
                                                      callNext(ProductWiseSalesReportGMHome(), context);
                                                    }
                                                  },
                                                  child: Container(
                                                    width: 155,
                                                    padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                        vertical: 20),
                                                    decoration: BoxDecoration(
                                                        color: Colors.transparent,
                                                        borderRadius:
                                                        BorderRadius.circular(10),
                                                        border: Border.all(
                                                            color: CupertinoColors
                                                                .inactiveGray
                                                                .withOpacity(0.34),
                                                            width: 1)),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                      children: [
                                                        Image.asset(
                                                          "assets/web/icons/Product Sale.png",
                                                          scale: 4,
                                                        ),
                                                        const SizedBox(
                                                          width: 5,
                                                        ),
                                                        Column(
                                                          crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                          children: [
                                                            // Text(
                                                            //     "${bmSalesPro.branchRouteHomeDashBordMap['TOTAL SALES AMOUNT']} AED",
                                                            //     style:
                                                            //     GoogleFonts.inter(
                                                            //       color: black1111,
                                                            //       fontWeight:
                                                            //       FontWeight.w600,
                                                            //       fontSize: 16,
                                                            //     )),
                                                            Text(
                                                                "Product Sales Report ",
                                                                style:
                                                                GoogleFonts.inter(
                                                                  color: grey5454,
                                                                  fontWeight:
                                                                  FontWeight.w500,
                                                                  fontSize: 13,
                                                                )),
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                        ),
                                        sizedBoxWT15,
                                      ],
                                    )
                                    ),
                                sizedBoxHT16,
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Text(
                                    "Accounts",
                                    style: TextStyle(
                                        fontWeight: wt500,
                                        fontSize: font14,
                                        color: Colors.black),
                                  ),
                                ),
                                sizedBoxHT10,
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child:
                                        // InkWell(
                                        //   onTap: () {
                                        //     // provider.showTotalSalesAmountScreen();
                                        //   },)
                                        Container(
                                          width: double.infinity,
                                          height: 80,
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                              BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            children: [
                                              value.isFetchingSalesReportGM
                                                  ? const SizedBox(
                                                      height: 38,
                                                      width: 38,
                                                      child: Center(
                                                        child: CircularProgressIndicator(
                                                          strokeWidth: 2.5,
                                                          color: blue2C3F,
                                                        ),
                                                      ),
                                                    )
                                                  : Text(
                                                      "${value.totalSalesAmount.toStringAsFixed(2)} AED",
                                                      style: GoogleFonts.inter(
                                                        color: blue2C3F,
                                                        fontSize: font32,
                                                        fontWeight: FontWeight.w800,
                                                      ),
                                                    ),
                                              Text("Total Sales Amount",
                                                  style: GoogleFonts.inter(
                                                    color: grey5454,
                                                    fontWeight:
                                                    FontWeight.w500,
                                                    fontSize: 12,
                                                  )),
                                            ],
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Expanded(
                                        flex: 2,
                                        child:
                                        // InkWell(
                                        //   onTap: () {
                                        //     // provider.showTotalReceivedScreen();
                                        //   },)
                                        Container(
                                          width: double.infinity,
                                          height: 80,
                                          decoration: BoxDecoration(
                                              color: Colors.transparent,
                                              borderRadius:
                                              BorderRadius.circular(10),
                                              border: Border.all(
                                                  color: CupertinoColors
                                                      .inactiveGray
                                                      .withOpacity(0.34),
                                                  width: 1)),
                                          child: Column(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            children: [
                                              value.isFetchingSalesReportGM
                                                  ? const SizedBox(
                                                      height: 38,
                                                      width: 38,
                                                      child: Center(
                                                        child: CircularProgressIndicator(
                                                          strokeWidth: 2.5,
                                                          color: Colors.green,
                                                        ),
                                                      ),
                                                    )
                                                  : Text(
                                                      "${value.finalReceivedAmount.toStringAsFixed(2)} AED",
                                                      style: GoogleFonts.inter(
                                                        color: Colors.green,
                                                        fontSize: font32,
                                                        fontWeight: FontWeight.w800,
                                                      ),
                                                    ),
                                              Text(
                                                  "Total Recieved Amount",
                                                  style: GoogleFonts.inter(
                                                    color: grey5454,
                                                    fontWeight:
                                                    FontWeight.w500,
                                                    fontSize: 12,
                                                  )),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxHT10,
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 15),
                                  child: Text(
                                    "Store",
                                    style: TextStyle(
                                        fontSize: font14, color: Colors.black),
                                  ),
                                ),
                                sizedBoxHT10,
                                value.isLoadingCurrent?
                                Center(
                                  child: AnimatedTextKit(
                                    animatedTexts: [
                                      ScaleAnimatedText(
                                        "Loading stock inventory....",
                                        textStyle: TextStyle(
                                          fontSize: 24.0,
                                          color: Colors.black,
                                          decoration: TextDecoration.none,
                                        ),
                                      ),
                                    ],
                                    pause: const Duration(milliseconds: 500),
                                    displayFullTextOnTap: true,
                                    stopPauseOnTap: true,
                                  ),
                                )
                                    :
                                Consumer<BranchManagerProvider>(
                                    builder:  (context, inventoryProvider, child) {

                                      int totalBottles = inventoryProvider.fiveGallonData['filled']! +
                                          inventoryProvider.fiveGallonData['empty']!;
                                      // +
                                      // inventoryProvider.fiveGallonData['damaged']!;

                                      return Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                        child: Column(
                                          children: [
                                            // sizedBoxHT25,
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 12, vertical:5),
                                              width: width,
                                              decoration: BoxDecoration(
                                                // border: Border.all(color: greyEBEB),
                                              ),
                                              child: SingleChildScrollView(
                                                child: Column(
                                                  children: [
                                                    ConstrainedBox(
                                                      constraints: BoxConstraints(
                                                          maxWidth:
                                                          width),
                                                      child: Row(
                                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Expanded(
                                                            child: Bottlestatus_Web(
                                                              showDamagedSection: true,
                                                              title: '5 Gallon Bottles - $totalBottles',
                                                              filledCount: inventoryProvider.fiveGallonData['filled'].toString(),
                                                              emptyCount: inventoryProvider.fiveGallonData['empty'].toString(),
                                                              damagedCount: inventoryProvider.fiveGallonData['damaged'].toString(),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 15,
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        // border: Border.all(color: greyEBEB)
                                                      ),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Padding(
                                                            padding: const EdgeInsets.all(5),
                                                            child: Text_Widget(
                                                              text: 'Pet Bottles',
                                                              color: black1111,
                                                              fontweight: FontWeight.w600,
                                                              fontSize: font14,
                                                            ),
                                                          ),
                                                          inventoryProvider.petBottlesData.isEmpty
                                                              ? const Padding(
                                                            padding: EdgeInsets.all(10),
                                                            child: Text('No Pet Bottles Available'),
                                                          )
                                                              :
                                                          ListView.builder(
                                                            itemCount: inventoryProvider.petBottlesData.length,
                                                            shrinkWrap: true,
                                                            physics: const NeverScrollableScrollPhysics(),
                                                            itemBuilder: (BuildContext context, int index) {
                                                              String productId = inventoryProvider.petBottlesData.keys.elementAt(index);
                                                              Map<String, dynamic> petBottleItem = inventoryProvider.petBottlesData[productId]!;

                                                              return _buildItemContainer(width, height, petBottleItem,);
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(
                                                      height: 15,
                                                    ),
                                                    Container(
                                                      decoration: BoxDecoration(
                                                        // border: Border.all(color: greyEBEB)
                                                      ),
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Padding(
                                                            padding: const EdgeInsets.all(5),
                                                            child: Text_Widget(
                                                              text: 'Accessories',
                                                              color: black1111,
                                                              fontweight: FontWeight.w600,
                                                              fontSize: font14,
                                                            ),
                                                          ),
                                                          inventoryProvider.accessoriesData.isEmpty
                                                              ? const Padding(
                                                            padding: EdgeInsets.all(10),
                                                            child: Text('No Accessories Available'),
                                                          )
                                                              :
                                                          ListView.builder(
                                                            itemCount: inventoryProvider.accessoriesData.length,
                                                            shrinkWrap: true,
                                                            physics: const NeverScrollableScrollPhysics(),
                                                            itemBuilder: (BuildContext context, int index) {
                                                              String productId = inventoryProvider.accessoriesData.keys.elementAt(index);
                                                              Map<String, dynamic> accessoryItem = inventoryProvider.accessoriesData[productId]!;
                                                              return _buildItemContainer(width, height, accessoryItem,);
                                                            },
                                                          ),
                                                          Container(
                                                            decoration: BoxDecoration(
                                                              // border: Border.all(color: greyEBEB)
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Padding(
                                                                  padding: const EdgeInsets.all(5),
                                                                  child: Text_Widget(
                                                                    text: 'Others',
                                                                    color: black1111,
                                                                    fontweight: FontWeight.w600,
                                                                    fontSize: font14,
                                                                  ),
                                                                ),
                                                                inventoryProvider.othersData.isEmpty
                                                                    ? const Padding(
                                                                  padding: EdgeInsets.all(10),
                                                                  child: Text('No others Available'),
                                                                )
                                                                    :
                                                                ListView.builder(
                                                                  itemCount: inventoryProvider.othersData.length,
                                                                  shrinkWrap: true,
                                                                  physics: const NeverScrollableScrollPhysics(),
                                                                  itemBuilder: (BuildContext context, int index) {
                                                                    String productId = inventoryProvider.othersData.keys.elementAt(index);
                                                                    Map<String, dynamic> petBottleItem = inventoryProvider.othersData[productId]!;

                                                                    return _buildItemContainer(width, height, petBottleItem,);
                                                                  },
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    sizedBoxHT10,
                                                  ],
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      );

                                    }
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          });
        });
      });
    });
  }

  Widget _buildRegionFilterButtons(
      BoxConstraints constraints, GeneralProvider generalValue) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView(
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: constraints.minWidth > 900 ? 6 : 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          mainAxisExtent: 50, // Set the height for each item
        ),
        children: [
          RegionFilterButton(
            label: "All",
            isSelected: generalValue.selectedFilterBtn == "All",
            onTap: () => generalValue.updateFilterBtn("All"),
          ),
          RegionFilterButton(
            label: "Dubai",
            isSelected: generalValue.selectedFilterBtn == "Dubai",
            onTap: () => generalValue.updateFilterBtn("Dubai"),
          ),
          RegionFilterButton(
            label: "Abu Dhabi",
            isSelected: generalValue.selectedFilterBtn == "Abu Dhabi",
            onTap: () => generalValue.updateFilterBtn("Abu Dhabi"),
          ),
          RegionFilterButton(
            label: "Al Ain",
            isSelected: generalValue.selectedFilterBtn == "Al Ain",
            onTap: () => generalValue.updateFilterBtn("Al Ain"),
          ),
          RegionFilterButton(
            label: "Sharjah",
            isSelected: generalValue.selectedFilterBtn == "Sharjah",
            onTap: () => generalValue.updateFilterBtn("Sharjah"),
          ),
          RegionFilterButton(
            label: "Ajman",
            isSelected: generalValue.selectedFilterBtn == "Ajman",
            onTap: () => generalValue.updateFilterBtn("Ajman"),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarDatePicker(BuildContext context,
      BoxConstraints constraints, GeneralProvider generalValue) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: constraints.minWidth > 900
          ? Row(
              children: [
                Expanded(
                  flex: 4,
                  child: Container(
                      height: 110,
                      child: HorizontalCalendar(
                        staffRegionId: '',
                      )),
                ),
                sizedBoxHT10,
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      InkWell(
                        onTap: () =>
                            generalValue.fromeDatepickerForGeneralHome(context),
                        child: _buildDatePickerContainer(
                          generalValue.selectedFromDateBranchHome,
                          "From Date",
                        ),
                      ),
                      SizedBox(
                          height: 15), // Replace sizedBoxHT15 with SizedBox
                      InkWell(
                        onTap: () =>
                            generalValue.ToDatepickerForGeneralHome(context),
                        child: _buildDatePickerContainer(
                          generalValue.selectedToDateBranchHome,
                          "To Date",
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          : ResponsiveDatePickerHeaderSection(),
    );
  }

  Widget _buildDatePickerContainer(DateTime? selectedDate, String label) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: CupertinoColors.inactiveGray.withOpacity(0.34),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          selectedDate != null
              ? Text(DateFormat('dd/MM/yyyy').format(selectedDate))
              : Text(
                  label,
                  style: GoogleFonts.poppins(
                    color: grey5454,
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
          const Icon(
            Icons.calendar_month,
            color: grey5454,
          ),
        ],
      ),
    );
  }

  Widget _buildGridView(
      BoxConstraints constraints, DashboardScreenProviderForGM provider) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: GridView(
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: constraints.maxWidth > 900
                ? 5
                : constraints.maxWidth > 550
                    ? 3
                    : 2,
            mainAxisExtent: 60,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10),
        children: [
          _buildGridItem(
            "118",
            "New Customer",
            "assets/web/icons/activeCustomers.png",
            () => provider.showNewCustomerScreen(),
          ),
          _buildGridItem(
            "280",
            "Enquiries",
            "assets/web/icons/person3.png",
            () {},
          ),
          _buildGridItem(
            "402",
            "Service Agreement",
            "assets/images/notePad.png",
            () => provider.showServiceAgreementScreen(),
          ),
          _buildGridItem(
            "78",
            "Missing Adjustment",
            "assets/images/playlist_add_check.png",
            () => provider.showMissingAdjustmentScreen(),
          ),
          _buildGridItem(
            "1,200 AED",
            "Product Sales Report",
            "assets/web/icons/Product Sale.png",
            () => provider.showProductWiseSalesReportScreen(),
          ),
        ],
      ),
    );
  }

  Widget _buildGridItem(
      String count, String label, String iconPath, Function onTap) {
    return InkWell(
      onTap: () => onTap(),
      child: Container(
        width: 150,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: CupertinoColors.inactiveGray.withOpacity(0.34),
                width: 1)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(iconPath, scale: 4),
            const SizedBox(width: 5),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(count,
                    style: GoogleFonts.inter(
                      color: black1111,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    )),
                Text(label,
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
  }

  Widget _buildAccountsSection(BoxConstraints constraints) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 13),
          child: Text_Widget(
            text: "Accounts",
            fontweight: wt500,
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        sizedBoxHT10,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13),
          child: GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: constraints.maxWidth > 900 ? 6 : 3,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              mainAxisExtent: 100,
            ),
            itemCount: 6,
            itemBuilder: (context, index) {
              List<String> cities = [
                "Dubai",
                "Abu Dhabi",
                "Sharjah",
                "Ajman",
                "Al Ain",
                "Dubai"
              ];
              List<String> amounts = [
                "50,000 AED",
                "10,000 AED",
                "10,000 AED",
                "10,000 AED",
                "10,000 AED",
                "10,000 AED"
              ];
              return buildCityCard(cities[index], amounts[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget buildCityCard(String cityName, String amount) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: blueDAEE,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            cityName,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              color: grey5454,
              fontWeight: FontWeight.w400,
              fontSize: 21,
            ),
          ),
          SizedBox(height: 10), // Adjust spacing
          Text(
            amount,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              color: black1111,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCRMSection(
      BoxConstraints constraints, DashboardScreenProviderForGM provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Text_Widget(
            text: "CRM",
            fontweight: wt500,
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        sizedBoxHT10,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: GridView(
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: constraints.maxWidth > 1040 ? 2 : 1,
                mainAxisExtent: 130,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10),
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => provider.showTotalRaisedTicketsScreen(),
                  child: const CategoryContainerGM(
                    completedVisibility: false,
                    scale: 4,
                    iconColor: Color(0xFFED5802),
                    cancelledVisibility: false,
                    deleverdVisibility: true,
                    pendingVisibility: true,
                    totalVisibility: true,
                    cancelledCount: 0,
                    deliveredCount: 600,
                    pendingCount: 200,
                    categoryTitle: 'Total Raised Tickets',
                    iconBgColor: Color.fromARGB(26, 219, 128, 0),
                    iconImg: 'assets/web/icons/ticket.png',
                    totalCount: 800,
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () => provider.showPhoneOrderScreen(),
                  child: const CategoryContainerGM(
                    completedVisibility: false,
                    scale: 0.8,
                    iconColor: blue66FF,
                    cancelledVisibility: true,
                    deleverdVisibility: true,
                    pendingVisibility: true,
                    totalVisibility: true,
                    cancelledCount: 2,
                    deliveredCount: 60,
                    pendingCount: 22,
                    categoryTitle: 'Phone Orders',
                    iconBgColor: Color.fromARGB(20, 0, 102, 255),
                    iconImg: 'assets/icons/order.png',
                    totalCount: 600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStoreSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Text_Widget(
            text: "Store",
            fontweight: wt500,
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        sizedBoxHT10,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13),
          child: Container(
            height: 94,
            decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.34),
                    width: 1)),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Five Gallon Bottle",
                      style: GoogleFonts.inter(
                        color: grey5454,
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      )),
                  sizedBoxHT12,
                  Row(
                    children: [
                      Container(
                        height: 35,
                        width: 40,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.transparent,
                            border: Border.all(
                                color: CupertinoColors.inactiveGray
                                    .withOpacity(0.10),
                                width: 1),
                            image: DecorationImage(
                              image: AssetImage("assets/Bottle.png"),
                              scale: 2,
                            )),
                      ),
                      sizedBoxWT8,
                      Text("Five Gallon Bottle",
                          style: GoogleFonts.inter(
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                          )),
                      Spacer(),
                      Text("2000",
                          style: GoogleFonts.inter(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          )),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAccessoriesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 13),
      child: Container(
        decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: CupertinoColors.inactiveGray.withOpacity(0.34),
                width: 1)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Accessories",
                  style: GoogleFonts.inter(
                    color: grey5454,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  )),
              sizedBoxHT12,
              _buildAccessoryItem("Hot & Cool Dispenser", "50",
                  "assets/hot&Cool Dispenser.png"),
              sizedBoxHT18,
              _buildAccessoryItem("Mini Water Dispenser", "50",
                  "assets/miniwaterdispenser.png"),
              sizedBoxHT18,
              _buildAccessoryItem(
                  "Manual Pump", "50", "assets/manual pump.png"),
              sizedBoxHT18,
              _buildAccessoryItem("Bottle Rank", "50", "assets/bottleRak.png"),
              sizedBoxHT18,
              _buildAccessoryItem(
                  "Tissue 1*5 150 double ply", "50", "assets/Tissue.png"),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAccessoryItem(String label, String count, String iconPath) {
    return Row(
      children: [
        Container(
          height: 35,
          width: 40,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.transparent,
              border: Border.all(
                  color: CupertinoColors.inactiveGray.withOpacity(0.10),
                  width: 1),
              image: DecorationImage(
                image: AssetImage(iconPath),
                scale: 2,
              )),
        ),
        sizedBoxWT8,
        Text(label,
            style: GoogleFonts.inter(
              color: Colors.black,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            )),
        Spacer(),
        Text(count,
            style: GoogleFonts.inter(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            )),
      ],
    );
  }

  Widget _buildListViewSeparator(List<String> filteredRegionList) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 13),
      child: ListView.separated(
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Image.asset(
                  "assets/images/location.png",
                  color: black1111,
                  height: 14,
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    filteredRegionList[index],
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: black1111,
                        fontFamily: GoogleFonts.inter().fontFamily),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: black1111, // Customize the color as needed
                  size: 16,
                ),
              ],
            ),
          );
        },
        separatorBuilder: (context, index) {
          return Divider(
            thickness: 1,
            color: Colors.grey[300], // Customize the divider color as needed
            height: 1,
          );
        },
        itemCount: filteredRegionList.length,
      ),
    );
  }
}
Widget _buildItemContainer(double width, double height, Map<String, dynamic> item) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    margin: const EdgeInsets.symmetric(vertical: 5),
    width: width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15),
      color: whiteFFFF,
    ),
    child: Row(
      children: [
        Container(
          height: height / 19,
          width: 50,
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
          child: _buildProductImageBM(item['imageUrl']),
        ),
        Text_Widget(
          text: item['productName'],
          fontSize: font14,
        ),
        const Spacer(),
        Text_Widget(
          text: item['quantity'].toString(),
          fontSize: font16,
          fontweight: wt600,
        ),
      ],
    ),
  );
}
Widget _buildProductImageBM(String? imageUrl) {

  if (imageUrl != null && imageUrl.isNotEmpty) {
    String corsProxyUrl = 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$imageUrl';

    return Container(
      width: 50,
      height: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          corsProxyUrl,
          scale: 10,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            }
            return Container(
              color: Colors.grey[200],
              child: const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[100],
              child: Image.asset(
                'assets/bottle_Img.png',
                fit: BoxFit.contain,
              ),
            );
          },
        ),
      ),
    );
  } else {
    return Image.asset(
      'assets/bottle_Img.png',
      fit: BoxFit.contain,
    );
  }
}
