
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/widgets/CustomCustomersTabBar.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/salesExecutiveListForAssignCancelDSRScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/containerWidgets/circular_indicator_widget.dart';
import '../../../../Widgets/customerCardWidget.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
import 'package:riviere/Providers/MainProvider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../../../../Constants/myColors.dart';
import '../../../SalesManager/controllers/Route_Controllers.dart';
import '../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../SalesManager/modalClass/deliveryOrdelModel.dart';
import '../../../SalesManager/views/homeScreen.dart/home_screen.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';



class SalesOverviewBM extends StatelessWidget {
  String addedRegion;
  SalesOverviewBM({super.key, required this.addedRegion,});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RouteProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Today Sales Overview',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
          child: Consumer2< SalesManagerMainProvider,SalesManagerHomeScreenProvider>(
              builder: (context55,  managerPro,homePro, _) {
                List<String> productType = [
                  'Customers',
                  'Bottles',
                  'PhoneOrders',
                  // 'PetBottles'
                ];
                List<String> listItems = [
                  "assets/images/user-group.png",
                  "assets/images/waterbottle.png",
                  "assets/images/orderbox.png",
                  // "assets/images/petBottle.png"
                ];
                final ScrollController pageScrollController = ScrollController();
                final ScrollController calendarScrollController = ScrollController();
                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    sizedBoxHT15,

                    Container(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.1),
                              spreadRadius: 0,
                              blurRadius: 2,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                        child:  buildHorizontalCalendar(
                          context: context,
                          staffRegion: addedRegion,
                          selectedDate: managerPro.homeSelectedDate,
                          currentMonth: managerPro.homeCurrentMonth,
                          scrollController: calendarScrollController,
                          onMonthChanged: (DateTime newMonth) {
                            managerPro.setCurrentMonth(newMonth);
                            managerPro.setCurrentDate(DateTime(newMonth.year, newMonth.month, 1));


                          },
                          onDateSelected: (DateTime date) async {
                            // 1. Open the loading overlay
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => Center(
                                child:CircularProgressIndicator(),
                              ),
                            );

                            managerPro.setCurrentDate(date);
                            managerPro.filterSalesExecutiveByDate(date);
                            homePro.updateSelectedDate(date);
                            final first = DateTime(date.year, date.month, date.day);
                            final last  = first.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                            await homePro.fetchTodayDeliveriesCountBM(addedRegion, first, last);
                            // await homePro.fetchAllTabsCount(addedById,addedRegion,first, last);
                            // managerPro.productWiseSalesTotalAmount(regionId, first, last);
                            // managerPro.fetchProductSalesReportForSm(regionId: addedRegion, regionName: addedRegion, startDate: first, endDate: last);
                            // managerPro.finalTotalProductSales(addedRegion,addedRegion,first,last);
                            // 3. Close the overlay
                            if (context.mounted) Navigator.of(context).pop();
                          },
                        )
                    ),
                    sizedBoxHT15,
                    Consumer<SalesManagerHomeScreenProvider>(builder: (context58, mainPro, _) {
                      return Container(
                        width: width,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: blue3F9D,
                          image: const DecorationImage(
                              image:
                              AssetImage("assets/images/sales_percentage_bg.png"),
                              fit: BoxFit.cover),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Headere
                            const SizedBox(height: 5),
                            SizedBox(
                              width: width / 2.1,
                              child: const Divider(
                                color: whiteF7F7,
                                height: 1,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Flexible(
                                  flex: 1,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      // icons
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          const SizedBox(height: 19),
                                          Image.asset("assets/images/user-group.png", scale: 4.2),
                                          const SizedBox(height: 5),
                                          Image.asset("assets/images/water-gallon.png", scale: 4.2),
                                        ],
                                      ),
                                      StatsColumn(
                                        label: 'Total',
                                        first: (p) => p.totalCustomersCount,
                                        second: (p) => p.totalBottlesCount.toInt(),
                                      ),
                                    ],
                                  ),
                                ),
                                Flexible(
                                  flex: 1,
                                  child: StatsColumn(
                                    label: 'Completed',
                                    first: (p) => p.completedCustomersCount,
                                    second: (p) => p.totalCompletedBottlesCount.toInt(),
                                  ),
                                ),
                                Flexible(
                                  flex: 1,
                                  child: StatsColumn(
                                    label: 'Pending',
                                    first: (p) =>
                                    p.totalCustomersCount - (p.completedCustomersCount+p.cancelledCustomersCount),
                                    second: (p) =>
                                        (p.totalBottlesCount - (p.totalCompletedBottlesCount+p.totalCancelledBottlesCount)).toInt(),
                                  ),
                                ),
                                Flexible(
                                  flex: 1,
                                  child: StatsColumn(
                                    label: 'Cancelled',
                                    first: (p) =>
                                    p.cancelledCustomersCount,
                                    second: (p) =>p.totalCancelledBottlesCount.toInt(),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),

                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Today's Overview",
                          style: GoogleFonts.inter(
                            color: black1111,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          )),
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: blueDBF3,
                                    border: Border.all(
                                        color: black0000.withOpacity(0.04),
                                        width: 1)),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Total",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: green34C7,
                                ),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Delivered",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: blue32AD,
                                ),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Pending",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        SizedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 12,
                                width: 12,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.red[400],
                                ),
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text("Cancelled",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ))
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 12,
                    ),
                    Consumer<SalesManagerHomeScreenProvider>(
                        builder: (context58, provider, child) {
                          return Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 10),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: whiteFFFF),
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 53,
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        color:blue2C3F,
                                        "assets/images/buildings.png", scale:3.9,),
                                      const SizedBox(height: 3,),
                                      Text('Building',
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 7.34,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ],
                                  )
                                  ,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),

                                SizedBox(
                                  width: MediaQuery.of(context).size.width * .56,
                                  height: 33,
                                  child: SfCartesianChart(
                                      margin: EdgeInsets.zero,
                                      plotAreaBorderWidth: 0,
                                      primaryXAxis: const CategoryAxis(isVisible: false),
                                      primaryYAxis: const NumericAxis(isVisible: false, maximum: 100),
                                      series: <CartesianSeries>[
                                        StackedBar100Series<ChartData, String>(
                                          color: green34C7,
                                          borderRadius: const BorderRadius.horizontal(left: Radius.circular(4)),
                                          dataSource: provider.buildingOverView,
                                          xValueMapper: (ChartData data, _) => '',
                                          yValueMapper: (ChartData data, _) =>
                                          data.delivered == 0 ? null : data.delivered,   // null hides the segment & label
                                          dataLabelSettings: DataLabelSettings(
                                            isVisible: provider.totalDeliveredBuilding!=0,
                                            labelPosition: ChartDataLabelPosition.outside,
                                            textStyle: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                        StackedBar100Series<ChartData, String>(
                                          color: blue32AD,
                                          borderRadius:  BorderRadius.horizontal(right: const Radius.circular(4),left: Radius.circular(
                                              provider.totalDeliveredBuilding!=0?0:4)),
                                          dataSource: provider.buildingOverView,
                                          xValueMapper: (ChartData data, _) => '',
                                          yValueMapper: (ChartData data, _) =>
                                          data.pending == 0 ? null : data.pending,
                                          dataLabelSettings: DataLabelSettings(
                                            showZeroValue: false,
                                            isVisible: provider.totalPendingBuilding!=0,
                                            labelPosition: ChartDataLabelPosition.outside,
                                            textStyle: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),

                                      ]
                                  ),
                                ),

                                const SizedBox(
                                  width: 5,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 5),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: blueDBF3),
                                  child: Text(provider.totalBuildings.toString(),
                                      style: GoogleFonts.inter(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      )),
                                )
                              ],
                            ),
                          );
                        }
                    ),
                    sizedBoxHT10,
                    Consumer<SalesManagerHomeScreenProvider>(
                      builder: (context15, provider, _) {
                        if (provider.pendingProgressItems.isEmpty ||
                            provider.cancelledProgressItems.isEmpty ||
                            provider.deliveredProgressItems.isEmpty) {
                          return Image.asset('assets/loading.gif', scale: 4.5);
                        }

                        return ListView.separated(
                          separatorBuilder: (_, __) => const SizedBox(height: 10),
                          itemCount: productType.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (_, index) {
                            if (provider.totalProgressItems[index] <= 0.0) {
                              return const SizedBox.shrink();
                            }

                            // 1. Build the single data item this row needs
                            final chartData = [
                              ChartData(
                                delivered: provider.deliveredProgressItems[index],
                                cancelled: provider.cancelledProgressItems[index],
                                pending:   provider.pendingProgressItems[index],
                              ),
                            ];

                            final currentDelivered = provider.deliveredProgressItems[index];
                            final currentCancelled = provider.cancelledProgressItems[index];
                            final currentPending = provider.pendingProgressItems[index];

                            // Check which segments exist for this specific row
                            bool hasDelivered = currentDelivered > 0;
                            bool hasCancelled = currentCancelled > 0;
                            bool hasPending = currentPending > 0;

                            // Determine if only one segment exists
                            bool onlyDelivered = hasDelivered && !hasCancelled && !hasPending;
                            bool onlyCancelled = !hasDelivered && hasCancelled && !hasPending;
                            bool onlyPending = !hasDelivered && !hasCancelled && hasPending;

                            // print("chartData  ${chartData[index].delivered} ${chartData[index].cancelled} ${chartData[index].pending}");
                            return Container(
                              width: width,
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                children: [
                                  // icon + label column
                                  SizedBox(
                                    width: 50,
                                    child: Column(
                                      children: [
                                        Image.asset(listItems[index], scale: 3.9, color: blue2C3F),
                                        const SizedBox(height: 3),
                                        Text(
                                          productType[index],
                                          style: GoogleFonts.inter(
                                            color: grey5454,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 7.34,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 10),

                                  // 2. Stacked bar (three segments)
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width * 0.54,
                                    height: 36,
                                    child: SfCartesianChart(
                                      margin: EdgeInsets.zero,
                                      plotAreaBorderWidth: 0,
                                      primaryXAxis: const CategoryAxis(isVisible: false,),
                                      primaryYAxis: const NumericAxis(isVisible: false,maximum: 100,),
                                      series: <CartesianSeries>[
                                        // delivered
                                        StackedBar100Series<ChartData, String>(
                                          dataSource: chartData,
                                          // width: 0.8,
                                          xValueMapper: (ChartData d, _) => '',
                                          yValueMapper: (ChartData d, _) => d.delivered,
                                          pointColorMapper: (_, __) => green34C7,
                                          borderRadius: onlyDelivered
                                              ? BorderRadius.circular(4)  // All corners when only delivered
                                              : const BorderRadius.horizontal(left: Radius.circular(4)), // Left only when mixed
                                          dataLabelSettings: DataLabelSettings(
                                            isVisible: true,
                                            showZeroValue: false,
                                            labelPosition: ChartDataLabelPosition.outside,   // ← outside
                                            labelAlignment: ChartDataLabelAlignment.middle,
                                            textStyle: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 8,
                                            ),
                                          ),
                                        ),
                                        // cancelled
                                        StackedBar100Series<ChartData, String>(
                                          dataSource: chartData,
                                          xValueMapper: (ChartData d, _) => '',
                                          yValueMapper: (ChartData d, _) => d.cancelled,
                                          pointColorMapper: (_, __) => Colors.red.shade400,
                                          borderRadius: onlyCancelled
                                              ? BorderRadius.circular(4)  // All corners when only cancelled
                                              : BorderRadius.zero,
                                          dataLabelSettings: DataLabelSettings(
                                            isVisible: true,
                                            showZeroValue: false,

                                            labelPosition: ChartDataLabelPosition.outside,   // ← outside
                                            labelAlignment: ChartDataLabelAlignment.middle,
                                            textStyle: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 8,
                                            ),

                                          ),
                                        ),
                                        // pending
                                        StackedBar100Series<ChartData, String>(
                                          dataSource: chartData,
                                          xValueMapper: (ChartData d, _) => '',
                                          yValueMapper: (ChartData d, _) => d.pending,
                                          pointColorMapper: (_, __) => blue32AD,
                                          borderRadius: onlyPending
                                              ? BorderRadius.circular(4)  // All corners when only pending
                                              : const BorderRadius.horizontal(right: Radius.circular(4)), // Right only when mixed
                                          dataLabelSettings: DataLabelSettings(
                                            isVisible: true,
                                            showZeroValue: false,
                                            labelPosition: ChartDataLabelPosition.outside,   // ← outside
                                            labelAlignment: ChartDataLabelAlignment.middle,
                                            textStyle: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 8,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(width: 5),
                                  Container(
                                    padding:
                                    const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: blueDBF3,
                                    ),
                                    child: Text(
                                      provider.totalProgressItems[index].toString(),
                                      style: GoogleFonts.inter(
                                        color: black1111,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),


                  ],
                );
              }),
        ),
      ),
    );
  }

}


