import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/route_details_screen.dart';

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
    var isWeb = width > 600;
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
                        contentPadding: const EdgeInsets.only(bottom: 10, left: 10),
                        hintText: "Search Route",
                        hintStyle: GoogleFonts.inter(
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: grey9B9B,
                        ),
                        labelStyle: GoogleFonts.poppins(
                          textStyle: const TextStyle(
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
              const SizedBox(
                height: 16,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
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
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: redFF3B30,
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
          Consumer2<SalesManagerHomeScreenProvider,SalesManagerMainProvider>(
            builder: (context15, provider,smPro, _) {
              return  provider.isRouteProgressLoading?SizedBox(
                height: height / 2,
                child:  Center(
                  child:  Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5)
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
                   return InkWell(
                     onTap: () {
                       DateTime day = DateTime.now();
                       DateTime firstDate = DateTime(day.year, day.month, day.day);
                       DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                       final today = DateFormat('EEEE').format(day);

                       // Execute independent route data queries concurrently in parallel
                       Future.wait([
                         smPro.getBuildingsAndFloorsByRoute(progressBarItem.routeNumber, today),
                         smPro.getExecutivesForRoute(progressBarItem.routeNumber),
                         smPro.salesMenForRouteSelect(progressBarItem.routeNumber)
                             .then((_) => smPro.getSalesmen(progressBarItem.routeNumber)),
                         smPro.driverForRouteSelect(progressBarItem.routeNumber),
                         smPro.fetchTodayDeliveriesCount(addedRegionId, progressBarItem.routeNumber, firstDate, endDate),
                         provider.fetchServiceAgreementsForSalesMan(DateTime.now(), 'salesman', progressBarItem.routeNumber),
                       ]);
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
                                 padding: const EdgeInsets.all(5),
                                 decoration: BoxDecoration(
                                   color: blue008E.withOpacity(0.15),
                                   shape: BoxShape.circle,
                                 ),
                                 child: Image.asset(
                                   "assets/images/routeimg.png",
                                   scale: 4,
                                 ),
                               ),
                               const SizedBox(width: 5),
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
                               const SizedBox(width: 5),
                                Expanded(
                                  child: Table(
                                    border: TableBorder.all(
                                      color: Colors.grey.shade300,
                                      width: 1,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    columnWidths: const {
                                      0: FlexColumnWidth(1),
                                      1: FlexColumnWidth(1),
                                      2: FlexColumnWidth(1),
                                    },
                                    children: [
                                      TableRow(
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade50,
                                        ),
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4),
                                            child: Text(
                                              'Pending',
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.inter(
                                                color: grey5454,
                                                fontWeight: FontWeight.w600,
                                                fontSize: isWeb ? 12 : 10,
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4),
                                            child: Text(
                                              'Delivered',
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.inter(
                                                color: grey5454,
                                                fontWeight: FontWeight.w600,
                                                fontSize: isWeb ? 12 : 10,
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4),
                                            child: Text(
                                              'Cancelled',
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.inter(
                                                color: grey5454,
                                                fontWeight: FontWeight.w600,
                                                fontSize: isWeb ? 12 : 10,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      TableRow(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 6),
                                            child: Text(
                                              progressBarItem.pendingCount.toString(),
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.inter(
                                                color: blue32AD,
                                                fontWeight: FontWeight.bold,
                                                fontSize: isWeb ? 14 : 12,
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 6),
                                            child: Text(
                                              progressBarItem.deliveredCount.toString(),
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.inter(
                                                color: green34C7,
                                                fontWeight: FontWeight.bold,
                                                fontSize: isWeb ? 14 : 12,
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 6),
                                            child: Text(
                                              progressBarItem.cancelledCount.toString(),
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.inter(
                                                color: redFF3B30,
                                                fontWeight: FontWeight.bold,
                                                fontSize: isWeb ? 14 : 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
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
