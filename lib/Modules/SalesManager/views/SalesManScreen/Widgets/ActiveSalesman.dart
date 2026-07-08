import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/SalesmanWithThreeTab.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/Salesman/salesmanController_SalesManager.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../Routes/homeScreen/edit_saleman_for_route.dart';

Widget ActiveSalesman(BuildContext context, String addedById,String addedByName, String addedByPhone,String addedRegion) {

  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Consumer2<SalesManagerMainProvider,SalesmanProvider_SalesManager>(
    builder: (context1,sales,salesmanBySmPro,child) {
      return Column(
        children: [
          sales.isLoadingStaff? Image.asset('assets/loading.gif', scale: 4.5,):
          sales.filterSalesExecutiveListActive.isNotEmpty?
          ListView.builder(
            shrinkWrap: true,
            itemCount: sales.filterSalesExecutiveListActive.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context68, index) {
              final managerProviderServive = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
              final item = sales.filterSalesExecutiveListActive[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () async {
                    final managerProvider = Provider.of<SalesManagerMainProvider>(context,listen: false);
                    DateTime now = DateTime.now();
                    DateTime start = DateTime(now.year, now.month, now.day);
                    DateTime end = start.add(const Duration(hours: 23, minutes: 59, seconds: 59));

                    showDialog(
                      // barrierColor: Colors.transparent,/
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => const Center(child: CircularProgressIndicator(color: blue0DED,)),
                    );

                    try {
                      await Future.wait([
                        // salesmanBySmPro.fetchTodayDeliveriesCount(item.staffRegionId, item.staffRoute.first, start, end,),
                         managerProvider.fetchSalesGraphDataForSalesMen(start,end,item.staffRouteId.first,item.staffRoute.first,item.staffRegionId,item.staffId,item.section),

                        managerProviderServive.fetchServiceAgreementsForSalesMan(DateTime.now(), 'salesman',item.staffRoute.first,staffId: item.staffId,agreementType: "NEW"),
                        managerProvider.getRouteNumbersForChange(item.staffRegionId),
                      ]);

                      Navigator.of(context).pop();
                      // print(salesmanBySmPro.pendingProgressItems.length);
                      // print(salesmanBySmPro.cancelledProgressItems.length);
                      // print(salesmanBySmPro.deliveredProgressItems.length);

               print("wer4t56y7u8i90");
                      callNext(
                        SalesmanDetailsWithThreeTab(
                          vacationStatus: item.vacationCustomer,
                          staffName: item.staffName,
                          staffImage: item.settingsimage,
                          staffPhoneNumber: item.staffPhoneNumber,
                          staffRoutes: item.staffRoute.join(", "),
                          staffEID: item.staffEmiratesId,
                          staffEMPID: item.staffEmployeeId,
                          staffId: item.staffId,
                          status: item.staffId,
                          staffLatitude: item.stafflatitude,
                          staffLongitude: item.stafflongitude,
                          addedById: addedById,
                          addedByPhone: addedByPhone,
                          addedByName: addedByName,
                          addedRegion: addedRegion,
                          staffRegionId: item.staffRegionId,
                          routeId: item.staffRouteId.first,
                          routeNumber: item.staffRoute.isNotEmpty ? item.staffRoute.first : '',
                          staffSection: item.section,
                          from: "salesMen",
                        ),
                        context,
                      );
                    } catch (e) {
                      Navigator.of(context).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error loading data: $e')),
                      );
                    }
                  },
                  child:
                  Container(
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                height: 80,
                                width: width / 4.9,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(17),
                                  color: Colors.grey[300], // Background color
                                ),
                                child: item.settingsimage != null
                                    ? ClipRRect(
                                  borderRadius: BorderRadius.circular(17),
                                  child: Image(
                                    image: item.settingsimage!,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return const Icon(
                                        Icons.account_circle,
                                        size: 50,
                                        color: Colors.grey,
                                      );
                                    },
                                  ),
                                )
                                    : const Icon(
                                  Icons.account_circle,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              ),
                              sizedBoxWT5,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: item.staffName,
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        // InkWell(
                                        //   onTap: () {
                                        //     callNext(
                                        //         EditSalesManForRoute(), context);
                                        //   },
                                        //   child: Image.asset(
                                        //     "assets/images/edits.png",
                                        //     scale: 4,
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "EMP ID ",
                                            style: GoogleFonts.poppins(
                                              fontSize: 10,
                                              color: grey5454,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          TextSpan(
                                            text: item.staffEmployeeId,
                                            style: GoogleFonts.poppins(
                                              fontSize: 12,
                                              color: blue008E,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text:item.staffPhoneNumber,
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: grey5454,
                                    ),
                                    sizedBoxWT3,
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "EMIRATE ID ",
                                            style: GoogleFonts.poppins(
                                              fontSize: 10,
                                              color: grey5454,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          TextSpan(
                                            text: item.staffEmiratesId,
                                            style: GoogleFonts.poppins(
                                              fontSize: 12,
                                              color: grey5454,
                                              fontWeight: FontWeight.w600,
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
                          sizedBoxHT10,
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                if (item.staffRoute.isNotEmpty)
                                  Container(
                                    padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(26),
                                        bottomRight: Radius.circular(26),
                                      ),
                                      color: blueDBF3,
                                    ),
                                    child: Row(
                                      children: [
                                        const Text_Widget(
                                          text: "In charge Route",
                                          fontSize: 10,
                                          fontweight: FontWeight.w400,
                                          color: blue2C3F,
                                        ),
                                        sizedBoxWT5,
                                        Row(
                                          children: item.staffRoute.map((route) {
                                            return Padding(
                                              padding: const EdgeInsets.only(left: 5),
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius: BorderRadius.circular(18),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: route,
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),

                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ):SizedBox(
            height: height/2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/saleExecutive/emptyCustomerLIst.png",scale: 1.1,),
                Text_Widget(
                  text: "No salesman found",
                  fontSize: font14,
                  fontweight: wt500,
                  color: Colors.black,
                ),
              ],
            ),
          ),
          if(sales.hasMore && sales.filterSalesExecutiveListActive.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue3598,
                ),
                onPressed: sales.isLoadingStaff ? null : () {
                  sales.getAllStaffActive(addedRegion, "Salesman", loadMore: true);
                },
                child:
                Text_Widget(text: "Load More", fontSize: 14, fontweight: FontWeight.w500, color: whiteFFFF),
              ),
            ),
        ],
      );
    }
  );
}
