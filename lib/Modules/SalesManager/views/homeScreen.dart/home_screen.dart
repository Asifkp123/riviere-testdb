import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:percent_indicator/multi_segment_linear_indicator.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/cancelledDSRScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/newEnqueryDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/productWiseSalesReport_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/route_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreement_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/DsrClearanceRequestsForSM_screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/discountPrice_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Constants/progressBarWithLabel_screen.dart';
import '../../../../Constants/stackedCharts_screen.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/circular_indicator_widget.dart';
import '../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../modalClass/deliveryOrdelModel.dart';
import 'assignedToMe_Screen.dart';
import 'focRequestsScreen.dart';
import 'missing_excess_Adjustment_Screen.dart';

class SalesManagerHomeScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
  String regionId;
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
                                  Image.asset('assets/loading.gif', scale: 4.5),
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

                          await smHomePro.fetchTodayDeliveriesCount(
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

                // Consumer<MainProvider>(
                //   builder: (context, provider, child) {
                //     return CircularPercentIndicator(
                //       radius: 100,
                //       lineWidth: 30,
                //       animation: true,
                //       arcType: ArcType.HALF,
                //       percent: provider.currentPercent, // Bind percentage here
                //       arcBackgroundColor: Colors.grey.withOpacity(0.3),
                //       startAngle: 270,
                //       circularStrokeCap: CircularStrokeCap.square,
                //       progressColor: Theme.of(context).primaryColor,
                //     );
                //   },
                // ),

                // Consumer<SalesManagerHomeScreenProvider>(builder: (context58, mainPro, _) {
                //   return Container(
                //     width: width,
                //     padding: const EdgeInsets.all(16),
                //     decoration: BoxDecoration(
                //       color: blue3F9D,
                //       image: const DecorationImage(
                //           image:
                //               AssetImage("assets/images/sales_percentage_bg.png"),
                //           fit: BoxFit.cover),
                //       borderRadius: BorderRadius.circular(16),
                //     ),
                //     child: Column(
                //       mainAxisSize: MainAxisSize.min,
                //       children: [
                //         // Header
                //         InkWell(
                //           onTap: () {
                //             DateTime? day =mainPro.selectedDateForHome;
                //             DateTime firstDate = DateTime(day!.year, day.month, day.day);
                //             DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                //              // mainPro.fetchTodayDeliveriesCount(regionId,firstDate,endDate);
                //             mainPro.fetchTodayDeliveriesCountProgress(regionId,firstDate,endDate);
                //             callNext( SalesManagerRouteScreen(addedById: addedById,addedByName: addedByName,addedByPhone: addedByPhone,addedRegion: addedRegion, addedRegionId: regionId,), context);
                //           },
                //           child: SizedBox(
                //             // height: height / 8,
                //             child: Row(
                //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //               crossAxisAlignment: CrossAxisAlignment.start,
                //               children: [
                //                 SizedBox(
                //                   width: width / 4.7,
                //                   child: RichText(
                //                       text: TextSpan(children: [
                //                     TextSpan(
                //                         text: "Today's \n",
                //                         style: GoogleFonts.inter(
                //                           color: whiteFFFF,
                //                           fontWeight: FontWeight.w400,
                //                           fontSize: 14,
                //                         )),
                //                     TextSpan(
                //                         text: "Deliveries",
                //                         style: GoogleFonts.inter(
                //                           color: whiteFFFF,
                //                           fontWeight: FontWeight.w700,
                //                           fontSize: 14,
                //                         )),
                //                   ])),
                //                 ),
                //                 Consumer<SalesManagerHomeScreenProvider>(
                //                     builder: (context58,smMainPro,child) {
                //                     return SizedBox(
                //                       width: width / 2.6,
                //                       height: 100,
                //                       child: Stack(
                //                         alignment: Alignment.bottomCenter,
                //                         children: [
                //                           CustomPaint(
                //                             size: const Size(250, 150),
                //                             painter: GaugePainter(smMainPro.smCurrentPercent), // 18% progress
                //                           ),
                //                           Text(
                //                             "${smMainPro.smCurrentPercent.toStringAsFixed(0)}%", // Dynamic percentage text
                //                             style: GoogleFonts.inter(
                //                               color: Colors.white,
                //                               fontSize: 25,
                //                               fontWeight: FontWeight.w700,
                //                             ),
                //                           ),
                //                         ],
                //                       ),
                //                     );
                //                   }
                //                 ),
                //                 Consumer<SalesManagerHomeScreenProvider>(
                //                     builder: (context44, smMainPro, _) {
                //                       DateTime displayDate = smMainPro.selectedDateForHome ?? DateTime.now();
                //                     return SizedBox(
                //                       width: width / 4.6,
                //                       child: RichText(
                //                           text: TextSpan(children: [
                //                         TextSpan(
                //                             text: "${outputDateFormat1.format(smMainPro.selectedDateForHome!)}\n",
                //                             style: GoogleFonts.inter(
                //                               color: whiteFFFF,
                //                               fontWeight: FontWeight.w400,
                //                               fontSize: 13,
                //                             )),
                //                         TextSpan(
                //                             text: weekdayFormat.format(displayDate),
                //                             style: GoogleFonts.inter(
                //                               color: whiteFFFF,
                //                               fontWeight: FontWeight.w700,
                //                               fontSize: 13,
                //                             )),
                //                       ])),
                //                     );
                //                   }
                //                 ),
                //               ],
                //             ),
                //           ),
                //         ), // Gauge
                //         const SizedBox(height: 5),
                //         SizedBox(
                //           width: width / 2.1,
                //           child: const Divider(
                //             color: whiteF7F7,
                //             height: 1,
                //           ),
                //         ),
                //         const SizedBox(height: 16),
                //         Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceAround,
                //           children: [
                //             Flexible(
                //               flex: 1,
                //               child: Row(
                //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //                 children: [
                //                   // icons
                //                   Column(
                //                     mainAxisAlignment: MainAxisAlignment.end,
                //                     children: [
                //                       const SizedBox(height: 19),
                //                       Image.asset("assets/images/user-group.png", scale: 4.2),
                //                       const SizedBox(height: 5),
                //                       Image.asset("assets/images/water-gallon.png", scale: 4.2),
                //                     ],
                //                   ),
                //                   StatsColumn(
                //                     label: 'Total',
                //                     first: (p) => p.totalCustomersCount,
                //                     second: (p) => p.totalBottlesCount.toInt(),
                //                   ),
                //                 ],
                //               ),
                //             ),
                //             Flexible(
                //               flex: 1,
                //               child: StatsColumn(
                //                 label: 'Completed',
                //                 first: (p) => p.completedCustomersCount,
                //                 second: (p) => p.totalCompletedBottlesCount.toInt(),
                //               ),
                //             ),
                //             Flexible(
                //               flex: 1,
                //               child: StatsColumn(
                //                 label: 'Pending',
                //                 first: (p) =>
                //                 p.totalCustomersCount - (p.completedCustomersCount+p.cancelledCustomersCount),
                //                 second: (p) =>
                //                     (p.totalBottlesCount - (p.totalCompletedBottlesCount+p.totalCancelledBottlesCount)).toInt(),
                //               ),
                //             ),
                //             Flexible(
                //               flex: 1,
                //               child: StatsColumn(
                //                 label: 'Cancelled',
                //                 first: (p) =>
                //                 p.cancelledCustomersCount,
                //                 second: (p) =>p.totalCancelledBottlesCount.toInt(),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ],
                //     ),
                //   );
                // }),
                //
                // const SizedBox(height: 16),
                // Align(
                //   alignment: Alignment.centerLeft,
                //   child: Text("Today's Overview",
                //       style: GoogleFonts.inter(
                //         color: black1111,
                //         fontWeight: FontWeight.w500,
                //         fontSize: 14,
                //       )),
                // ),
                //
                // const SizedBox(
                //   height: 16,
                // ),
                //
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   children: [
                //     SizedBox(
                //       child: Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //         children: [
                //           Container(
                //             height: 12,
                //             width: 12,
                //             decoration: BoxDecoration(
                //                 shape: BoxShape.circle,
                //                 color: blueDBF3,
                //                 border: Border.all(
                //                     color: black0000.withOpacity(0.04),
                //                     width: 1)),
                //           ),
                //           const SizedBox(
                //             width: 3,
                //           ),
                //           Text("Total",
                //               style: GoogleFonts.inter(
                //                 color: grey5454,
                //                 fontWeight: FontWeight.w500,
                //                 fontSize: 12,
                //               ))
                //         ],
                //       ),
                //     ),
                //     const SizedBox(
                //       width: 10,
                //     ),
                //     SizedBox(
                //       child: Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //         children: [
                //           Container(
                //             height: 12,
                //             width: 12,
                //             decoration: const BoxDecoration(
                //               shape: BoxShape.circle,
                //               color: green34C7,
                //             ),
                //           ),
                //           const SizedBox(
                //             width: 3,
                //           ),
                //           Text("Delivered",
                //               style: GoogleFonts.inter(
                //                 color: grey5454,
                //                 fontWeight: FontWeight.w500,
                //                 fontSize: 12,
                //               ))
                //         ],
                //       ),
                //     ),
                //     const SizedBox(
                //       width: 10,
                //     ),
                //     SizedBox(
                //       child: Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //         children: [
                //           Container(
                //             height: 12,
                //             width: 12,
                //             decoration: const BoxDecoration(
                //               shape: BoxShape.circle,
                //               color: blue32AD,
                //             ),
                //           ),
                //           const SizedBox(
                //             width: 3,
                //           ),
                //           Text("Pending",
                //               style: GoogleFonts.inter(
                //                 color: grey5454,
                //                 fontWeight: FontWeight.w500,
                //                 fontSize: 12,
                //               ))
                //         ],
                //       ),
                //     ),
                //     const SizedBox(
                //       width: 10,
                //     ),
                //     SizedBox(
                //       child: Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //         children: [
                //           Container(
                //             height: 12,
                //             width: 12,
                //             decoration: BoxDecoration(
                //               shape: BoxShape.circle,
                //               color: Colors.red[400],
                //             ),
                //           ),
                //           const SizedBox(
                //             width: 3,
                //           ),
                //           Text("Cancelled",
                //               style: GoogleFonts.inter(
                //                 color: grey5454,
                //                 fontWeight: FontWeight.w500,
                //                 fontSize: 12,
                //               ))
                //         ],
                //       ),
                //     ),
                //   ],
                // ),
                //
                //  const SizedBox(
                //   height: 12,
                // ),
                // Consumer<SalesManagerHomeScreenProvider>(
                //     builder: (context58, provider, child) {
                //     return Container(
                //       width: width,
                //       padding: const EdgeInsets.symmetric(
                //           horizontal: 8, vertical: 10),
                //       decoration: BoxDecoration(
                //           borderRadius: BorderRadius.circular(6),
                //           color: whiteFFFF),
                //       child: Row(
                //         children: [
                //           SizedBox(
                //             width: 53,
                //             child: Column(
                //               children: [
                //                 Image.asset(
                //                   color:blue2C3F,
                //                   "assets/images/buildings.png", scale:3.9,),
                //                 const SizedBox(height: 3,),
                //                 Text('Building',
                //                   style: GoogleFonts.inter(
                //                     color: grey5454,
                //                     fontWeight: FontWeight.w500,
                //                     fontSize: 7.34,
                //                   ),
                //                   maxLines: 1,
                //                 ),
                //               ],
                //             )
                //             ,
                //           ),
                //           const SizedBox(
                //             width: 10,
                //           ),
                //
                //           SizedBox(
                //             width: MediaQuery.of(context).size.width * .56,
                //             height: 33,
                //             child: SfCartesianChart(
                //               margin: EdgeInsets.zero,
                //                 plotAreaBorderWidth: 0,
                //                 primaryXAxis: const CategoryAxis(isVisible: false),
                //                 primaryYAxis: const NumericAxis(isVisible: false, maximum: 100),
                //                 series: <CartesianSeries>[
                //                   StackedBar100Series<ChartData, String>(
                //                     color: green34C7,
                //                     borderRadius: const BorderRadius.horizontal(left: Radius.circular(4)),
                //                     dataSource: provider.buildingOverView,
                //                     xValueMapper: (ChartData data, _) => '',
                //                     yValueMapper: (ChartData data, _) =>
                //                     data.delivered == 0 ? null : data.delivered,   // null hides the segment & label
                //                     dataLabelSettings: DataLabelSettings(
                //                       isVisible: provider.totalDeliveredBuilding!=0,
                //                       labelPosition: ChartDataLabelPosition.outside,
                //                       textStyle: GoogleFonts.inter(
                //                         color: whiteFFFF,
                //                         fontWeight: FontWeight.w600,
                //                         fontSize: 10,
                //                       ),
                //                     ),
                //                   ),
                //                   StackedBar100Series<ChartData, String>(
                //                     color: blue32AD,
                //                     borderRadius:  BorderRadius.horizontal(right: const Radius.circular(4),left: Radius.circular(
                //                         provider.totalDeliveredBuilding!=0?0:4)),
                //                     dataSource: provider.buildingOverView,
                //                     xValueMapper: (ChartData data, _) => '',
                //                     yValueMapper: (ChartData data, _) =>
                //                     data.pending == 0 ? null : data.pending,
                //                     dataLabelSettings: DataLabelSettings(
                //                       showZeroValue: false,
                //                       isVisible: provider.totalPendingBuilding!=0,
                //                       labelPosition: ChartDataLabelPosition.outside,
                //                       textStyle: GoogleFonts.inter(
                //                         color: whiteFFFF,
                //                         fontWeight: FontWeight.w600,
                //                         fontSize: 10,
                //                       ),
                //                     ),
                //                   ),
                //
                //                 ]
                //             ),
                //           ),
                //
                //           const SizedBox(
                //             width: 5,
                //           ),
                //           Container(
                //             padding: const EdgeInsets.symmetric(
                //                 horizontal: 8, vertical: 5),
                //             decoration: BoxDecoration(
                //                 borderRadius: BorderRadius.circular(5),
                //                 color: blueDBF3),
                //             child: Text(provider.totalBuildings.toString(),
                //                 style: GoogleFonts.inter(
                //                   color: black1111,
                //                   fontWeight: FontWeight.w500,
                //                   fontSize: 12,
                //                 )),
                //           )
                //         ],
                //       ),
                //     );
                //   }
                // ),
                // Consumer<SalesManagerHomeScreenProvider>(
                //   builder: (context15, provider, _) {
                //     if (provider.pendingProgressItems.isEmpty ||
                //         provider.cancelledProgressItems.isEmpty ||
                //         provider.deliveredProgressItems.isEmpty) {
                //       return Image.asset('assets/loading.gif', scale: 4.5);
                //     }
                //
                //     return ListView.separated(
                //       separatorBuilder: (_, __) => const SizedBox(height: 10),
                //       itemCount: productType.length,
                //       shrinkWrap: true,
                //       physics: const NeverScrollableScrollPhysics(),
                //       itemBuilder: (_, index) {
                //         if (provider.totalProgressItems[index] <= 0.0) {
                //           return const SizedBox.shrink();
                //         }
                //
                //         // 1. Build the single data item this row needs
                //         final chartData = [
                //           ChartData(
                //             delivered: provider.deliveredProgressItems[index],
                //             cancelled: provider.cancelledProgressItems[index],
                //             pending:   provider.pendingProgressItems[index],
                //           ),
                //         ];
                //
                //         final currentDelivered = provider.deliveredProgressItems[index];
                //         final currentCancelled = provider.cancelledProgressItems[index];
                //         final currentPending = provider.pendingProgressItems[index];
                //
                //         // Check which segments exist for this specific row
                //         bool hasDelivered = currentDelivered > 0;
                //         bool hasCancelled = currentCancelled > 0;
                //         bool hasPending = currentPending > 0;
                //
                //         // Determine if only one segment exists
                //         bool onlyDelivered = hasDelivered && !hasCancelled && !hasPending;
                //         bool onlyCancelled = !hasDelivered && hasCancelled && !hasPending;
                //         bool onlyPending = !hasDelivered && !hasCancelled && hasPending;
                //
                //         // print("chartData  ${chartData[index].delivered} ${chartData[index].cancelled} ${chartData[index].pending}");
                //         return Container(
                //           width: width,
                //           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                //           decoration: BoxDecoration(
                //             borderRadius: BorderRadius.circular(6),
                //             color: whiteFFFF,
                //           ),
                //           child: Row(
                //             children: [
                //               // icon + label column
                //               SizedBox(
                //                 width: 50,
                //                 child: Column(
                //                   children: [
                //                     Image.asset(listItems[index], scale: 3.9, color: blue2C3F),
                //                     const SizedBox(height: 3),
                //                     Text(
                //                       productType[index],
                //                       style: GoogleFonts.inter(
                //                         color: grey5454,
                //                         fontWeight: FontWeight.w500,
                //                         fontSize: 7.34,
                //                       ),
                //                       maxLines: 1,
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //               const SizedBox(width: 10),
                //
                //               // 2. Stacked bar (three segments)
                //               SizedBox(
                //                 width: MediaQuery.of(context).size.width * 0.54,
                //                 height: 36,
                //                 child: SfCartesianChart(
                //                   margin: EdgeInsets.zero,
                //                   plotAreaBorderWidth: 0,
                //                   primaryXAxis: const CategoryAxis(isVisible: false,),
                //                   primaryYAxis: const NumericAxis(isVisible: false,maximum: 100,),
                //                   series: <CartesianSeries>[
                //                     // delivered
                //                     StackedBar100Series<ChartData, String>(
                //                       dataSource: chartData,
                //                     // width: 0.8,
                //                     xValueMapper: (ChartData d, _) => '',
                //                       yValueMapper: (ChartData d, _) => d.delivered,
                //                       pointColorMapper: (_, __) => green34C7,
                //                       borderRadius: onlyDelivered
                //                           ? BorderRadius.circular(4)  // All corners when only delivered
                //                           : const BorderRadius.horizontal(left: Radius.circular(4)), // Left only when mixed
                //                       dataLabelSettings: DataLabelSettings(
                //                         isVisible: true,
                //                         showZeroValue: false,
                //                         labelPosition: ChartDataLabelPosition.outside,   // ← outside
                //                         labelAlignment: ChartDataLabelAlignment.middle,
                //                         textStyle: GoogleFonts.inter(
                //                           color: whiteFFFF,
                //                           fontWeight: FontWeight.w600,
                //                           fontSize: 8,
                //                         ),
                //                       ),
                //                     ),
                //                     // cancelled
                //                     StackedBar100Series<ChartData, String>(
                //                       dataSource: chartData,
                //                       xValueMapper: (ChartData d, _) => '',
                //                       yValueMapper: (ChartData d, _) => d.cancelled,
                //                       pointColorMapper: (_, __) => Colors.red.shade400,
                //                       borderRadius: onlyCancelled
                //                           ? BorderRadius.circular(4)  // All corners when only cancelled
                //                           : BorderRadius.zero,
                //                       dataLabelSettings: DataLabelSettings(
                //                         isVisible: true,
                //                         showZeroValue: false,
                //
                //                         labelPosition: ChartDataLabelPosition.outside,   // ← outside
                //                         labelAlignment: ChartDataLabelAlignment.middle,
                //                         textStyle: GoogleFonts.inter(
                //                           color: whiteFFFF,
                //                           fontWeight: FontWeight.w600,
                //                           fontSize: 8,
                //                         ),
                //
                //                       ),
                //                     ),
                //                     // pending
                //                     StackedBar100Series<ChartData, String>(
                //                       dataSource: chartData,
                //                       xValueMapper: (ChartData d, _) => '',
                //                       yValueMapper: (ChartData d, _) => d.pending,
                //                       pointColorMapper: (_, __) => blue32AD,
                //                       borderRadius: onlyPending
                //                           ? BorderRadius.circular(4)  // All corners when only pending
                //                           : const BorderRadius.horizontal(right: Radius.circular(4)), // Right only when mixed
                //                       dataLabelSettings: DataLabelSettings(
                //                         isVisible: true,
                //                         showZeroValue: false,
                //                         labelPosition: ChartDataLabelPosition.outside,   // ← outside
                //                         labelAlignment: ChartDataLabelAlignment.middle,
                //                         textStyle: GoogleFonts.inter(
                //                           color: whiteFFFF,
                //                           fontWeight: FontWeight.w600,
                //                           fontSize: 8,
                //                         ),
                //                       ),
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //
                //               const SizedBox(width: 5),
                //               Container(
                //                 padding:
                //                 const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                //                 decoration: BoxDecoration(
                //                   borderRadius: BorderRadius.circular(5),
                //                   color: blueDBF3,
                //                 ),
                //                 child: Text(
                //                   provider.totalProgressItems[index].toString(),
                //                   style: GoogleFonts.inter(
                //                     color: black1111,
                //                     fontWeight: FontWeight.w500,
                //                     fontSize: 12,
                //                   ),
                //                 ),
                //               ),
                //             ],
                //           ),
                //         );
                //       },
                //     );
                //   },
                // ),
                //
                // const SizedBox(
                //   height: 16,
                // ),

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
                              SharedPreferences prefs = await SharedPreferences.getInstance();
                              List<String> routeNo = prefs.getStringList('routeNo') ?? [];

                              value.setRouteForAssignedToMeCategory("Pending");
                              if (routeNo.isNotEmpty) {
                                sPro.fetchCustomerTask(addedById, routeNo.first);
                              } else {
                                sPro.fetchCustomerTask(addedById, "");
                              }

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
                            salesManagerPro.getSalesManagerRoutesAndExecutives(regionId);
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
                            callNext(const DiscountPriceScreen(), context);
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
