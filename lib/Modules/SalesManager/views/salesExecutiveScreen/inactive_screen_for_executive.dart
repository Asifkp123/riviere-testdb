import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/sale_executive_screen_info.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';

Widget inactiveExecutive(
  BuildContext context,
  String addedid,
  String addedName,
  String addedPhone,
  String addedRegion,
) {
  var width = MediaQuery.of(context).size.width;

  return Consumer<SalesManagerMainProvider>(
    builder: (context1, admin, child) {
      final list = admin.filterSalesExecutiveListInactive;

      return Column(
        children: [
          admin.isLoadingStaff
              ? Center(
                  child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5),
                )
              : list.isNotEmpty
                  ? ListView.builder(
                      shrinkWrap: true,
                      itemCount: list.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = list[index];
                        return InkWell(
                          onTap: () {
                            final todayMidnight = DateTime(
                              DateTime.now().year,
                              DateTime.now().month,
                              DateTime.now().day,
                            );
                            admin.getSalesExecutiveEnquiry(
                              item.staffId,
                              'SAVED',
                              item.staffRegionId,
                              filterByDate: true,
                              filterDate: todayMidnight,
                            );
                            admin.getPhoneOrdersCount(addedid);
                            callNext(
                              SaleExecutiveScreenInfo(
                                vacationStatus: item.vacationCustomer,
                                userId: addedid,
                                staffName: item.staffName,
                                staffImage: item.settingsimage,
                                staffPhoneNumber: item.staffPhoneNumber,
                                staffRoutes: item.staffRoute.join(", "),
                                staffEID: item.staffEmiratesId,
                                staffEMPID: item.staffEmployeeId,
                                staffId: item.staffId,
                                status: item.staffPhoneNumber.isNotEmpty ? item.staffPhoneNumber : item.staffId,
                                staffLatitude: item.stafflatitude,
                                staffLongitude: item.stafflongitude,
                                staffRegion: item.staffRegion,
                                staffRegionId: item.staffRegionId,
                              ),
                              context,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            margin: const EdgeInsets.only(bottom: 10),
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
                                        color: Colors.grey[300],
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
                                              Expanded(
                                                child: Text_Widget(
                                                  text: item.staffName,
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w500,
                                                  color: black1111,
                                                ),
                                              ),
                                             
                                            ],
                                          ),
                                          Row(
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
                                                      text: item.staffPhoneNumber,
                                                      fontSize: 10,
                                                      fontweight: FontWeight.w400,
                                                      color: grey5454,
                                                    ),
                                                    sizedBoxWT3,
                                                    Text_Widget(
                                                      text: "EMIRATE ID ${item.staffEmiratesId}",
                                                      fontSize: 10,
                                                      fontweight: FontWeight.w400,
                                                      color: grey5454,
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
                                if (item.staffRoute.isNotEmpty) ...[
                                  sizedBoxHT10,
                                  Row(
                                    children: [
                                      Flexible(
                                        child: Container(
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
                                              Expanded(
                                                child: SingleChildScrollView(
                                                  scrollDirection: Axis.horizontal,
                                                  child: Row(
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
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      sizedBoxWT5,
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    )
                  : const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Text_Widget(
                          text: "No Inactive Executive..",
                          fontSize: 15,
                        ),
                      ),
                    ),
        ],
      );
    },
  );
}
