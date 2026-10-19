import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_driver_for_route.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import 'DriverView.dart';

Widget activeDrivers(BuildContext context,String addedById) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;

      return Consumer3<SalesManagerMainProvider,SalesExecutiveProvider,DriverProvider>(
        builder: (context1,sales,exe,driver,child) {
          final query = sales.driverSearchQuery.trim().toLowerCase();
          final displayedDrivers = query.isEmpty
              ? sales.activedriverList
              : sales.activedriverList.where((d) {
                  return d.staffEmployeeId.toLowerCase().contains(query) ||
                      d.staffName.toLowerCase().contains(query) ||
                      d.spareStaffStatus.toLowerCase().contains(query) ||
                      (d.isSpareStaff && 'spare'.contains(query));
                }).toList();

          return SafeArea(
            child: Column(
              children: [
                sales.driverDataloading?
                const Center(
                  child: CircularProgressIndicator(),
                ):
                displayedDrivers.isNotEmpty?
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: displayedDrivers.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context15, index) {
                    final item = displayedDrivers[index];
                    final bool isSpare = item.isSpareStaff ||
                        item.spareStaffStatus == 'Spare' ||
                        item.spareStaffStatus == 'Spare Staff';

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        onTap: () {
                          final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);
                          final firstRouteId = item.staffRouteId.isNotEmpty ? item.staffRouteId.first : '';
                          final firstRoute = item.staffRoute.isNotEmpty ? item.staffRoute.first : '';

                          if (firstRouteId.isNotEmpty) {
                            provider.fetchDailyClosingStatus(firstRouteId, item.staffRegionId);
                            driver.fetchDriverStatus(firstRouteId);
                            driver.getDamageDataForSalesManager(firstRouteId);
                          }
                          provider.fetchAccountClosingStatusSalesMen(item.staffId);
                          provider.getRouteNumbersForChange(item.staffRegionId);
                          debugPrint("ssssssssss : $firstRoute, ${item.staffRegionId} ,${item.staffId} ");
                          if (firstRoute.isNotEmpty) {
                            sales.listenToUnseenNotificationCount(firstRoute, item.staffRegionId, item.staffId);
                          }
                          callNext(Driverview(
                            addedById: addedById,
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
                            staffRouteId: firstRouteId,
                            staffregionId: item.staffRegionId,
                            staffId: item.staffId??"",
                          ), context);
                        },
                        child:
                        Container(
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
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
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text_Widget(
                                                  text: item.staffName,
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w500,
                                                  color: black1111,
                                                ),
                                              ),
                                              if (isSpare)
                                                Container(
                                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                                                  decoration: BoxDecoration(
                                                    color: blue3F9D,
                                                    borderRadius: BorderRadius.circular(20),
                                                  ),
                                                  child: const Text_Widget(
                                                    text: "Spare",
                                                    fontSize: 11,
                                                    fontweight: FontWeight.w600,
                                                    color: whiteFFFF,
                                                  ),
                                                ),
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
                                          sizedBoxHT3,
                                          Text_Widget(
                                            text: item.staffPhoneNumber,
                                            fontSize: 10,
                                            fontweight: FontWeight.w400,
                                            color: grey5454,
                                          ),
                                          sizedBoxHT3,
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: "EID ${item.staffEmiratesId}",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Flexible(
                                    //   child: Row(
                                    //     crossAxisAlignment: CrossAxisAlignment.end,
                                    //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    //     children: [
                                    //       Image.asset(
                                    //         'assets/mapButton.png',
                                    //         scale: 2.9,
                                    //       ),
                                    //       //sizedBoxWT5,
                                    //       Image.asset(
                                    //         'assets/whatsAppButton.png',
                                    //         scale: 3.1,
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
                                sizedBoxHT10,
                                if (item.staffRoute.isNotEmpty)
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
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
                                          ...item.staffRoute.map((route) {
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
                                        ],
                                      ),
                                    ),
                                  ),

                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ):Text("No Driver"),
              ],
            ),
          );
        }
      );
    }

