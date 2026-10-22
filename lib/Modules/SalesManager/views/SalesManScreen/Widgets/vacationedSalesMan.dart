import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/vacationedSalesManDetailsScreen.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/Salesman/salesmanController_SalesManager.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../Routes/homeScreen/edit_saleman_for_route.dart';
import '../Views/SalesmanWithThreeTab.dart';

Widget VacationedSalesman(BuildContext context, String addedById,
String addedByName,
String addedByPhone,String addedRegion) {

  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Consumer2<SalesManagerMainProvider,SalesmanProvider_SalesManager>(
      builder: (context1,sales,salesmanBySmPro,child) {
      return Column(
        children: [
          sales.isLoadingStaff? Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,):
          sales.filterSalesExecutiveListVacation.isNotEmpty?
          ListView.builder(
            shrinkWrap: true,
            itemCount: sales.filterSalesExecutiveListVacation.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context68, index) {
              final managerProviderServive = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
              final item = sales.filterSalesExecutiveListVacation[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child:   InkWell(
                  onTap: () async {
                    final managerProvider =
                        Provider.of<SalesManagerMainProvider>(context,
                            listen: false);
                    managerProvider
                        .getRouteNumbersForChange(item.staffRegionId);
                    print("1111111111111111" + item.staffRegionId);
                    managerProvider.getDriverEnquiry(
                      addedById,
                      'SAVED',
                      item.staffRegionId,
                      filterByDate: true,
                      filterDate: DateTime.now(),
                    );
                    // final today = DateFormat('EEEE').format(date);
                    DateTime date = DateTime.now();
                    final first = DateTime(date.year, date.month, date.day);
                    final last = first.add(const Duration(
                        hours: 23, minutes: 59, seconds: 59));

                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => const Center(
                          child: CircularProgressIndicator(
                        color: blue0DED,
                      )),
                    );

                    try {
                      await Future.wait([
                        managerProvider.fetchSalesGraphDataForSalesMen(
                          first,
                          last,
                          item.staffRouteId.first,
                          item.staffRoute.isNotEmpty ? item.staffRoute.first : '',
                          item.staffRegionId,
                          item.staffId,
                          item.section,
                        ),
                        managerProviderServive.fetchServiceAgreementsForSalesMan(
                          DateTime.now(),
                          'salesman',
                          item.staffRoute.isNotEmpty ? item.staffRoute.first : '',
                          staffId: item.staffId,
                          agreementType: "NEW",
                        ),
                      ]);
                    } catch (e) {
                      print("Error fetching vacationed salesman data: $e");
                    }

                    if (context.mounted) Navigator.of(context).pop();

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
                        from: "vacation",
                      ),
                      context,
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    margin: EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),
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
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: item.staffName,
                                        fontSize: 14,
                                        fontweight: FontWeight.w500,
                                        color: black1111,
                                      ),
                                      // InkWell(
                                      //   onTap: (){
                                      //     callNext(EditSalesManForRoute(), context);
                                      //   },
                                      //     child: Image.asset("assets/images/edits.png",scale: 4,)
                                      // ),
                                    ],
                                  ),
                                  Row(
                                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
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
                                             Text_Widget(
                                              text: "EID   ${ item.staffEmiratesId},",
                                              fontSize: 10,
                                              fontweight: FontWeight.w400,
                                              color: grey5454,
                                            ),
                                          ],
                                        ),
                                      ),
                                      sizedBoxHT20,

                                    ],
                                  ),
                                  Row(
                                    children: [
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "Start : ",
                                              style: GoogleFonts.poppins(
                                                fontSize: 10,
                                                color: grey5454,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            TextSpan(
                                              text: item.vacationFrom,
                                              style: GoogleFonts.poppins(
                                                fontSize: 11,
                                                color: black0000,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      sizedBoxWT5,
                                      RichText(
                                        text: TextSpan(
                                          children: [
                                            TextSpan(
                                              text: "End : ",
                                              style: GoogleFonts.poppins(
                                                fontSize: 10,
                                                color: grey5454,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            TextSpan(
                                              text: item.vacationTo,
                                              style: GoogleFonts.poppins(
                                                fontSize: 11,
                                                color: black0000,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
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
          )
        ],
      );
    }
  );
}
