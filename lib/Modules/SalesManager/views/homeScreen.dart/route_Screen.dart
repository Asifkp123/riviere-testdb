import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
   SalesManagerRouteScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion});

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
              SizedBox(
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
                 separatorBuilder: (BuildContext context, int index) {
                   return const SizedBox(height: 10);
                 },
                 itemCount: provider.filteredrouteProgressBarsCount.length,
                 shrinkWrap: true,
                 physics: NeverScrollableScrollPhysics(),
                 itemBuilder: (context, index) {

                   final progressBarItem = provider.filteredrouteProgressBarsCount[index];
                   return InkWell(
                     onTap: () {
                       DateTime day = DateTime.now();
                       DateTime firstDate = DateTime(day.year, day.month, day.day);
                       DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                       smPro.getBuildingsAndFloorsByRoute(progressBarItem.routeNumber);
                       smPro.getExecutivesForRoute(progressBarItem.routeNumber);
                       smPro.salesMenForRouteSelect(progressBarItem.routeNumber);
                       smPro.driverForRouteSelect(progressBarItem.routeNumber);
                       smPro.getBuildingSettings(progressBarItem.routeNumber);
                       smPro.fetchTodayDeliveriesCount(progressBarItem.routeNumber, firstDate, endDate);
                       smPro.getSalesmen();
                       provider.fetchServiceAgreementsForSalesMan(DateTime.now(), progressBarItem.routeNumber);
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
                               SizedBox(width: 9),
                               Expanded(
                                 child: Stack(
                                   children: [
                                     Container(
                                       width: width / 1.5,
                                       height: 30,
                                       decoration: BoxDecoration(
                                         borderRadius: BorderRadius.circular(4),
                                         color: Colors.grey[300],
                                       ),
                                     ),
                                     Row(
                                       children: [
                                         // Delivered Section
                                         Expanded(
                                           flex: progressBarItem.flex1,
                                           child: Container(
                                             height: 30,
                                             decoration: BoxDecoration(
                                               color: green34C7,
                                               borderRadius: BorderRadius.horizontal(
                                                 left: Radius.circular(4),
                                                 right: Radius.circular(
                                                   progressBarItem.cancelledCount == 0 &&
                                                       progressBarItem.pendingCount == 0
                                                       ? 4
                                                       : 0,
                                                 ),
                                               ),
                                             ),
                                             child: Align(
                                               alignment: Alignment.centerLeft,
                                               child: progressBarItem.deliveredCount != 0
                                                   ? Padding(
                                                 padding: const EdgeInsets.only(left: 3),
                                                 child: Text(
                                                   "${progressBarItem.deliveredCount}",
                                                   style: GoogleFonts.inter(
                                                     color: whiteFFFF,
                                                     fontWeight: FontWeight.w600,
                                                     fontSize: 12,
                                                   ),
                                                 ),
                                               )
                                                   : SizedBox(),
                                             ),
                                           ),
                                         ),
                                         // Cancelled Section
                                         Expanded(
                                           flex: progressBarItem.flex2,
                                           child: Container(
                                             height: 30,
                                             color: redFF3B30,
                                             child: Align(
                                               alignment: Alignment.centerLeft,
                                               child: progressBarItem.cancelledCount != 0
                                                   ? Padding(
                                                 padding: const EdgeInsets.only(left: 3),
                                                 child: Text(
                                                   "${progressBarItem.cancelledCount}",
                                                   style: GoogleFonts.inter(
                                                     color: whiteFFFF,
                                                     fontWeight: FontWeight.w600,
                                                     fontSize: 12,
                                                   ),
                                                 ),
                                               )
                                                   : SizedBox(),
                                             ),
                                           ),
                                         ),
                                         // Pending Section
                                         Expanded(
                                           flex: progressBarItem.flex3,
                                           child: Container(
                                             height: 30,
                                             decoration: BoxDecoration(
                                               color: blue32AD,
                                               borderRadius: BorderRadius.horizontal(
                                                 right: Radius.circular(4),
                                                 left: Radius.circular(
                                                   progressBarItem.deliveredCount == 0 &&
                                                       progressBarItem.cancelledCount == 0
                                                       ? 4
                                                       : 0,
                                                 ),
                                               ),
                                             ),
                                             child: Align(
                                               alignment: Alignment.centerLeft,
                                               child: progressBarItem.pendingCount != 0
                                                   ? Padding(
                                                 padding: const EdgeInsets.only(left: 3),
                                                 child: Text(
                                                   "${progressBarItem.pendingCount}",
                                                   style: GoogleFonts.inter(
                                                     color: whiteFFFF,
                                                     fontWeight: FontWeight.w600,
                                                     fontSize: 12,
                                                   ),
                                                 ),
                                               )
                                                   : SizedBox(),
                                             ),
                                           ),
                                         ),
                                       ],
                                     ),
                                   ],
                                 ),
                               ),
                               SizedBox(width: 5),
                               Container(
                                 padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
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
