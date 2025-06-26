import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_driver_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/vacationedDriverDetailScreen.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';

Widget VacationDrivers(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Consumer2<SalesManagerMainProvider,SalesExecutiveProvider>(
      builder: (context1,sales,exe,child) {
      return Column(
        children: [
          sales.driverDataloading?
          const Center(
            child: CircularProgressIndicator(),
          ):
          sales.vacationdriverList.isNotEmpty?
          ListView.builder(
            shrinkWrap: true,
            itemCount: sales.vacationdriverList.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final item = sales.vacationdriverList[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () {
                    callNext(VacationedDriverDetailScreen(
                      staffName: item.staffName??"",
                      staffImage: item.staffImage??"",
                      staffPhoneNumber: item.staffPhoneNumber??"",
                      staffRoute: item.staffRoute != null ? item.staffRoute.join(",") : "",
                      staffEid: item.staffEmiratesId??"",
                      staffEmpId: item.staffEmployeeId??"",
                      staffLatitude: item.stafflatitude??"",
                      staffLongitude: item.stafflongitude??"",
                      staffregion: item.staffRegion??"",
                      staffJobRole: item.staffJobRole??"",
                      staffvacationstart:item.vacationFrom??"",
                      staffvacationend:item.vacationTo??"", staffregionId: item.staffRegionId,
                    ), context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                      child: Row(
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
                                    //     callNext(EditDriverForRoute(), context);
                                    //   },
                                    //   child: Image.asset(
                                    //     "assets/images/edits.png",
                                    //     scale: 4,
                                    //   ),
                                    // ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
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
                                        sizedBoxHT3,
                                        Text_Widget(
                                          text: item.staffPhoneNumber,
                                          fontSize: 10,
                                          fontweight: FontWeight.w400,
                                          color: grey5454,
                                        ),
                                        sizedBoxHT5,
                                        Text_Widget(
                                          text: "EID ${item.staffEmiratesId}",
                                          fontSize: 10,
                                          fontweight: FontWeight.w400,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                    // Expanded(
                                    //   child: Row(
                                    //     mainAxisAlignment:
                                    //         MainAxisAlignment.spaceEvenly,
                                    //     children: [
                                    //       Image.asset(
                                    //         'assets/mapButton.png',
                                    //         scale: 2.8,
                                    //       ),
                                    //       //sizedBoxWT5,
                                    //       Image.asset(
                                    //         'assets/whatsAppButton.png',
                                    //         scale: 2.8,
                                    //       ),
                                    //       //sizedBoxWT5,
                                    //       Image.asset(
                                    //         'assets/callButton.png',
                                    //         scale: 2.8,
                                    //       ),
                                    //     ],
                                    //   ),
                                    // ),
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
                    ),
                  ),
                ),
              );
            },
          ):Text("No Driver")
        ],
      );
    }
  );
}
