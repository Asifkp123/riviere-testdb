import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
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
import '../../../../../Branch Manager (web)/views/sales/Provider/branchManager_sales_provider.dart';
import '../../../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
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
    List<String> images = ["assets/images/notePad.png"];
    List<String> productType = [
      'Building',
      'Customers',
      'Bottles',
      'Phone Orders',
      'PetBottles'
    ];
    List<String> regionList = [
      "Dubai",
      "Abu Dhabi",
      "Al Ain",
      "Sharjah",
      "Ajman"
    ];
    final provider = Provider.of<DashboardScreenProviderForGM>(context);

    return Consumer2<MainProvider,BranchManagerSalesProvider>(
        builder: (context, mainPro, bmSalesPro,child) {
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
                              ///filter button
                              _buildRegionFilterButtons(
                                  constraints, generalValue),
                              sizedBoxHT20,

                              ///calender date picker
                              _buildCalendarDatePicker(
                                  context, constraints, generalValue),
                              sizedBoxHT35,

                              ///gragh
                              constraints.maxWidth > 900
                                  ? HorizontalGraphSection()
                                  : VerticalGraphSection(),
                              sizedBoxHT18,
                              Padding(
                                  padding:
                                  EdgeInsets.symmetric(horizontal: 10),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: InkWell(
                                          onTap: () {
                                            provider.showNewCustomerScreen();
                                            //callNext(const AssignedToMeScreen(), context);
                                          },
                                          child: Container(
                                            width: 150,
                                            padding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 10,
                                                vertical: 12),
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
                                                  "assets/icons/activeCustomers.png",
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
                                                    //   bmSalesPro.branchRouteHomeDashBordMap['NEW CUSTOMER'].toString()??"",
                                                    //   style:
                                                    //   GoogleFonts.inter(
                                                    //     color: black1111,
                                                    //     fontWeight:
                                                    //     FontWeight.w600,
                                                    //     fontSize: 16,
                                                    //   ),
                                                    // ),
                                                    Text("New Customer",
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
                                      // Consumer2<SalesManagerMainProvider,SalesManagerHomeScreenProvider>(
                                      //     builder: (context58,salesManagerPro,smpro,child) {
                                      //       return Expanded(
                                      //         child: InkWell(
                                      //           onTap: () {
                                      //
                                      //             DateTime day = salesManagerPro.homeSelectedDate;
                                      //             DateTime firstDate = DateTime(day.year, day.month, day.day);
                                      //             DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                      //             salesManagerPro.fetchEnquiries(regionId??'',firstDate,endDate);
                                      //             callNext(NewEnqueryScrennBM(addedRegion:regionId??''), context);
                                      //           },
                                      //           child: Container(
                                      //             width: 150,
                                      //             padding:
                                      //             const EdgeInsets.symmetric(
                                      //                 horizontal: 10,
                                      //                 vertical: 12),
                                      //             decoration: BoxDecoration(
                                      //                 color: Colors.transparent,
                                      //                 borderRadius:
                                      //                 BorderRadius.circular(10),
                                      //                 border: Border.all(
                                      //                     color: CupertinoColors
                                      //                         .inactiveGray
                                      //                         .withOpacity(0.34),
                                      //                     width: 1)),
                                      //             child: Row(
                                      //               crossAxisAlignment:
                                      //               CrossAxisAlignment.center,
                                      //               children: [
                                      //                 Image.asset(
                                      //                   "assets/icons/person3.png",
                                      //                   scale: 4,
                                      //                 ),
                                      //                 const SizedBox(
                                      //                   width: 5,
                                      //                 ),
                                      //                 Column(
                                      //                   crossAxisAlignment:
                                      //                   CrossAxisAlignment
                                      //                       .start,
                                      //                   children: [
                                      //                     Text(
                                      //                         bmSalesPro.branchRouteHomeDashBordMap['ENQUIRIES'].toString()??"",
                                      //                         style:
                                      //                         GoogleFonts.inter(
                                      //                           color: black1111,
                                      //                           fontWeight:
                                      //                           FontWeight.w600,
                                      //                           fontSize: 16,
                                      //                         )),
                                      //                     Text("Enquiries",
                                      //                         style:
                                      //                         GoogleFonts.inter(
                                      //                           color: grey5454,
                                      //                           fontWeight:
                                      //                           FontWeight.w500,
                                      //                           fontSize: 10,
                                      //                         )),
                                      //                   ],
                                      //                 ),
                                      //               ],
                                      //             ),
                                      //           ),
                                      //         ),
                                      //       );
                                      //     }
                                      // ),
                                      sizedBoxWT15,
                                      Expanded(
                                        child: InkWell(
                                          onTap: () async {
                                            final dateProvider =Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false);
                                            final smPro =Provider.of<SalesManagerMainProvider>(context, listen: false);
                                            final mainpro =Provider.of<MainProvider>(context, listen: false);
                                            DateTime now = DateTime.now();
                                            DateTime firstDate = DateTime(now.year, now.month, now.day);
                                            DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                                            dateProvider.initializeServiceAgreementDate(now);
                                            mainpro.clearRouteFilter();
                                            mainpro.selectedRoute = "All";
                                            await mainpro.fetchRegionsForGM();
                                            mainpro.selectRegion("All", "all");
                                            dateProvider.initializeServiceAgreementDate(now);
                                            smPro.selectedRoute="All";
                                            smPro.fetchSalesManagerRoutesGM();
                                            mainpro.fetchServiceAgreementsForGM(
                                              "NEW",
                                              firstDate,
                                              endDate,
                                            );
                                            // provider.showServiceAgreementScreen(regionId??"",'','','home',);
                                            callNext(ServiceStatusTabbarGM(userPhone: '9999999',), context);
                                          },
                                          child: Container(
                                            width: 150,
                                            padding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 10,
                                                vertical: 12),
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
                                                    Text(
                                                        bmSalesPro.branchRouteHomeDashBordMap['SERVICE AGREEMENTS'].toString()??"",
                                                        style:
                                                        GoogleFonts.inter(
                                                          color: black1111,
                                                          fontWeight:
                                                          FontWeight.w600,
                                                          fontSize: 16,
                                                        )),
                                                    Text("Service Agreement",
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
                                      // Expanded(
                                      //   child: InkWell(
                                      //     onTap: () {
                                      //       final salesManagerPro =Provider.of<BranchManagerProvider>(context, listen: false);
                                      //       provider.showMissingAdjustmentScreen(regionId??'',"","home");
                                      //       DateTime day = DateTime.now();
                                      //       DateTime firstDate = DateTime(day.year, day.month, day.day);
                                      //       DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                      //       salesManagerPro.clearMissingControllers();
                                      //       salesManagerPro.clearExcessControllers();
                                      //       salesManagerPro.fetchRoutesForMissing();
                                      //       salesManagerPro.resetShortageToDefault();
                                      //       salesManagerPro.setRouteCategoryForMissingOrExcessAdjust("Missing");
                                      //       salesManagerPro.fetchMissingProductsRegion(firstDate,endDate,regionId??'',"All","Pending");
                                      //       salesManagerPro.fetchMissingCountsRegion(firstDate,endDate,regionId??'','All');                                   },
                                      //     child: Container(
                                      //       width: 150,
                                      //       padding:
                                      //       const EdgeInsets.symmetric(
                                      //           horizontal: 10,
                                      //           vertical: 12),
                                      //       decoration: BoxDecoration(
                                      //           color: Colors.transparent,
                                      //           borderRadius:
                                      //           BorderRadius.circular(10),
                                      //           border: Border.all(
                                      //               color: CupertinoColors
                                      //                   .inactiveGray
                                      //                   .withOpacity(0.34),
                                      //               width: 1)),
                                      //       child: Row(
                                      //         crossAxisAlignment:
                                      //         CrossAxisAlignment.center,
                                      //         children: [
                                      //           Image.asset(
                                      //             "assets/images/playlist_add_check.png",
                                      //             scale: 4,
                                      //           ),
                                      //           const SizedBox(
                                      //             width: 5,
                                      //           ),
                                      //           Column(
                                      //             crossAxisAlignment:
                                      //             CrossAxisAlignment
                                      //                 .start,
                                      //             children: [
                                      //               Text(
                                      //                   bmSalesPro.branchRouteHomeDashBordMap["SHORTAGE_OR_EXCESS"].toString()??"",
                                      //                   style:
                                      //                   GoogleFonts.inter(
                                      //                     color: black1111,
                                      //                     fontWeight:
                                      //                     FontWeight.w600,
                                      //                     fontSize: 16,
                                      //                   )),
                                      //               Text("Missing Adjustment",
                                      //                   style:
                                      //                   GoogleFonts.inter(
                                      //                     color: grey5454,
                                      //                     fontWeight:
                                      //                     FontWeight.w500,
                                      //                     fontSize: 10,
                                      //                   )),
                                      //             ],
                                      //           ),
                                      //         ],
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
                                      sizedBoxWT15,
                                      // Consumer3<SalesManagerMainProvider,SaleReportScreenProvider,SalesManProvider>(
                                      //     builder: (context33,smMainPro,salesReportPro,salesmanPro,child) {
                                      //       return Expanded(
                                      //         child: InkWell(
                                      //           onTap: () {
                                      //             print("regionname."+regionName!);
                                      //             provider.showProductWiseSalesReportScreen( regionId??'',regionName??'',"",'','');
                                      //             DateTime day = DateTime.now();
                                      //             DateTime firstDate = DateTime(day.year, day.month, day.day);
                                      //             DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                      //             smMainPro.setSalesReportFromDate(day);
                                      //             smMainPro.setSalesReportToDate(day);
                                      //             smMainPro.fetchProductSalesReportForSm(regionId: regionId??'', startDate: firstDate, endDate: endDate,regionName: regionName??'');
                                      //
                                      //           },
                                      //           child: Container(
                                      //             width: 155,
                                      //             padding:
                                      //             const EdgeInsets.symmetric(
                                      //                 horizontal: 10,
                                      //                 vertical: 12),
                                      //             decoration: BoxDecoration(
                                      //                 color: Colors.transparent,
                                      //                 borderRadius:
                                      //                 BorderRadius.circular(10),
                                      //                 border: Border.all(
                                      //                     color: CupertinoColors
                                      //                         .inactiveGray
                                      //                         .withOpacity(0.34),
                                      //                     width: 1)),
                                      //             child: Row(
                                      //               crossAxisAlignment:
                                      //               CrossAxisAlignment.center,
                                      //               children: [
                                      //                 Image.asset(
                                      //                   "assets/icons/Product Sale.png",
                                      //                   scale: 4,
                                      //                 ),
                                      //                 const SizedBox(
                                      //                   width: 5,
                                      //                 ),
                                      //                 Column(
                                      //                   crossAxisAlignment:
                                      //                   CrossAxisAlignment
                                      //                       .start,
                                      //                   children: [
                                      //                     Text(
                                      //                         "${bmSalesPro.branchRouteHomeDashBordMap['TOTAL SALES AMOUNT']} AED",
                                      //                         style:
                                      //                         GoogleFonts.inter(
                                      //                           color: black1111,
                                      //                           fontWeight:
                                      //                           FontWeight.w600,
                                      //                           fontSize: 16,
                                      //                         )),
                                      //                     Text(
                                      //                         "Product Sales Report ",
                                      //                         style:
                                      //                         GoogleFonts.inter(
                                      //                           color: grey5454,
                                      //                           fontWeight:
                                      //                           FontWeight.w500,
                                      //                           fontSize: 10,
                                      //                         )),
                                      //                   ],
                                      //                 ),
                                      //               ],
                                      //             ),
                                      //           ),
                                      //         ),
                                      //       );
                                      //     }
                                      // ),
                                    ],
                                  ) //Row(
                                //   mainAxisAlignment:
                                //       MainAxisAlignment.spaceEvenly,
                                //   children: [
                                //     Expanded(
                                //       child:
                                //     ),
                                //     sizedBoxWT10,
                                //     Expanded(
                                //       child:
                                //     ),
                                //     sizedBoxWT10,
                                //     Expanded(
                                //       child:
                                //     ),
                                //     sizedBoxWT10,
                                //     Expanded(
                                //       child:
                                //     ),
                                //     sizedBoxWT10,
                                //     Expanded(
                                //       child:
                                //     ),
                                //   ],
                                // ),
                              ),
                              sizedBoxHT16,

                              ///for accounts
                              if (generalValue.selectedFilterBtn == "All") ...[
                                // _buildAccountsSection(constraints),
                                sizedBoxHT29,
                              ],
                              if (generalValue.selectedFilterBtn == "All") ...[
                                // _buildCRMSection(constraints, provider),
                              ],
                              if (generalValue.selectedFilterBtn ==
                                  "Dubai") ...[
                                // _buildAccountsSection(constraints),
                                sizedBoxHT16,
                              ],

                              ///total ticket raised///phone orders
                              // sizedBoxHT16,
                              // _buildStoreSection(), sizedBoxHT16,
                              // _buildAccessoriesSection(), sizedBoxHT16,
                              // if (generalValue.selectedFilterBtn != "All") ...[
                              //   _buildCRMSection(constraints, provider),
                              // ],

                              /// for listview seperator
                              // _buildListViewSeparator(filteredRegionList),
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
                  child: Container(height: 110, child: HorizontalCalendar(staffRegionId: '',)),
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
            "assets/icons/activeCustomers.png",
            () => provider.showNewCustomerScreen(),
          ),
          _buildGridItem(
            "280",
            "Enquiries",
            "assets/icons/person3.png",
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
            "assets/icons/Product Sale.png",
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
                    iconImg: 'assets/icons/ticket.png',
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
