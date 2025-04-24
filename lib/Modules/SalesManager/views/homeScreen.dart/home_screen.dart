import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/cancelledDSRScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/newEnqueryDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/productWiseSalesReport_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/route_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreement_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/circular_indicator_widget.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import 'assignedToMe_Screen.dart';
import 'focRequestsScreen.dart';
import 'missing_excess_Adjustment_Screen.dart';

class SalesManagerHomeScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
  SalesManagerHomeScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedRegion});
  List<String> productType = [
    'Building',
    'Customers',
    'Bottles',
    'PhoneOrders',
    'PetBottles'
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.1),
                      spreadRadius: 0,
                      blurRadius: 2,
                      offset: const Offset(0, 0),
                    ),
                  ],
                ),
                child: const HorizontalCalendar(),
              ),
              const SizedBox(
                height: 16,
              ),

              // Consumer<MainProvider>(
              //   builder: (context, provider, child) {
              //     return CircularPercentIndicator(
              //       radius: 100,
              //       lineWidth: 30,
              //       animation: true,
              //       arcType: ArcType.HALF,
              //       percent: provider.currentPercent, // Bind percentage here
              //       arcBackgroundColor: Colors.grey.withOpacity(0.3),
              //       startAngle: 270,
              //       circularStrokeCap: CircularStrokeCap.square,
              //       progressColor: Theme.of(context).primaryColor,
              //     );
              //   },
              // ),

              Consumer<MainProvider>(builder: (context58, mainPro, _) {
                return Container(
                  width: width,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    image: const DecorationImage(
                        image:
                            AssetImage("assets/images/sales_percentage_bg.png"),
                        fit: BoxFit.cover),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header
                      InkWell(
                        onTap: () {
                          callNext( SalesManagerRouteScreen(addedById: addedById,addedByName: addedByName,addedByPhone: addedByPhone,addedRegion: addedRegion,), context);
                        },
                        child: SizedBox(
                          // height: height / 8,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: width / 4.7,
                                child: RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                      text: "Today's \n",
                                      style: GoogleFonts.inter(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                      )),
                                  TextSpan(
                                      text: "Deliveries",
                                      style: GoogleFonts.inter(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      )),
                                ])),
                              ),
                              Consumer<SalesManagerHomeScreenProvider>(
                                  builder: (context58,smMainPro,child) {
                                  return SizedBox(
                                    width: width / 2.6,
                                    height: 100,
                                    child: Stack(
                                      alignment: Alignment.bottomCenter,
                                      children: [
                                        CustomPaint(
                                          size: const Size(250, 150),
                                          painter: GaugePainter(smMainPro.smCurrentPercent), // 18% progress
                                        ),
                                        Text(
                                          "${smMainPro.smCurrentPercent.toStringAsFixed(0)}%", // Dynamic percentage text
                                          style: GoogleFonts.inter(
                                            color: Colors.white,
                                            fontSize: 25,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                              ),
                              SizedBox(
                                width: width / 4.6,
                                child: RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                      text: "${outputDateFormat1.format(DateTime.now())}\n",
                                      style: GoogleFonts.inter(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 13,
                                      )),
                                  TextSpan(
                                      text: weekdayFormat.format(DateTime.now()),
                                      style: GoogleFonts.inter(
                                        color: whiteFFFF,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 13,
                                      )),
                                ])),
                              ),
                            ],
                          ),
                        ),
                      ), // Gauge
                      const SizedBox(height: 5),
                      SizedBox(
                        width: width / 2.1,
                        child: const Divider(
                          color: whiteF7F7,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 16),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: width / 4.4,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    const SizedBox(
                                      height: 19,
                                    ),
                                    Image.asset(
                                      "assets/images/user-group.png",
                                      scale: 3.8,
                                    ),
                                    Image.asset(
                                      "assets/images/water-gallon.png",
                                      scale: 3.7,
                                    ),
                                  ],
                                ),
                                Column(
                                  children: [
                                    Text("Total",
                                        style: GoogleFonts.inter(
                                          color: greyDEDEDE,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 11,
                                        )),
                                    Consumer<SalesManagerHomeScreenProvider>(
                                      builder: (context58,smMainPro,child) {
                                        return Text(smMainPro.totalCustomersCount.toString(),
                                            style: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 20,
                                            ));
                                      }
                                    ),
                                    Consumer<SalesManagerHomeScreenProvider>(
                                        builder: (context58,smMainPro,child) {
                                          return Text(smMainPro.totalBottlesCount.toInt().toString(),
                                            style: GoogleFonts.inter(
                                              color: whiteFFFF,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 15,
                                            ));
                                      }
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 4,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Completed",
                                    style: GoogleFonts.inter(
                                      color: greyDEDEDE,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 11,
                                    )),
                                Consumer<SalesManagerHomeScreenProvider>(
                                    builder: (context58,smMainPro,child) {
                                      return Text(smMainPro.completedCustomersCount.toString(),
                                        style: GoogleFonts.inter(
                                          color: whiteFFFF,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 20,
                                        ));
                                  }
                                ),
                                Consumer<SalesManagerHomeScreenProvider>(
                                    builder: (context58,smMainPro,child) {
                                      return Text(smMainPro.totalCompletedBottlesCount.toInt().toString(),
                                        style: GoogleFonts.inter(
                                          color: whiteFFFF,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                        ));
                                  }
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 4.5,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Pending",
                                    style: GoogleFonts.inter(
                                      color: greyDEDEDE,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 11,
                                    )),
                                Consumer<SalesManagerHomeScreenProvider>(
                                    builder: (context58,smMainPro,child) {
                                      return Text((smMainPro.totalCustomersCount-smMainPro.completedCustomersCount).toString(),
                                        style: GoogleFonts.inter(
                                          color: whiteFFFF,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 20,
                                        ));
                                  }
                                ),
                                Consumer<SalesManagerHomeScreenProvider>(
                                    builder: (context58,smMainPro,child) {
                                      return Text((smMainPro.totalBottlesCount-smMainPro.totalCompletedBottlesCount).toInt().toString(),
                                        style: GoogleFonts.inter(
                                          color: whiteFFFF,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                        ));
                                  }
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          )
                        ],
                      ),
                      // Statistics
                    ],
                  ),
                );
              }),

              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Today's Overview",
                    style: GoogleFonts.inter(
                      color: black1111,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    )),
              ),

              const SizedBox(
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
                        const SizedBox(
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
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red[400],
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

               SizedBox(
                height: 12,
              ),

              Consumer<MainProvider>(
                builder: (context, provider, _) {
                  return SizedBox(
                    child: ListView.separated(
                      separatorBuilder: (BuildContext context, int index) {
                        return const SizedBox(
                          height: 10,
                        );
                      },
                      itemCount: provider.progressBars.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final progressBarItem = provider.progressBars[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Progress Bar for each item
                            Container(
                              width: width,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 10),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: whiteFFFF),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 53,
                                    child: Column(
                                      children: [
                                        index == 0
                                            ? Image.asset(
                                                "assets/images/buildings.png",
                                                scale: 4,
                                              )
                                            : index == 1
                                                ? Image.asset(
                                                    "assets/images/user-group.png",
                                                    color: blue2C3F,
                                                    scale: 3.8,
                                                  )
                                                : index == 2
                                                    ? Image.asset(
                                                        "assets/images/waterbottle.png",
                                                        scale: 4,
                                                      )
                                                    : index == 3
                                                        ? Image.asset(
                                                            "assets/images/orderbox.png",
                                                            scale: 4,
                                                          )
                                                        : Image.asset(
                                                            "assets/images/petBottle.png",
                                                            scale: 4,
                                                          ),
                                        SizedBox(height: 3,),
                                        Text(productType[index],
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 7.34,
                                            ),
                                          maxLines: 1,
                                        ),
                                      ],
                                    )
                                    ,
                                  ),
                                  const SizedBox(
                                    width: 20,
                                  ),
                                  Expanded(
                                    flex: 78,
                                    child: Stack(
                                      children: [
                                        Container(
                                          width: width / 1.5,
                                          height: 22,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                            color: Colors.grey[300],
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            // First Section
                                            Expanded(
                                              flex: progressBarItem.percentage1
                                                  .toInt(),
                                              child: Container(
                                                height: 22,
                                                decoration: BoxDecoration(
                                                  color: green34C7,
                                                  borderRadius:
                                                      BorderRadius.horizontal(
                                                    left: const Radius.circular(
                                                        4),
                                                    right: Radius.circular(
                                                      progressBarItem.percentage2 ==
                                                                  0 &&
                                                              progressBarItem
                                                                      .percentage3 ==
                                                                  0
                                                          ? 4
                                                          : 0,
                                                    ),
                                                  ),
                                                ),
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: progressBarItem
                                                              .percentage1 !=
                                                          0
                                                      ? Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 3),
                                                          child: Text(
                                                              "${progressBarItem.percentage1.toStringAsFixed(0)}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                color:
                                                                    whiteFFFF,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 14,
                                                              )),
                                                        )
                                                      : const SizedBox(),
                                                ),
                                              ),
                                            ),
                                            // Second Section
                                            Expanded(
                                              flex: progressBarItem.percentage2
                                                  .toInt(),
                                              child: Container(
                                                height: 22,
                                                color: Colors.red.shade400,
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: progressBarItem
                                                              .percentage2 !=
                                                          0
                                                      ? Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 3),
                                                          child: Text(
                                                              "${progressBarItem.percentage2.toStringAsFixed(0)}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                color:
                                                                    whiteFFFF,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 14,
                                                              )),
                                                        )
                                                      : const SizedBox(),
                                                ),
                                              ),
                                            ),
                                            // Third Section
                                            Expanded(
                                              flex: progressBarItem.percentage3
                                                  .toInt(),
                                              child: Container(
                                                height: 22,
                                                decoration: BoxDecoration(
                                                  color: blue32AD,
                                                  borderRadius:
                                                      BorderRadius.horizontal(
                                                    right:
                                                        const Radius.circular(
                                                            4),
                                                    left: Radius.circular(
                                                      progressBarItem.percentage1 ==
                                                                  0 &&
                                                              progressBarItem
                                                                      .percentage2 ==
                                                                  0
                                                          ? 4
                                                          : 0,
                                                    ),
                                                  ),
                                                ),
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: progressBarItem
                                                              .percentage3 !=
                                                          0
                                                      ? Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .only(
                                                                  left: 3),
                                                          child: Text(
                                                              "${progressBarItem.percentage3.toStringAsFixed(0)}",
                                                              style: GoogleFonts
                                                                  .inter(
                                                                color:
                                                                    whiteFFFF,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontSize: 14,
                                                              ),
                                                          ),
                                                        )
                                                      : const SizedBox(),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Container(
                                    // height: 10,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 5),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        color: blueDBF3),
                                    child: Text("180",
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        )),
                                  )
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  );
                },
              ),

              const SizedBox(
                height: 16,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Consumer2<MainProvider,SalesManagerMainProvider>(
                      builder: (context,value,salesManagerProvider,child) {
                        return Consumer<SalesManagerHomeScreenProvider>(
                          builder: (context2,sPro,child) {
                            return InkWell(
                              onTap: () {

                                callNext( AssignedToMeScreen(addedById: addedById,addedByName: addedByName,addedByPhone: addedByPhone,), context);
                                value. setRouteForAssignedToMeCategory("Pending");
                                sPro.getPhoneOrderAssignedFromCustomerCare();
                                // salesManagerProvider.fetchShiftLocationRequests();
                              },
                              child: Container(
                                width: width / 2.25,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 12),
                                decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(10)),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/images/notePad.png",
                                      scale: 3.6,
                                    ),
                                    const SizedBox(
                                      width: 7,
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text("16",
                                            style: GoogleFonts.inter(
                                              color: black1111,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16,
                                            )),
                                        Text("Tasks",
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 10,
                                            )),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                        );
                      }
                    ),
                  ),
                  sizedBoxWT15,
                  Expanded(
                    child: Consumer<SalesManagerMainProvider>(
                      builder: (context32,salesManagerPro,child) {
                        return InkWell(
                          onTap: () {
                            DateTime day = DateTime.now();
                            DateTime firstDate = DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                            salesManagerPro.fetchCancelledDsr(firstDate,endDate,"R1739871714485000");
                            callNext(const Cancelleddsrscreen(), context);
                          },
                          child: Container(
                            width: width / 2.25,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 13),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/icons/canceldsricon.png",
                                  scale: 3.6,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("10",
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("Cancelled DSR",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 14,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Consumer<MainProvider>(
                      builder: (context, mainpro, child) {
                        return Expanded(
                          child: InkWell(
                            onTap: () async {
                              // Set the date range for the full day
                              DateTime now = DateTime.now();
                              DateTime firstDate = DateTime(now.year, now.month, now.day);
                              DateTime endDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);

                              // Optionally, fetch data before navigation
                              await mainpro.fetchServiceAgreementsForSalesManager(
                                addedRegion,
                                mainpro.selectedCategory.toUpperCase(),
                                firstDate,
                                endDate,
                              );

                              // Navigate to ServiceAgreementScreen
                              callNext(
                                ServiceAgreementScreen(
                                  userId: addedById,
                                  userPhone: addedByPhone,
                                  userName: addedByName,
                                  userRegion: addedRegion,
                                ),
                                context,
                              );
                            },
                          child: Container(
                            width: width / 2.25,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 13),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/agreement.png",
                                  scale: 3.6,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("102",
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("Service Agreements",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  ),
                  const SizedBox(
                    width: 13,
                  ),
                  Expanded(
                    child: Consumer<SalesManagerMainProvider>(
                        builder: (context32,salesManagerPro,child) {
                        return InkWell(
                          onTap: () {
                            DateTime day = DateTime.now();
                            DateTime firstDate = DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                            salesManagerPro.fetchSalesMangerRoutes("1743744545116000");
                            salesManagerPro.fetchMissingProducts(firstDate,endDate,"1743744545116000","All");
                            salesManagerPro.fetchExcessProducts(firstDate,endDate,"1743744545116000",'All');
                            callNext(MissingExcessAdjustmentScreen(), context);
                          },
                          child: Container(
                            width: width / 2.25,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 13),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/playlist_add_check.png",
                                  scale: 3.6,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("32",
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("Missing / Excess",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 14,
              ),

              Row(
                children: [
                  Expanded(
                    child: Consumer<SalesManagerMainProvider>(
                      builder: (context33,smMainPro,child) {
                        return InkWell(
                          onTap: () {
                            DateTime day = DateTime.now();
                            DateTime firstDate = DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                            smMainPro.setSalesReportFromDate(day);
                            smMainPro.setSalesReportToDate(day);
                            smMainPro.fetchProductSalesReportForSm(regionId: '1743744545116000', startDate: firstDate, endDate: endDate);
                            smMainPro.productWiseSalesTotalAmount('1743744545116000',firstDate, endDate);
                            callNext(ProductWiseSalesReportScreenForSalesManager(), context);
                          },
                          child: Container(
                            width: width / 2.3,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 11),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/sales_Report.png",
                                  scale: 3.8,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Consumer<SalesManagerMainProvider>(
                                      builder: (context32,smMainPro,child) {
                                        return Text("${amountFormat(smMainPro.totalProductSaleAmount)} AED",
                                            style: GoogleFonts.inter(
                                              color: black1111,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 15,
                                            ));
                                      }
                                    ),
                                    Text("Product Wise Sales Report",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: width/45.66,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    ),
                  ),
                  SizedBox(
                    width: 13,
                  ),
                  Expanded(
                    child: Consumer<SalesManagerMainProvider>(
                        builder: (context32,salesManagerPro,child) {
                        return InkWell(
                          onTap: () {
                            salesManagerPro.fetchFOCData(addedRegion);
                            salesManagerPro.getRouteNumbersForChange(addedRegion);
                            callNext(FocRequestsScreen(addedById: addedById,addedByName: addedByName,addedByPhone: addedByPhone,), context);
                          },
                          child: Container(
                            width: width / 2.3,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 11),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/emptyBottle.png",
                                  scale: 3.0,
                                  color: blue3F9D,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(salesManagerPro.countFOC,
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("FOC Requests",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 14,
              ),
              Row(
                children: [
                  Expanded(
                    child: Consumer<SalesManagerMainProvider>(
                        builder: (context,salesManagerPro,child) {
                        return InkWell(
                          onTap: () {
                            print("ggghghhggh");
                              salesManagerPro.fetchEnquiries(addedRegion);
                            callNext(Newenquerydetailscreen(addedRegion: addedRegion,), context);
                          },
                          child: Container(
                            width: width / 2.3,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 11),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/person.png",
                                  scale: 2.8,
                                  color: blue3F9D,
                                ),
                                const SizedBox(
                                  width: 7,
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(salesManagerPro.countString,
                                        style: GoogleFonts.inter(
                                          color: black1111,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                        )),
                                    Text("New Enquiries",
                                        style: GoogleFonts.inter(
                                          color: grey5454,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 9,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    ),
                  ),
                  SizedBox(
                    width: 13,
                  ),
                  Expanded(child: SizedBox()),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressSection({
    required int flex,
    required Color color,
    required BorderRadius borderRadius,
    required double percentage,
  }) {
    return Expanded(
      flex: flex,
      child: Container(
        height: 22,
        decoration: BoxDecoration(
          color: color,
          borderRadius: borderRadius,
        ),
        child: percentage != 0
            ? Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 3),
                  child: Text(
                    "${percentage.toStringAsFixed(0)}",
                    style: GoogleFonts.inter(
                      color: whiteFFFF,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              )
            : SizedBox(),
      ),
    );
  }
}
