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

Widget InactiveSalesman(
  BuildContext context,
  String addedById,
  String addedByName,
  String addedByPhone,
  String addedRegion,
) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;

  return Consumer2<SalesManagerMainProvider, SalesmanProvider_SalesManager>(
    builder: (context1, sales, salesmanBySmPro, child) {
      return Column(
        children: [
          sales.isLoadingStaff
              ? Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5)
              : sales.filterSalesExecutiveListInactive.isNotEmpty
                  ? ListView.builder(
                      shrinkWrap: true,
                      itemCount: sales.filterSalesExecutiveListInactive.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context68, index) {
                        final managerProviderServive =
                            Provider.of<SalesManagerHomeScreenProvider>(
                                context,
                                listen: false);
                        final item =
                            sales.filterSalesExecutiveListInactive[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: InkWell(
                            onTap: () async {
                              final managerProvider =
                                  Provider.of<SalesManagerMainProvider>(
                                      context,
                                      listen: false);
                              DateTime now = DateTime.now();
                              DateTime start =
                                  DateTime(now.year, now.month, now.day);
                              DateTime end = start.add(const Duration(
                                  hours: 23, minutes: 59, seconds: 59));

                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (_) => const Center(
                                    child: CircularProgressIndicator(
                                  color: blue0DED,
                                )),
                              );

                              final firstRouteId = item.staffRouteId.isNotEmpty
                                  ? item.staffRouteId.first
                                  : '';
                              final firstRoute = item.staffRoute.isNotEmpty
                                  ? item.staffRoute.first
                                  : '';

                              try {
                                final List<Future> futures = [
                                  managerProvider
                                      .getRouteNumbersForChange(item.staffRegionId),
                                ];
                                if (firstRouteId.isNotEmpty &&
                                    firstRoute.isNotEmpty) {
                                  futures.add(managerProvider
                                      .fetchSalesGraphDataForSalesMen(
                                          start,
                                          end,
                                          firstRouteId,
                                          firstRoute,
                                          item.staffRegionId,
                                          item.staffId,
                                          item.section));
                                  futures.add(managerProviderServive
                                      .fetchServiceAgreementsForSalesMan(
                                          DateTime.now(),
                                          'salesman',
                                          firstRoute,
                                          staffId: item.staffId,
                                          agreementType: "NEW"));
                                }
                                await Future.wait(futures);

                                Navigator.of(context).pop();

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
                                    routeId: firstRouteId,
                                    routeNumber: firstRoute,
                                    staffSection: item.section,
                                    from: "inactive",
                                  ),
                                  context,
                                );
                              } catch (e) {
                                Navigator.of(context).pop();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text('Error loading data: $e')),
                                );
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 15),
                                child: Column(
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          height: 80,
                                          width: width / 4.9,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(17),
                                            color: Colors.grey[300],
                                          ),
                                          child: item.settingsimage != null
                                              ? ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(17),
                                                  child: Image(
                                                    image: item.settingsimage!,
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context,
                                                        error, stackTrace) {
                                                      return const Icon(
                                                        Icons.account_circle,
                                                        size: 50,
                                                        color: Colors.grey,
                                                      );
                                                    },
                                                  ),
                                                )
                                              : (item.staffImage.isNotEmpty &&
                                                      item.staffImage
                                                          .startsWith('http')
                                                  ? ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              17),
                                                      child: Image.network(
                                                        item.staffImage,
                                                        fit: BoxFit.cover,
                                                        errorBuilder: (context,
                                                            error, stackTrace) {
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
                                                    )),
                                        ),
                                        sizedBoxWT5,
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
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
                                              RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: "EMP ID ",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        fontSize: 10,
                                                        color: grey5454,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text:
                                                          item.staffEmployeeId,
                                                      style:
                                                          GoogleFonts.poppins(
                                                        fontSize: 12,
                                                        color: blue008E,
                                                        fontWeight:
                                                            FontWeight.w600,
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
                                              RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: "EMIRATE ID ",
                                                      style:
                                                          GoogleFonts.poppins(
                                                        fontSize: 10,
                                                        color: grey5454,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: item.staffEmiratesId,
                                                      style:
                                                          GoogleFonts.poppins(
                                                        fontSize: 12,
                                                        color: grey5454,
                                                        fontWeight:
                                                            FontWeight.w600,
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
                                    if (item.staffRoute.isNotEmpty) ...[
                                      sizedBoxHT10,
                                      SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.only(
                                                  top: 1,
                                                  left: 6,
                                                  right: 6,
                                                  bottom: 1),
                                              decoration: const BoxDecoration(
                                                borderRadius: BorderRadius.only(
                                                  topRight: Radius.circular(26),
                                                  bottomRight:
                                                      Radius.circular(26),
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
                                                    children: item.staffRoute
                                                        .map((route) {
                                                      return Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(left: 5),
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  horizontal:
                                                                      10,
                                                                  vertical: 4),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        18),
                                                          ),
                                                          child: Center(
                                                            child: Text_Widget(
                                                              text: route,
                                                              fontSize: 12,
                                                              fontweight:
                                                                  FontWeight
                                                                      .w400,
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
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  : SizedBox(
                      height: height / 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/saleExecutive/emptyCustomerLIst.png",
                            scale: 1.1,
                          ),
                          Text_Widget(
                            text: "No inactive salesman found",
                            fontSize: font14,
                            fontweight: wt500,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
        ],
      );
    },
  );
}
