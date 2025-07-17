import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/sale_executive_screen_info.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/sales_executive_for_vacation.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/fontSize.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../Routes/homeScreen/edit_salesExecutive_for_route.dart';

Widget VacationExecutive(BuildContext context,String addedid,String addedName,String addedPhone,String addedRegion){
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Consumer<SalesManagerMainProvider>(
      builder: (context1,admin,child) {
      return Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(text: "Sales Executives", fontSize: 14,fontweight: wt500,),
            ],
          ),
          sizedBoxHT10,
          admin.salesExecutiveListVacation.isNotEmpty?
          ListView.builder(
            shrinkWrap: true,
            itemCount: admin.salesExecutiveListVacation.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final item = admin.salesExecutiveListVacation[index];

              return   InkWell(
                onTap: () {
                  final todayMidnight = DateTime(
                    DateTime.now().year,
                    DateTime.now().month,
                    DateTime.now().day,
                  );
                  admin.getSalesExecutiveEnquiry(
                    item.staffId,
                    'SAVED',item.staffRegionId,
                    filterByDate: true, filterDate: todayMidnight,
                  );
                  admin.getPhoneOrdersCount(addedid);
                  callNext(SalesExecutiveForVacation(
                    staffName: item.staffName,
                    staffImage: item.staffImage,
                    staffPhoneNumber: item.staffPhoneNumber,
                    staffRoutes: item.staffRoute.join(", "),
                    staffEID: item.staffEmiratesId,
                    staffEMPID: item.staffEmployeeId,
                    staffId: item.staffId,
                    status: item.staffId,
                    staffLatitude:item.stafflatitude,
                    staffLongitude:item.stafflongitude,
                    staffRegion: item.staffRegion,staffRegionId: item.staffRegionId,
                    vacationstart: item.vacationFrom,vacationend: item.vacationTo,

                  ), context);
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
                            child: item.staffImage != null && item.staffImage!.isNotEmpty
                                ? ClipRRect(
                              borderRadius: BorderRadius.circular(17),
                              child: Image.network(
                                item.staffImage,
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
                                    //   onTap: () {
                                    //     callNext(EditSalesExecutiveForRoute(), context);
                                    //   },
                                    //     child: Image.asset("assets/images/edits.png",scale: 4,)),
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
                                            text: "EID ${item.staffEmiratesId}",
                                            fontSize: 10,
                                            fontweight: FontWeight.w400,
                                            color: grey5454,
                                          ),
                                        ],
                                      ),
                                    ),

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
              );
            },
          ):Text("No Executive.."),

        ],
      );
    }
  );
}