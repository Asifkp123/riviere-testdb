import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/route_details_screen.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';

class SalesManagerRouteScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
  String addedRegionId;
   SalesManagerRouteScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion,required this.addedRegionId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Route",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Consumer<SalesManagerHomeScreenProvider>(
                  builder: (context, provider, _) {
                  return Container(
                    height: height / 17,
                    width: width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: TextFormField(
                      onChanged: (value){
                        provider.searchRouteProgressBars(value);
                      },
                      cursorColor: grey9B9B,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(
                          Icons.search,
                          color: grey5454,
                          size: 24,
                        ),
                        contentPadding: EdgeInsets.only(bottom: 10, left: 10),
                        hintText: "Search Route",
                        hintStyle: GoogleFonts.inter(
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: grey9B9B,
                        ),
                        labelStyle: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: grey5454,
                          ),
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  );
                }
              ),
              SizedBox(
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
                        SizedBox(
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
                  SizedBox(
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
                            color: green34C7,
                          ),
                        ),
                        SizedBox(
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
                  SizedBox(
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
                            color: blue32AD,
                          ),
                        ),
                        SizedBox(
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
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: redFF3B30,
                          ),
                        ),
                        SizedBox(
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
          Consumer2<SalesManagerHomeScreenProvider,SalesManagerMainProvider>(
            builder: (context15, provider,smPro, _) {
              return  provider.isRouteProgressLoading?SizedBox(
                height: height / 2,
                child:  Center(
                  child:  Image.asset('assets/loading.gif', scale: 4.5)
                ),
              ):
                provider.filteredrouteProgressBarsCount.isNotEmpty?
               ListView.separated(
                 separatorBuilder: (BuildContext context1, int index) {
                   return const SizedBox(height: 10);
                 },
                 itemCount: provider.filteredrouteProgressBarsCount.length,
                 shrinkWrap: true,
                 physics: const NeverScrollableScrollPhysics(),
                 itemBuilder: (context, index) {

                   final progressBarItem = provider.filteredrouteProgressBarsCount[index];
                   final data = <_RouteStatus>[
                     _RouteStatus(
                       delivered: progressBarItem.deliveredCount.toDouble(),
                       cancelled: progressBarItem.cancelledCount.toDouble(),
                       pending:   progressBarItem.pendingCount.toDouble(),
                     ),
                   ];
                   return InkWell(
                     onTap: () {
                       DateTime day = DateTime.now();
                       DateTime firstDate = DateTime(day.year, day.month, day.day);
                       DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                       final today = DateFormat('EEEE').format(day);
                       smPro.getBuildingsAndFloorsByRoute(progressBarItem.routeNumber,today);
                       smPro.getExecutivesForRoute(progressBarItem.routeNumber);
                       smPro.salesMenForRouteSelect(progressBarItem.routeNumber);
                       smPro.driverForRouteSelect(progressBarItem.routeNumber);
                       // smPro.getBuildingSettings(progressBarItem.routeNumber);
                       smPro.fetchTodayDeliveriesCount(addedRegionId,progressBarItem.routeNumber, firstDate, endDate);
                       smPro.getSalesmen(progressBarItem.routeNumber);
                       print("Route Number: ${progressBarItem.routeNumber}");
                       provider.fetchServiceAgreementsForSalesMan(DateTime.now(),'salesman',progressBarItem.routeNumber,);
                       // smPro.getSalesmen(progressBarItem.routeI);
                       callNext(
                         RouteDetailsScreen(
                           addedById: addedById,
                           addedByName: addedByName,
                           addedByPhone: addedByPhone,
                           addedRegion: addedRegion,
                           routeNumber: progressBarItem.routeNumber,
                           regionId: '',
                         ),
                         context,
                       );
                     },
                     child: Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         // Progress Bar for each item
                         Container(
                           width: width,
                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                           decoration: BoxDecoration(
                             borderRadius: BorderRadius.circular(6),
                             color: whiteFFFF,
                           ),
                           child: Row(
                             children: [
                               Container(
                                 padding: EdgeInsets.all(5),
                                 decoration: BoxDecoration(
                                   color: blue008E.withOpacity(0.15),
                                   shape: BoxShape.circle,
                                 ),
                                 child: Image.asset(
                                   "assets/images/routeimg.png",
                                   scale: 4,
                                 ),
                               ),
                               SizedBox(width: 5),
                               SizedBox(
                                 width: 70,
                                 child: Text(
                                   progressBarItem.routeNumber,
                                   style: GoogleFonts.inter(
                                     color: black1111,
                                     fontWeight: FontWeight.w500,
                                     fontSize: 12,
                                   ),
                                 ),
                               ),
                               SizedBox(width: 5),
                               Expanded(
                                 child:SizedBox(
                                   height: 40,
                                   // width: width / 1.5,                // keep the same width you used before
                                   child: SfCartesianChart(
                                     margin: EdgeInsets.zero,
                                     plotAreaBorderWidth: 0,
                                     primaryXAxis: CategoryAxis(isVisible: false),
                                     primaryYAxis: NumericAxis(isVisible: false, maximum: 100),
                                     series: <CartesianSeries<dynamic, dynamic>>[
                                       StackedBar100Series<_RouteStatus, String>(
                                         dataSource: data,
                                         xValueMapper: (_RouteStatus d, _) => '',
                                         yValueMapper: (_RouteStatus d, _) => d.delivered,
                                         pointColorMapper: (_, __) => green34C7,
                                         borderRadius: BorderRadius.horizontal(
                                           left: const Radius.circular(4),
                                           right: (progressBarItem.cancelledCount == 0 &&
                                               progressBarItem.pendingCount == 0)
                                               ? const Radius.circular(4)
                                               : Radius.zero,
                                         ),
                                         dataLabelSettings: DataLabelSettings(
                                           isVisible: true,
                                           showZeroValue: false,
                                           labelPosition: ChartDataLabelPosition.inside,
                                           textStyle: GoogleFonts.inter(
                                             color: whiteFFFF,
                                             fontWeight: FontWeight.w600,
                                             fontSize: 12,
                                           ),
                                         ),
                                       ),
                                       StackedBar100Series<_RouteStatus, String>(
                                         dataSource: data,
                                         xValueMapper: (_RouteStatus d, _) => '',
                                         yValueMapper: (_RouteStatus d, _) => d.cancelled,
                                         pointColorMapper: (_, __) => redFF3B30,
                                         borderRadius: BorderRadius.zero,
                                         dataLabelSettings: DataLabelSettings(
                                           isVisible: true,
                                           showZeroValue: false,
                                           labelPosition: ChartDataLabelPosition.inside,
                                           textStyle: GoogleFonts.inter(
                                             color: whiteFFFF,
                                             fontWeight: FontWeight.w600,
                                             fontSize: 12,
                                           ),
                                         ),
                                       ),
                                       StackedBar100Series<_RouteStatus, String>(
                                         dataSource: data,
                                         xValueMapper: (_RouteStatus d, _) => '',
                                         yValueMapper: (_RouteStatus d, _) => d.pending,
                                         pointColorMapper: (_, __) => blue32AD,
                                         borderRadius: BorderRadius.horizontal(
                                           right: const Radius.circular(4),
                                           left: (progressBarItem.deliveredCount == 0 &&
                                               progressBarItem.cancelledCount == 0)
                                               ? const Radius.circular(4)
                                               : Radius.zero,
                                         ),
                                         dataLabelSettings: DataLabelSettings(
                                           isVisible: true,
                                           showZeroValue: false,
                                           labelPosition: ChartDataLabelPosition.inside,
                                           textStyle: GoogleFonts.inter(
                                             color: whiteFFFF,
                                             fontWeight: FontWeight.w600,
                                             fontSize: 12,
                                           ),
                                         ),
                                       ),
                                     ],
                                   ),
                                 ),
                               ),
                               const SizedBox(width: 5),
                               Container(
                                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                                 decoration: BoxDecoration(
                                   borderRadius: BorderRadius.circular(5),
                                   color: blueDBF3,
                                 ),
                                 child: Text(
                                   progressBarItem.total.toString(),
                                   style: GoogleFonts.inter(
                                     color: black1111,
                                     fontWeight: FontWeight.w500,
                                     fontSize: 12,
                                   ),
                                 ),
                               ),
                             ],
                           ),
                         ),
                       ],
                     ),
                   );
                 },
               ):SizedBox(
                height: height / 2,
                 child: const Center(
                  child: Text("No data found",style: TextStyle(color:Colors.black,fontSize: 15 ),),
                               ),
               );
            },
          ),
            ],
          ),
        ),
      ),
    );
  }
}
class _RouteStatus {
  _RouteStatus({
    required this.delivered,
    required this.cancelled,
    required this.pending,
  });
  final double delivered;
  final double cancelled;
  final double pending;
}
