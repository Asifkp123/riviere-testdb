import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/routeEnquiriesScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/showDialogs/AddSalesExicutiveDialog.dart';
import 'package:riviere/Modules/Admin(web)/views/addBuildingScreen/addBuildingScreen.dart';


import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Constants/progressBarWithLabel_screen.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/circular_indicator_widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../../SalesManager/views/Routes/homeScreen/edit_salesExecutive_for_route.dart';
import '../../../SalesManager/views/SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import '../../../SalesManager/views/homeScreen.dart/route_Screen.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';
import '../../controllers/pagination_provider.dart';
import '../../models/RoutesModel.dart';
import 'addDriverForRoute.dart';
import 'addSEforRoute.dart';
import 'addSalesmanForRoute.dart';

class RouteDetailScreenForAdmin extends StatefulWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
  AdminViewRoutesModel route;
  RouteDetailScreenForAdmin({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,
    required this.addedRegion,required this.route});

  @override
  State<RouteDetailScreenForAdmin> createState() => _RouteDetailScreenForAdminState();
}

class _RouteDetailScreenForAdminState extends State<RouteDetailScreenForAdmin> {
  AdminProvider mainPro = AdminProvider();

  List<String> routeNumbers = ["111", "123", "345", "349"];

  // List<String> productType = [
  List<String> productType = [
    'Customers',
    'Bottles',
    'PhoneOrders',
    // 'PetBottles'
  ];

  List<String> listItems = [
    "assets/images/user-group.png",
    "assets/images/waterbottle.png",
    "assets/images/orderbox.png",
    // "assets/images/petBottle.png"
  ];

  late Future<void> _buildingFuture;
  late Future<void> _initialDataFuture;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<AdminProvider>(context, listen: false);
    final dashboardProvider = Provider.of<DashboardScreenProviderForAdmin>(
        context, listen: false);

    // Combine all initial data fetching into a single Future
    _initialDataFuture = Future.wait<dynamic>([
      // provider.getbuildingsnames(widget.route.routeNo, widget.route.regionID),
      provider.fetchAllReportsCount( widget.route.routeNo,widget.route.regionID,

        DateTime.now(), // Start date
        DateTime.now(),),
      provider.finalTotalProductSalesAdmin(widget.route.regionID,widget.route.regionName,    DateTime.now(), // Start date
          DateTime.now(),widget.route.routeNo),
      provider.fetchServiceAgreementsForAdmin(
        widget.route.regionID,
        widget.route.routeNo,
        "NEW",
        DateTime.now(), // Start date
        DateTime.now(), // End date
      ),
      dashboardProvider.fetchTodayDeliveriesCount(
        widget.route.routeNo,
        DateTime.now(),
        DateTime.now(),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    final adprovider = Provider.of<AdminProvider>(context, listen: false);
    final adwebprovider = Provider.of<AdminWebProvider>(context, listen: false);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return FutureBuilder<void>(
        future: _initialDataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: Image.asset(
                'assets/loading.gif',
                scale: 5,
                errorBuilder: (context, error, stackTrace) {
                  return CircularProgressIndicator();
                },
              ),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
        return Container(
          margin: EdgeInsets.only(right: width / 90),
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: whiteEBEB,
                spreadRadius: 7,
                blurRadius: 10,
                offset: Offset(0, 1),
              )
            ],
          ),
          child: Scaffold(
            backgroundColor: whiteFFFF,
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            provider.backToPreviousScreen();
                          },
                          icon: Icon(CupertinoIcons.back),
                          color: black0000,
                          iconSize: width / 60,
                        ),
                        Text_Widget(
                          text:widget.route.routeNo+" Route" ,
                          fontSize: width / 87,
                          fontweight: wt500,
                        ),
                        Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(width / 64),
                            boxShadow: [
                              BoxShadow(
                                color: whiteEBEB,
                                spreadRadius: -5,
                                blurRadius: 1,
                                offset: Offset(1, -6),
                              )
                            ],
                          ),
                          child: SearchBar_Widget(
                            length: width / 12,
                            borderRadius: width / 64,
                            borderColor: grey9B9B,
                            label: 'Search ',
                            iconSize: width / 80,
                            iconColor: grey8181,
                            fontSize: width / 137,
                          ),
                        ),
                        SizedBox(
                          width: width / 120,
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.only(
                                left: 10, right: 10, bottom: 10),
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
                            child:  HorizontalCalendar(staffRegionId: '',),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 30),
                          child: SizedBox(
                            child: Column(
                              children: [
                                InkWell(
                                  onTap: () => mainPro.selectFromDate(context),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    width: width / 10,
                                    padding: EdgeInsets.all(width / 180),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius:
                                            BorderRadius.circular(width / 160),
                                        border: Border.all(color: whiteEBEB)),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.calendar_month_outlined,
                                          color: black0000,
                                          size: width / 112,
                                        ),
                                        sizedBoxWT8,
                                        Flexible(
                                          child: mainPro.selectedFromDateMA != null
                                              ? Text(
                                                  DateFormat('dd/MM/yyyy').format(
                                                      mainPro.selectedFromDateMA!),
                                                  overflow: TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: width / 137,
                                                  ),
                                                )
                                              : Text("From Date",
                                                  overflow: TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    color: grey5454,
                                                    fontWeight: wt400,
                                                    fontSize: width / 137,
                                                  )),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: height / 60,
                                ),
                                InkWell(
                                  onTap: () => mainPro.selectToDate(context),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    width: width / 10,
                                    padding: EdgeInsets.all(width / 180),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius:
                                            BorderRadius.circular(width / 160),
                                        border: Border.all(color: whiteEBEB)),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.calendar_month_outlined,
                                          color: black0000,
                                          size: width / 112,
                                        ),
                                        sizedBoxWT8,
                                        Flexible(
                                          child: mainPro.selectedToDateMA != null
                                              ? Text(
                                                  DateFormat('dd/MM/yyyy').format(
                                                      mainPro.selectedToDateMA!),
                                                  overflow: TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: width / 137,
                                                  ),
                                                )
                                              : Text("To Date",
                                                  overflow: TextOverflow.ellipsis,
                                                  style: GoogleFonts.poppins(
                                                    color: grey5454,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: width / 137,
                                                  )),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: height / 1.8,
                      child: Row(
                        children: [
                          Consumer<MainProvider>(builder: (context, mainPro, _) {
                            return Container(
                              width: 486,
                              height: height/2.2,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: blue3F9D,
                                image: const DecorationImage(
                                    image: AssetImage(
                                        "assets/images/sales_percentage_bg.png"),
                                    fit: BoxFit.cover),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Header
                                  InkWell(
                                    onTap: () {
                                      // callNext(
                                           // SalesManagerRouteScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedRegion: addedRegion,), context);
                                    },
                                    child: SizedBox(
                                      // height: height / 8,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                            //width: width / 4.7,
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

                                          SizedBox(
                                            //width: width / 4.7,
                                            child: RichText(
                                                text: TextSpan(children: [
                                              TextSpan(
                                                  text: "Region \n",
                                                  style: GoogleFonts.inter(
                                                    color: whiteFFFF,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 14,
                                                  )),
                                              TextSpan(
                                                  text: widget.route.regionName,
                                                  style: GoogleFonts.inter(
                                                    color: whiteFFFF,
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 14,
                                                  )),
                                            ])),
                                          ),
                                          SizedBox(
                                            //width: width / 4.7,
                                            child: RichText(
                                                text: TextSpan(children: [
                                              TextSpan(
                                                  text: "Route \n",
                                                  style: GoogleFonts.inter(
                                                    color: whiteFFFF,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 14,
                                                  )),
                                              TextSpan(
                                                  text: widget.route.routeNo,
                                                  style: GoogleFonts.inter(
                                                    color: whiteFFFF,
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 14,
                                                  )),
                                            ])),
                                          ),
                                          SizedBox(
                                            // width: width / 4.7,
                                            child: RichText(
                                                text: TextSpan(children: [
                                              TextSpan(
                                                  text: "${DateFormat('dd/MM/yyyy').format(DateTime.now()).toString()}\n",
                                                  // text: "16/11/2024\n",
                                                  style: GoogleFonts.inter(
                                                    color: whiteFFFF,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 14,
                                                  )),
                                              TextSpan(
                                                  text: DateFormat('EEEE').format(DateTime.now()).toString(),
                                                  style: GoogleFonts.inter(
                                                    color: whiteFFFF,
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 14,
                                                  )),
                                            ])),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: height / 14,
                                  ),

                                  Consumer<DashboardScreenProviderForAdmin>(
                                    builder: (context,pro,__) {
                                      return SizedBox(
                                        // width: width / 2.6,
                                        height: 100,
                                        child: Stack(
                                          alignment: Alignment.bottomCenter,
                                          children: [
                                            CustomPaint(
                                              size: const Size(240, 150),
                                              painter: GaugePainter(pro
                                                  .currentPercent), // 18% progress
                                            ),
                                            Text(
                                              "${pro.currentPercent.toStringAsFixed(0)}%", // Dynamic percentage text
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
                                  ), // Gauge
                                  const SizedBox(height: 5),
                                  SizedBox(
                                    // width: width / 2.1,
                                    child: const Divider(
                                      color: whiteF7F7,
                                      height: 1,
                                      endIndent: 90,
                                      indent: 90,
                                    ),
                                  ),
                                  const SizedBox(height: 20),

                                  Consumer<DashboardScreenProviderForAdmin>(
                                    builder: (context,provider,__) {
                                      return Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            //   width: width / 4.4,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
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
                                                SizedBox(
                                                  width: width / 60,
                                                ),
                                                Column(
                                                  children: [
                                                    Text("Total",
                                                        style: GoogleFonts.inter(
                                                          color: greyDEDEDE,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 11,
                                                        )),
                                                    Text(provider.totalCustomersCount.toString(),
                                                        style: GoogleFonts.inter(
                                                          color: whiteFFFF,
                                                          fontWeight: FontWeight.w700,
                                                          fontSize: 20,
                                                        )),
                                                    Text(provider.totalBottlesCount.toString(),
                                                        style: GoogleFonts.inter(
                                                          color: whiteFFFF,
                                                          fontWeight: FontWeight.w500,
                                                          fontSize: 15,
                                                        )),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 40,
                                          ),
                                          SizedBox(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text("Completed",
                                                    style: GoogleFonts.inter(
                                                      color: greyDEDEDE,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 11,
                                                    )),
                                                Text(provider.completedCustomersCount.toString(),
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight: FontWeight.w700,
                                                      fontSize: 20,
                                                    )),
                                                Text(provider.totalCompletedBottlesCount.toString(),
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 15,
                                                    )),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            width: width / 40,
                                          ),
                                          SizedBox(
                                            // width: width / 4.5,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text("Pending",
                                                    style: GoogleFonts.inter(
                                                      color: greyDEDEDE,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 11,
                                                    )),
                                                Text((provider.totalCustomersCount-(provider.completedCustomersCount+provider.cancelledCustomersCount)).toString(),
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight: FontWeight.w700,
                                                      fontSize: 20,
                                                    )),
                                                Text((provider.totalBottlesCount-(provider.totalCompletedBottlesCount+provider.totalCancelledBottlesCount)).toString(),
                                                    style: GoogleFonts.inter(
                                                      color: whiteFFFF,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 15,
                                                    )),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          )
                                        ],
                                      );
                                    }
                                  ),

                                  SizedBox(height: 20),

                                  // Statistics
                                ],
                              ),
                            );
                          }),
                          SizedBox(
                            width: width / 80,
                          ),
                          Expanded(
                              child: Column(
                            children: [
                              const SizedBox(
                                height: 16,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          height: 12,
                                          width: 12,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: blueDBF3,
                                              border: Border.all(
                                                  color:
                                                      black0000.withOpacity(0.04),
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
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
                              const SizedBox(
                                height: 12,
                              ),
                              Container(
                                width: width,
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(6),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  children: [
                                    SizedBox(
                                      width: 53,
                                      child: Column(
                                        children: [
                                          Image.asset(
                                            color: blue2C3F,
                                            "assets/images/buildings.png",
                                            scale: 4,
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            'Building',
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 9.5,
                                            ),
                                            maxLines: 1,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    // Show only the count if both delivered and pending are zero
                                    provider.totalDeliveredBuilding == 0 && provider.totalPendingBuilding == 0
                                        ? Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: blueDBF3,
                                        ),
                                        child: Text(
                                          provider.totalBuildings.toString(),
                                          style: GoogleFonts.inter(
                                            color: black1111,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    )
                                        : Row(
                                      children: [
                                        MultiSegmentLinearIndicatorCustom(
                                          width: MediaQuery.of(context).size.width * 0.35,
                                          lineHeight: 22.0,
                                          barRadius: const Radius.circular(4.0),
                                          animation: true,
                                          animationDuration: 1000,
                                          curve: Curves.easeInOut,
                                          animateFromLastPercent: false,
                                          segments: [
                                            SegmentLinearIndicatorCustom(
                                              percent: provider.totalDeliveredBuilding / 100.toDouble(),
                                              color: green34C7,
                                              originalCount: provider.totalDeliveredBuilding.toDouble(),
                                            ),
                                            SegmentLinearIndicatorCustom(
                                              percent: provider.totalPendingBuilding / 100.toDouble(),
                                              color: blue32AD,
                                              originalCount: provider.totalPendingBuilding.toDouble(),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(width: 5),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(5),
                                            color: blueDBF3,
                                          ),
                                          child: Text(
                                            provider.totalBuildings.toString(),
                                            style: GoogleFonts.inter(
                                              color: black1111,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              // Consumer<MainProvider>(
                              //   builder: (context, provider, _) {
                              //     return SizedBox(
                              //       child: ListView.separated(
                              //         separatorBuilder:
                              //             (BuildContext context, int index) {
                              //           return const SizedBox(
                              //             height: 10,
                              //           );
                              //         },
                              //         itemCount: provider.progressBars.length,
                              //         shrinkWrap: true,
                              //         physics: const NeverScrollableScrollPhysics(),
                              //         itemBuilder: (context, index) {
                              //           final progressBarItem =
                              //               provider.progressBars[index];
                              //           return Column(
                              //             crossAxisAlignment:
                              //                 CrossAxisAlignment.start,
                              //             children: [
                              //               // Progress Bar for each item
                              //               Container(
                              //                 width: width,
                              //                 padding: const EdgeInsets.symmetric(
                              //                     horizontal: 8, vertical: 10),
                              //                 decoration: BoxDecoration(
                              //                     borderRadius:
                              //                         BorderRadius.circular(6),
                              //                     color: whiteFFFF),
                              //                 child: Row(
                              //                   children: [
                              //                     SizedBox(
                              //                       width: 53,
                              //                       child: Column(
                              //                         children: [
                              //                           index == 0
                              //                               ? Image.asset(
                              //                                   "assets/images/buildings.png",
                              //                                   scale: 4,
                              //                                 )
                              //                               : index == 1
                              //                                   ? Image.asset(
                              //                                       "assets/images/user-group.png",
                              //                                       color: blue2C3F,
                              //                                       scale: 3.8,
                              //                                     )
                              //                                   : index == 2
                              //                                       ? Image.asset(
                              //                                           "assets/images/waterbottle.png",
                              //                                           scale: 4,
                              //                                         )
                              //                                       : index == 3
                              //                                           ? Image
                              //                                               .asset(
                              //                                               "assets/images/orderbox.png",
                              //                                               scale:
                              //                                                   4,
                              //                                             )
                              //                                           : Image
                              //                                               .asset(
                              //                                               "assets/images/petBottle.png",
                              //                                               scale:
                              //                                                   4,
                              //                                             ),
                              //                           Text(productType[index],
                              //                               style:
                              //                                   GoogleFonts.inter(
                              //                                 color: grey5454,
                              //                                 fontWeight:
                              //                                     FontWeight.w500,
                              //                                 fontSize: 9.5,
                              //                               ))
                              //                         ],
                              //                       ),
                              //                     ),
                              //                     const SizedBox(
                              //                       width: 5,
                              //                     ),
                              //                     Expanded(
                              //                       flex: 78,
                              //                       child: Stack(
                              //                         children: [
                              //                           Container(
                              //                             width: width / 1.5,
                              //                             height: 22,
                              //                             decoration: BoxDecoration(
                              //                               borderRadius:
                              //                                   BorderRadius
                              //                                       .circular(4),
                              //                               color: Colors.grey[300],
                              //                             ),
                              //                           ),
                              //                           Row(
                              //                             children: [
                              //                               // First Section
                              //                               Expanded(
                              //                                 flex: progressBarItem
                              //                                     .percentage1
                              //                                     .toInt(),
                              //                                 child: Container(
                              //                                   height: 22,
                              //                                   decoration:
                              //                                       BoxDecoration(
                              //                                     color: green34C7,
                              //                                     borderRadius:
                              //                                         BorderRadius
                              //                                             .horizontal(
                              //                                       left: const Radius
                              //                                           .circular(
                              //                                           4),
                              //                                       right: Radius
                              //                                           .circular(
                              //                                         progressBarItem.percentage2 ==
                              //                                                     0 &&
                              //                                                 progressBarItem.percentage3 ==
                              //                                                     0
                              //                                             ? 4
                              //                                             : 0,
                              //                                       ),
                              //                                     ),
                              //                                   ),
                              //                                   child: Align(
                              //                                     alignment: Alignment
                              //                                         .centerLeft,
                              //                                     child: progressBarItem
                              //                                                 .percentage1 !=
                              //                                             0
                              //                                         ? Padding(
                              //                                             padding: const EdgeInsets
                              //                                                 .only(
                              //                                                 left:
                              //                                                     3),
                              //                                             child: Text(
                              //                                                 "${progressBarItem.percentage1.toStringAsFixed(0)}",
                              //                                                 style:
                              //                                                     GoogleFonts.inter(
                              //                                                   color:
                              //                                                       whiteFFFF,
                              //                                                   fontWeight:
                              //                                                       FontWeight.w600,
                              //                                                   fontSize:
                              //                                                       14,
                              //                                                 )),
                              //                                           )
                              //                                         : const SizedBox(),
                              //                                   ),
                              //                                 ),
                              //                               ),
                              //                               // Second Section
                              //                               Expanded(
                              //                                 flex: progressBarItem
                              //                                     .percentage2
                              //                                     .toInt(),
                              //                                 child: Container(
                              //                                   height: 22,
                              //                                   color: Colors
                              //                                       .red.shade400,
                              //                                   child: Align(
                              //                                     alignment: Alignment
                              //                                         .centerLeft,
                              //                                     child: progressBarItem
                              //                                                 .percentage2 !=
                              //                                             0
                              //                                         ? Padding(
                              //                                             padding: const EdgeInsets
                              //                                                 .only(
                              //                                                 left:
                              //                                                     3),
                              //                                             child: Text(
                              //                                                 "${progressBarItem.percentage2.toStringAsFixed(0)}",
                              //                                                 style:
                              //                                                     GoogleFonts.inter(
                              //                                                   color:
                              //                                                       whiteFFFF,
                              //                                                   fontWeight:
                              //                                                       FontWeight.w600,
                              //                                                   fontSize:
                              //                                                       14,
                              //                                                 )),
                              //                                           )
                              //                                         : const SizedBox(),
                              //                                   ),
                              //                                 ),
                              //                               ),
                              //                               // Third Section
                              //                               Expanded(
                              //                                 flex: progressBarItem
                              //                                     .percentage3
                              //                                     .toInt(),
                              //                                 child: Container(
                              //                                   height: 22,
                              //                                   decoration:
                              //                                       BoxDecoration(
                              //                                     color: blue32AD,
                              //                                     borderRadius:
                              //                                         BorderRadius
                              //                                             .horizontal(
                              //                                       right:
                              //                                           const Radius
                              //                                               .circular(
                              //                                               4),
                              //                                       left: Radius
                              //                                           .circular(
                              //                                         progressBarItem.percentage1 ==
                              //                                                     0 &&
                              //                                                 progressBarItem.percentage2 ==
                              //                                                     0
                              //                                             ? 4
                              //                                             : 0,
                              //                                       ),
                              //                                     ),
                              //                                   ),
                              //                                   child: Align(
                              //                                     alignment: Alignment
                              //                                         .centerLeft,
                              //                                     child: progressBarItem
                              //                                                 .percentage3 !=
                              //                                             0
                              //                                         ? Padding(
                              //                                             padding: const EdgeInsets
                              //                                                 .only(
                              //                                                 left:
                              //                                                     3),
                              //                                             child: Text(
                              //                                                 "${progressBarItem.percentage3.toStringAsFixed(0)}",
                              //                                                 style:
                              //                                                     GoogleFonts.inter(
                              //                                                   color:
                              //                                                       whiteFFFF,
                              //                                                   fontWeight:
                              //                                                       FontWeight.w600,
                              //                                                   fontSize:
                              //                                                       14,
                              //                                                 )),
                              //                                           )
                              //                                         : const SizedBox(),
                              //                                   ),
                              //                                 ),
                              //                               ),
                              //                             ],
                              //                           ),
                              //                         ],
                              //                       ),
                              //                     ),
                              //                     const SizedBox(
                              //                       width: 5,
                              //                     ),
                              //                     Container(
                              //                       // height: 10,
                              //                       padding:
                              //                           const EdgeInsets.symmetric(
                              //                               horizontal: 8,
                              //                               vertical: 5),
                              //                       decoration: BoxDecoration(
                              //                           borderRadius:
                              //                               BorderRadius.circular(
                              //                                   5),
                              //                           color: blueDBF3),
                              //                       child: Text("180",
                              //                           style: GoogleFonts.inter(
                              //                             color: black1111,
                              //                             fontWeight:
                              //                                 FontWeight.w500,
                              //                             fontSize: 12,
                              //                           )),
                              //                     )
                              //                   ],
                              //                 ),
                              //               ),
                              //             ],
                              //           );
                              //         },
                              //       ),
                              //     );
                              //   },
                              // ),
                              Consumer<DashboardScreenProviderForAdmin>(
                                builder: (context58, provider, child) {
                                  return provider.pendingProgressItems.isNotEmpty &&
                                      provider.cancelledProgressItems.isNotEmpty &&
                                      provider.deliveredProgressItems.isNotEmpty
                                      ? ListView.separated(
                                    separatorBuilder: (BuildContext context58, int index) {
                                      return const SizedBox(height: 10);
                                    },
                                    itemCount: productType.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (context58, index) {
                                      // Check if all progress items at this index are zero
                                      final isAllZero = provider.deliveredProgressItems[index] == 0 &&
                                          provider.cancelledProgressItems[index] == 0 &&
                                          provider.pendingProgressItems[index] == 0;

                                      return Container(
                                        width: width,
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(6),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: 53,
                                              child: Column(
                                                children: [
                                                  Image.asset(
                                                    color: blue2C3F,
                                                    listItems[index],
                                                    scale: 3.9,
                                                  ),
                                                  const SizedBox(height: 3),
                                                  Text(
                                                    productType[index],
                                                    style: GoogleFonts.inter(
                                                      color: grey5454,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 7.34,
                                                    ),
                                                    maxLines: 1,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            // Show only count if all progress values are zero
                                            isAllZero
                                                ? Expanded(
                                              child: Container(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 8, vertical: 5),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(5),
                                                  color: blueDBF3,
                                                ),
                                                child: Text(
                                                  provider.totalProgressItems[index].toString(),
                                                  style: GoogleFonts.inter(
                                                    color: black1111,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ),
                                            )
                                                : Row(
                                              children: [
                                                MultiSegmentLinearIndicatorCustom(
                                                  width: MediaQuery.of(context).size.width * 0.35,
                                                  lineHeight: 22.0,
                                                  barRadius: const Radius.circular(4.0),
                                                  animation: true,
                                                  animationDuration: 1000,
                                                  curve: Curves.easeInOut,
                                                  animateFromLastPercent: false,
                                                  segments: [
                                                    SegmentLinearIndicatorCustom(
                                                      percent: provider.deliveredProgressItems[index] /
                                                          100.toDouble(),
                                                      color: green34C7,
                                                      originalCount: provider
                                                          .deliveredProgressItems[index]
                                                          .toDouble(),
                                                    ),
                                                    SegmentLinearIndicatorCustom(
                                                      percent: provider.cancelledProgressItems[index] /
                                                          100.toDouble(),
                                                      color: Colors.red.shade400,
                                                      originalCount: provider
                                                          .cancelledProgressItems[index]
                                                          .toDouble(),
                                                    ),
                                                    SegmentLinearIndicatorCustom(
                                                      percent: provider.pendingProgressItems[index] /
                                                          100.toDouble(),
                                                      color: blue32AD,
                                                      originalCount: provider
                                                          .pendingProgressItems[index]
                                                          .toDouble(),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(width: 5),
                                                Container(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 8, vertical: 5),
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(5),
                                                    color: blueDBF3,
                                                  ),
                                                  child: Text(
                                                    provider.totalProgressItems[index].toString(),
                                                    style: GoogleFonts.inter(
                                                      color: black1111,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  )
                                      : Image.asset('assets/loading.gif', scale: 4.5);
                                },
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                            ],
                          ))
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        // Expanded(
                        //   child: InkWell(
                        //     onTap: () {},
                        //     child: Container(
                        //       width: width / 2.3,
                        //       padding: const EdgeInsets.symmetric(
                        //           horizontal: 10, vertical: 12),
                        //       decoration: BoxDecoration(
                        //           color: whiteFFFF,
                        //           border: Border.all(color: whiteEEEE),
                        //           borderRadius: BorderRadius.circular(10)),
                        //       child: Row(
                        //         crossAxisAlignment: CrossAxisAlignment.center,
                        //         children: [
                        //           Image.asset(
                        //             "assets/icons/2Persons.png",
                        //             scale: 2,
                        //           ),
                        //           const SizedBox(
                        //             width: 5,
                        //           ),
                        //           Column(
                        //             crossAxisAlignment: CrossAxisAlignment.start,
                        //             children: [
                        //               Text_Widget(
                        //                 text: '18',
                        //                 fontSize: 16,
                        //                 fontweight: wt600,
                        //               ),
                        //               Text_Widget(
                        //                 text: 'Tasks',
                        //                 fontSize: 10,
                        //                 fontweight: wt500,
                        //               ),
                        //             ],
                        //           ),
                        //         ],
                        //       ),
                        //     ),
                        //   ),
                        // ),
                        SizedBox(
                          width: width / 100,
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              await adwebprovider.fetchSavedEnquiriesForRegionAndRoute(widget.route.regionID,widget.route.routeNo, DateTime.now().subtract(Duration(hours: DateTime.now().hour, minutes: DateTime.now().minute, seconds: DateTime.now().second)),DateTime.now());
                              print(adwebprovider.filteradminEnquiriesList.length.toString()+"fetchSavedEnquiriesForRegionAndRoutsrdrsddgfcgfe");
                              callNext(AllEnquiriesPage(enquiries: adwebprovider.filteradminEnquiriesList), context);



                              print("jhbjbncjksdbncsmd");


                            },
                            child: Container(
                              width: width / 2.25,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 13),
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  border: Border.all(color: whiteEEEE),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/icons/1Person.png",
                                    scale: 2,
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: adprovider.adminnewEnquiryCount.toString(),
                                        fontSize: 16,
                                        fontweight: wt600,
                                      ),
                                      Text_Widget(
                                        text: 'Enquiries',
                                        fontSize: 10,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: width / 100,
                        ),
                        Consumer2<DashboardScreenProviderForAdmin,AdminProvider>(
                          builder: (context,provider,adPro,__) {
                            return Expanded(
                              child: InkWell(
                                onTap: () {
                                  adPro.regionIdDynamic = widget.route.regionID;
                                  adPro.routeNoDynamic = widget.route.routeNo;
                                  provider.showServiceAgreementScreen(widget.route.routeNo,widget.route.regionID);
                                },
                                child: Container(
                                  width: width / 2.25,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 13),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      border: Border.all(color: whiteEEEE),
                                      borderRadius: BorderRadius.circular(10)),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/icons/documentSign.png",
                                        color: blue3F9D,
                                        scale: 1.5,
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: adprovider.adminserviceAgreementCount.toString(),
                                            fontSize: 16,
                                            fontweight: wt600,
                                          ),
                                          Text_Widget(
                                            text: 'Service Agreements',
                                            fontSize: 10,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }
                        ),
                        SizedBox(
                          width: width / 100,
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              mainPro.setRouteCategoryForMissingOrExcessAdjust("Missing");
                              adprovider.fetchExcessProductsAdmin(firstDate,endDate,widget.route.regionID,widget.route.routeNo);
                              adprovider.fetchMissingProductsAdmin(firstDate,endDate,widget.route.regionID,widget.route.routeNo);
                              provider.showMissingAdjustmentScreen(widget.route.routeNo,widget.route.regionName,);
                            },
                            child: Container(
                              width: width / 2.25,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 13),
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  border: Border.all(color: whiteEEEE),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/icons/tickedList.png",
                                    scale: 2,
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: adprovider.adminmissingexceessCount.toString(),
                                        fontSize: 16,
                                        fontweight: wt600,
                                      ),
                                      Text_Widget(
                                        text: 'Missing Adjustment',
                                        fontSize: 10,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: width / 100,
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              adprovider.setSalesReportFromDate(day);
                              adprovider.setSalesReportToDate(day);
                              adprovider.fetchProductSalesReportForAdmin(regionId: widget.route.regionID, startDate: firstDate, endDate: endDate,regionName: widget.route.regionName,routeName:widget.route.routeNo);
                              provider.showProductSalesReportScreen();
                            },
                            child: Container(
                              width: width / 2.25,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 13),
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  border: Border.all(color: whiteEEEE),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/icons/lists.png",
                                    scale: 2,
                                  ),
                                  const SizedBox(
                                    width: 5,
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: ("${amountFormat(adprovider.totalProductSalesAdmin)} AED"),
                                        fontSize: 16,
                                        fontweight: wt600,),
                                      Text_Widget(
                                        text: 'Product Sales Report ',
                                        fontSize: 10,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    Consumer<AdminProvider>(
                      builder: (context,adPro,_) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                  text: 'Sales Executive', fontSize: width / 120),
                              InkWell(

                                  onTap: () {
                                    print(widget.addedByName+"nmasdfafdfdfs");
                                    adPro.clearStaffField();
                                    callNext(AddSalesExecutiveForRoutePage(jobRole:'Sales Executive',addedByPhone: widget.addedByPhone,
                                      addedByName: widget.addedByName,addedByID: widget.addedRegion,route: widget.route,), context);
                                  },

                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: width / 106, vertical: height / 400),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(width / 64),
                                      border: Border.all(color: blue3F9D)),
                                  child: Row(
                                    children: [
                                      Icon(
                                        CupertinoIcons.add_circled,
                                        color: blue3F9D,
                                        size: width / 128,
                                      ),
                                      SizedBox(
                                        width: width / 384,
                                      ),
                                      Text_Widget(
                                        text: 'Add',
                                        fontSize: width / 137,
                                        color: blue3F9D,
                                      )
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        );
                      }
                    ),

                    Consumer<AdminProvider>(
                      builder: (context,value,child) {
                        return GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 16,
                              mainAxisExtent: 190),
                          shrinkWrap: true,
                          itemCount:value.SalesExecutive.length,
                          itemBuilder: (context, index) {
                            final person = value.SalesExecutive[index];
                            final id= person is Map ? person['id'] ?? person['ID'] ?? '' : person.toString();
                            final name = person is Map ? person['name'] ?? person['NAME'] ?? '' : person.toString();
                            final phone = person is Map ? person['phone'] ?? person['PHONE'] ?? '' : '';
                            final empid = person is Map ? person['empid'] ?? person['EMAIL'] ?? '' : '';
                            final routes = person is Map ? (person['routes'] ?? []) : [];
                            final imageUrl = person['image']; // person is a Map
                            final imageBytes = person['imageBytes'];


                            return Container(
                              padding: const EdgeInsets.all(8),
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: whiteEEEE),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 90,
                                          width: 90,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(17),
                                          ),
                                          clipBehavior: Clip.hardEdge,
                                          child: imageBytes != null
                                              ? Image.memory(
                                            imageBytes,
                                            fit: BoxFit.cover,
                                          )
                                              : (imageUrl != null && imageUrl.isNotEmpty
                                              ? Image.network(
                                            imageUrl,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Image.asset("assets/icons/2Persons.png", fit: BoxFit.cover);
                                            },
                                          )
                                              : Image.asset("assets/icons/2Persons.png", fit: BoxFit.cover)),
                                        ),

                                        SizedBox(
                                          width: width / 100,
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text:name,
                                                fontSize: 14,
                                                fontweight: FontWeight.w500,
                                                color: black1111,
                                              ),
                                              SizedBox(width: width / 192),
                                              Row(
                                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                      children: [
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
                                                                text: empid,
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
                                                        SizedBox(width: width / 192),
                                                         Text_Widget(
                                                          text: phone,
                                                          fontSize: 10,
                                                          fontweight: FontWeight.w400,
                                                          color: grey5454,
                                                        ),
                                                        SizedBox(width: width / 192),
                                                        const Text_Widget(
                                                          text: "",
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
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                            onTap: () {
                                              value.clearStaffField();
                                              showChangeRouteDialog(context,id,widget.route.regionID,widget.route.routeNo,'salesExecutive',);

                                              print("staff id"+id);
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: width / 106,
                                                  vertical: height / 400),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(width / 64),
                                                  color: blueF3FF),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.change_circle_outlined,
                                                    color: blue3F9D,
                                                    size: width / 128,
                                                  ),
                                                  SizedBox(
                                                    width: width / 384,
                                                  ),
                                                  Text_Widget(
                                                    text: 'Change',
                                                    fontSize: width / 137,
                                                    color: blue3F9D,
                                                  )
                                                ],
                                              ),
                                            )),
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 6),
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
                                                  child: routes.isNotEmpty && routes.length > 1
                                                      ? SingleChildScrollView(
                                                    scrollDirection: Axis.horizontal,
                                                    child: Row(
                                                      children: (routes as List<String>).map<Widget>((route) {
                                                        return Padding(
                                                          padding: const EdgeInsets.only(left: 5),
                                                          child: Container(
                                                            padding: const EdgeInsets.symmetric(
                                                              horizontal: 10,
                                                              vertical: 4,
                                                            ),
                                                            decoration: BoxDecoration(
                                                              color: whiteFFFF,
                                                              borderRadius: BorderRadius.circular(18),
                                                            ),
                                                            child: Text_Widget(
                                                              text: route,
                                                              fontSize: 12,
                                                              fontweight: FontWeight.w400,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                        );
                                                      }).toList(),
                                                    ),
                                                  )
                                                      : Container(
                                                    padding: const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 4,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: whiteFFFF,
                                                      borderRadius: BorderRadius.circular(18),
                                                    ),
                                                    child: Text_Widget(
                                                      text: routes.isNotEmpty ? routes[0] : "No Route",
                                                      fontSize: 12,
                                                      fontweight: FontWeight.w400,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        // Uncomment if you want to reintroduce WhatsApp and call buttons
                                        // sizedBoxWT5,
                                        // SizedBox(
                                        //   width: 80, // Fixed width to prevent overflow
                                        //   child: Row(
                                        //     children: [
                                        //       Image.asset('assets/whatsAppButton.png', scale: 2.8),
                                        //       SizedBox(width: width / 192),
                                        //       Image.asset('assets/callButton.png', scale: 2.8),
                                        //     ],
                                        //   ),
                                        // ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }
                    ),

                    Consumer<AdminProvider>(
                      builder: (context,adPro,_) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(text: 'Salesmen', fontSize: width / 120),
                            InkWell(
                              onTap: () {
                                adPro.clearStaffField();
                                callNext(AddSalesManForRoutePage(jobRole:'Salesman',addedByPhone: widget.addedByPhone,
                                    addedByName: widget.addedByName,addedByID: widget.addedRegion,route: widget.route,), context);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: width / 106, vertical: height / 400),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(width / 64),
                                    border: Border.all(color: blue3F9D)),
                                child: Row(
                                  children: [
                                    Icon(
                                      CupertinoIcons.add_circled,
                                      color: blue3F9D,
                                      size: width / 128,
                                    ),
                                    SizedBox(
                                      width: width / 384,
                                    ),
                                    Text_Widget(
                                      text: 'Add',
                                      fontSize: width / 137,
                                      color: blue3F9D,
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        );
                      }
                    ),
                    sizedBoxHT10,

                    Consumer<AdminProvider>(
                      builder: (context,value,child) {
                        return GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 16,
                              mainAxisExtent: 190),
                          shrinkWrap: true,
                          itemCount:value.Salesman.length,
                          itemBuilder: (context, index) {
                            final person = value.Salesman[index];
                            final id= person is Map ? person['id'] ?? person['ID'] ?? '' : person.toString();
                            final name = person is Map ? person['name'] ?? person['NAME'] ?? '' : person.toString();
                            final phone = person is Map ? person['phone'] ?? person['PHONE'] ?? '' : '';
                            final empid = person is Map ? person['empid'] ?? person['EMAIL'] ?? '' : '';
                            final routes = person is Map ? (person['routes'] ?? []) : [];
                            final imageUrl = person['image'];
                            final imageBytes = person['imageBytes'];
                            return Container(
                              padding: const EdgeInsets.all(8),
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: whiteEEEE),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 90,
                                          width: 90,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(17),
                                          ),
                                          clipBehavior: Clip.hardEdge,
                                          child: imageBytes != null
                                              ? Image.memory(
                                            imageBytes,
                                            fit: BoxFit.cover,
                                          )
                                              : (imageUrl != null && imageUrl.isNotEmpty
                                              ? Image.network(
                                            imageUrl,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Image.asset("assets/icons/2Persons.png", fit: BoxFit.cover);
                                            },
                                          )
                                              : Image.asset("assets/icons/2Persons.png", fit: BoxFit.cover)),
                                        ),
                                        SizedBox(
                                          width: width / 100,
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text: name,
                                                fontSize: 14,
                                                fontweight: FontWeight.w500,
                                                color: black1111,
                                              ),
                                              SizedBox(width: width / 192),
                                              Row(
                                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                      children: [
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
                                                                text: empid,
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
                                                        SizedBox(width: width / 192),
                                                         Text_Widget(
                                                          text: phone,
                                                          fontSize: 10,
                                                          fontweight: FontWeight.w400,
                                                          color: grey5454,
                                                        ),
                                                        SizedBox(width: width / 192),
                                                        const Text_Widget(
                                                          text: "",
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
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                            onTap: () {
                                              value.clearStaffField();
                                              showChangeRouteDialog(context,id,widget.route.regionID,widget.route.routeNo,'salesMan',);
                                              print("staff id"+id);
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: width / 106,
                                                  vertical: height / 400),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(width / 64),
                                                  color: blueF3FF),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.change_circle_outlined,
                                                    color: blue3F9D,
                                                    size: width / 128,
                                                  ),
                                                  SizedBox(
                                                    width: width / 384,
                                                  ),
                                                  Text_Widget(
                                                    text: 'Change',
                                                    fontSize: width / 137,
                                                    color: blue3F9D,
                                                  )
                                                ],
                                              ),
                                            )),
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              routes.length > 1
                                                  ? Container(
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
                                                          SingleChildScrollView(
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            child: Row(
                                                              children: [
                                                                ...routes
                                                                    .map((route) {
                                                                  return Padding(
                                                                    padding:
                                                                        const EdgeInsets
                                                                            .only(
                                                                            left: 5),
                                                                    child: Container(
                                                                      padding:
                                                                          const EdgeInsets
                                                                              .symmetric(
                                                                              horizontal:
                                                                                  10,
                                                                              vertical:
                                                                                  4),
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color:
                                                                            whiteFFFF,
                                                                        borderRadius:
                                                                            BorderRadius
                                                                                .circular(
                                                                                    18),
                                                                      ),
                                                                      child: Center(
                                                                        child:
                                                                            Text_Widget(
                                                                          text: route,
                                                                          fontSize: 12,
                                                                          fontweight:
                                                                              FontWeight
                                                                                  .w400,
                                                                          color: Colors
                                                                              .black,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    )
                                                  : Container(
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
                                                          Container(
                                                            padding: const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 10,
                                                                vertical: 4),
                                                            decoration: BoxDecoration(
                                                              color: whiteFFFF,
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                      18),
                                                            ),
                                                            child: Center(
                                                              child: Text_Widget(
                                                                text: routes[0],
                                                                fontSize: 12,
                                                                fontweight:
                                                                    FontWeight.w400,
                                                                color: Colors.black,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                              sizedBoxWT5,
                                            ],
                                          ),
                                        ),
                                        // Row(
                                        //   children: [
                                        //     Image.asset(
                                        //       'assets/whatsAppButton.png',
                                        //       scale: 2.8,
                                        //     ),
                                        //     SizedBox(width: width / 192),
                                        //     Image.asset(
                                        //       'assets/callButton.png',
                                        //       scale: 2.8,
                                        //     ),
                                        //   ],
                                        // ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }
                    ),
                    Consumer<AdminProvider>(
                      builder: (context,adPro,_) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(text: 'Driver', fontSize: width / 120),
                            InkWell(
                              onTap: () {
                                adPro.clearStaffField();
                                callNext(AddDriverForRoutePage(jobRole:'Driver',
                                  addedByPhone: widget.addedByPhone,
                                  addedByName: widget.addedByName,addedByID: widget.addedRegion,route: widget.route,), context);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: width / 106, vertical: height / 400),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(width / 64),
                                    border: Border.all(color: blue3F9D)),
                                child: Row(
                                  children: [
                                    Icon(
                                      CupertinoIcons.add_circled,
                                      color: blue3F9D,
                                      size: width / 128,
                                    ),
                                    SizedBox(
                                      width: width / 384,
                                    ),
                                    Text_Widget(
                                      text: 'Add',
                                      fontSize: width / 137,
                                      color: blue3F9D,
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        );
                      }
                    ),
                    sizedBoxHT10,
                    Consumer<AdminProvider>(
                      builder: (context,value,child) {
                        return GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 16,
                              mainAxisExtent: 190),
                          shrinkWrap: true,
                          itemCount:value.drivers.length,
                          itemBuilder: (context, index) {
                            final person = value.drivers[index];
                            final id= person is Map ? person['id'] ?? person['ID'] ?? '' : person.toString();
                            final name = person is Map ? person['name'] ?? person['NAME'] ?? '' : person.toString();
                            final phone = person is Map ? person['phone'] ?? person['PHONE'] ?? '' : '';
                            final empid = person is Map ? person['empid'] ?? person['EMAIL'] ?? '' : '';
                            final routes = person is Map ? (person['routes'] ?? []) : [];
                            final imageUrl = person['image'];
                            final imageBytes = person['imageBytes'];//
                            return Container(
                              padding: const EdgeInsets.all(8),
                              margin: EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: whiteEEEE),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 90,
                                          width: 90,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(17),
                                          ),
                                          clipBehavior: Clip.hardEdge,
                                          child: imageBytes != null
                                              ? Image.memory(
                                            imageBytes,
                                            fit: BoxFit.cover,
                                          )
                                              : (imageUrl != null && imageUrl.isNotEmpty
                                              ? Image.network(
                                            imageUrl,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Image.asset("assets/icons/2Persons.png", fit: BoxFit.cover);
                                            },
                                          )
                                              : Image.asset("assets/icons/2Persons.png", fit: BoxFit.cover)),
                                        ),SizedBox(
                                          width: width / 100,
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text: name,
                                                fontSize: 14,
                                                fontweight: FontWeight.w500,
                                                color: black1111,
                                              ),
                                              SizedBox(width: width / 192),
                                              Row(
                                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                      children: [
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
                                                                text:empid,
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
                                                        SizedBox(width: width / 192),
                                                         Text_Widget(
                                                          text: phone,
                                                          fontSize: 10,
                                                          fontweight: FontWeight.w400,
                                                          color: grey5454,
                                                        ),
                                                        SizedBox(width: width / 192),
                                                        const Text_Widget(
                                                          text: "",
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
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                            onTap: () {
                                              value.clearStaffField();
                                              showChangeRouteDialog(context,id,widget.route.regionID,widget.route.routeNo,'driver',);
                                              print("staff id"+id);
                                              // callNext(EditSalesExecutiveForRoute(),
                                              //     context);
                                            },
                                            child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: width / 106,
                                                  vertical: height / 400),
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(width / 64),
                                                  color: blueF3FF),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    Icons.change_circle_outlined,
                                                    color: blue3F9D,
                                                    size: width / 128,
                                                  ),
                                                  SizedBox(
                                                    width: width / 384,
                                                  ),
                                                  Text_Widget(
                                                    text: 'Change',
                                                    fontSize: width / 137,
                                                    color: blue3F9D,
                                                  )
                                                ],
                                              ),
                                            )),
                                      ],
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              routes.length > 1
                                                  ? Container(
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
                                                          SingleChildScrollView(
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            child: Row(
                                                              children: [
                                                                ...routes
                                                                    .map((route) {
                                                                  return Padding(
                                                                    padding:
                                                                        const EdgeInsets
                                                                            .only(
                                                                            left: 5),
                                                                    child: Container(
                                                                      padding:
                                                                          const EdgeInsets
                                                                              .symmetric(
                                                                              horizontal:
                                                                                  10,
                                                                              vertical:
                                                                                  4),
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color:
                                                                            whiteFFFF,
                                                                        borderRadius:
                                                                            BorderRadius
                                                                                .circular(
                                                                                    18),
                                                                      ),
                                                                      child: Center(
                                                                        child:
                                                                            Text_Widget(
                                                                          text: route,
                                                                          fontSize: 12,
                                                                          fontweight:
                                                                              FontWeight
                                                                                  .w400,
                                                                          color: Colors
                                                                              .black,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  );
                                                                }),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    )
                                                  : Container(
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
                                                          Container(
                                                            padding: const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 10,
                                                                vertical: 4),
                                                            decoration: BoxDecoration(
                                                              color: whiteFFFF,
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                      18),
                                                            ),
                                                            child: Center(
                                                              child: Text_Widget(
                                                                text: routes[0],
                                                                fontSize: 12,
                                                                fontweight:
                                                                    FontWeight.w400,
                                                                color: Colors.black,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                              sizedBoxWT5,
                                            ],
                                          ),
                                        ),
                                        // Row(
                                        //   children: [
                                        //     Image.asset(
                                        //       'assets/whatsAppButton.png',
                                        //       scale: 2.8,
                                        //     ),
                                        //     SizedBox(width: width / 192),
                                        //     Image.asset(
                                        //       'assets/callButton.png',
                                        //       scale: 2.8,
                                        //     ),
                                        //   ],
                                        // ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      }
                    ),
                    SizedBox(height: height / 50),
                    Consumer<AdminProvider>(
                      builder: (context,value,child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                                child:
                                    Text_Widget(text: 'Buildings', fontSize: width / 120)),
                            InkWell(
                              onTap: () {
                                print(widget.route.regionName+"sdhfksdjjk"+widget.route.routeNo);
                                value.clearBuildingValues();

                                callNext(CreateBuildingScreen(from: "routescreen",routeName: widget.route.routeNo,regionName: widget.route.regionName,regionId: widget.route.regionID,), context);

                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: width / 106, vertical: height / 400),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(width / 64),
                                    border: Border.all(color: blue3F9D)),
                                child: Row(
                                  children: [
                                    Icon(
                                      CupertinoIcons.add_circled,
                                      color: blue3F9D,
                                      size: width / 128,
                                    ),
                                    SizedBox(
                                      width: width / 384,
                                    ),
                                    Text_Widget(
                                      text: 'Add Building',
                                      fontSize: width / 137,
                                      color: blue3F9D,
                                    )
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxWT8,
                            InkWell(
                              onTap: () {
                                value.getSalesmenAdmin(widget.route.routeNo,widget.route.regionID);
                                value.getBuildingSettingsAdmin(widget.route.routeNo,widget.route.regionID);
                                provider.showBuildSettingsScreen();
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: width / 106, vertical: height / 400),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(width / 64),
                                    border: Border.all(color: blue3F9D)),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.settings_outlined,
                                      color: blue3F9D,
                                      size: width / 128,
                                    ),
                                    SizedBox(
                                      width: width / 384,
                                    ),
                                    Text_Widget(
                                      text: 'Building Settings',
                                      fontSize: width / 137,
                                      color: blue3F9D,
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        );
                      }
                    ),
                    sizedBoxHT18,
                    Consumer<AdminProvider>(
                      builder: (context,provider,child) {
                        if (provider.buildingDetailsList.isEmpty) {
                          return const Center(child: Text("No buildings found"));
                        }
                        return ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount:provider.buildingDetailsList.length,
                          itemBuilder: (context, i) {
                            final building = provider.buildingDetailsList[i];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20.0),
                              child: PendingDetailsCardWidget(
                                showFloorToggleButton: true,
                                showDeliveryButton: true,
                                bottleCount: provider
                                    .getTotalDSRBottlesForBuilding(building.buildingId ?? '')
                                    .toString(),
                                locationName: building.buildingName ?? 'Unknown Building',
                                shareToDriveButtonName: 'Change Route',
                                addedByPhone: widget.addedByPhone,
                                addedById: widget.addedById,
                                addedByName: widget.addedByName,
                                buildingId: building.buildingId,
                                // building: , // Fixed: Pass the actual building object
                              ),
                            );
                          },
                        );
                      }
                    )
            // _buildBuildingContainers(context)
            //         FutureBuilder<void>(
            //           future: _buildingFuture,
            //           builder: (context, snapshot) {
            //             if (snapshot.connectionState == ConnectionState.waiting) {
            //               return Center(child: CircularProgressIndicator());
            //             } else if (snapshot.hasError) {
            //               return Center(child: Text('Error: ${snapshot.error}'));
            //             } else {
            //               return
            //             }
            //           },
            //         ),
                    //
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  Widget _buildBuildingContainers(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        final relevantBuildings = provider.buildingNames
            .where((building) => building.routeNumber == widget.route.routeNo)
            .toList();
        if (relevantBuildings.isEmpty) {
          return const Center(child: Text("No buildings found"));
        }
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount:relevantBuildings.length,
          itemBuilder: (context, i) {
            final building = relevantBuildings[i];
            return Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: PendingDetailsCardWidget(
                showFloorToggleButton: true,
                showDeliveryButton: true,
                bottleCount: provider
                    .getTotalDSRBottlesForBuilding(building.buildingId ?? '')
                    .toString(),
                locationName: building.buildingName ?? 'Unknown Building',
                shareToDriveButtonName: 'Change Day or Route',
                addedByPhone: widget.addedByPhone,
                addedById: widget.addedById,
                addedByName: widget.addedByName,
                buildingId: building.buildingId,
                // building: building, // Fixed: Pass the actual building object
              ),
            );
          },
        );
      },
    );
  }
}
Widget allContent(BuildContext context, String selectedCity, List<AdminEnquiryModel> enquiries) {
  final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
  final adminPro = Provider.of<AdminWebProvider>(context);
  final paginationProvider = Provider.of<PaginationProvider>(context);
  final paginatedData = paginationProvider.getPaginatedEnquiries(enquiries); // Use provided enquiries
  print('Rendering allContent for city: $selectedCity, paginated enquiries: ${paginatedData.length}');

  if (adminPro.isenquiryListLoading) {
    return const Center(
      child: CircularProgressIndicator(), // 👈 Loader shows here
    );
  }

  return Column(
    children: [
      // Container(
      //   padding: const EdgeInsets.all(8),
      //   decoration: BoxDecoration(
      //     color: Colors.white,
      //     borderRadius: BorderRadius.circular(8),
      //     border: Border.all(color: whiteEBEB),
      //   ),
      //   child: Consumer<AdminProvider>(
      //       builder: (context,value,child) {
      //         return Row(
      //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //           children: _buildHeaderItems(MediaQuery.of(context).size.width),
      //         );
      //       }
      //   ),
      // ),
      sizedBoxHT10,

      paginatedData.isEmpty
          ? const Center(child: Text("No enquiries found for this region"))
          : ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: paginatedData.length, // Use paginated data length
        itemBuilder: (context, index) {
          var enquiry = paginatedData[index]; // Use paginated data
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: () async {

                provider.setSelectedEnquiry(enquiry);
                provider.showEnquiryDetailScreen();
                await adminPro.fetchAndAssignEnquiryData(enquiry.enquiryId);
                print("dfhdkfjdfkgdkf"+adminPro.emailController.text);

              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: whiteEBEB),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset('assets/icons/personWithCircle.png',
                                  width: MediaQuery.of(context).size.width / 67.36),
                              sizedBoxWT10,
                              Text(enquiry.customerName,
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500,
                                          color: black0000))),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                      'assets/icons/buildingblackicon.png',
                                      width: MediaQuery.of(context).size.width / 67.36),
                                  sizedBoxWT10,
                                  Text(enquiry.buildingName,
                                      style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              fontSize: 16,
                                              fontWeight: wt600,
                                              color: black1111))),
                                ],
                              ),
                              Row(
                                children: [
                                  Image.asset(
                                      'assets/icons/mage_building-b.png',
                                      width: MediaQuery.of(context).size.width / 67.36),
                                  sizedBoxWT3,
                                  Text(enquiry.buildingNumber,
                                      style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              fontSize: 16,
                                              color: black1111))),
                                  sizedBoxWT10,
                                ],
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          // Row(
                          //   children: _buildDetailsRow(MediaQuery.of(context).size.width, enquiry),
                          // ),
                          sizedBoxHT10,
                          Row(
                            children: [
                              Text('Enquiry -',
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          fontSize: 16,
                                          color: grey5454,
                                          fontWeight: FontWeight.w400))),
                              sizedBoxWT3,
                              Text(enquiry.salesman,
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500))),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(DateFormat('dd/MM/yyyy HH:mm:a').format(enquiry.enquiryDate),
                            style: GoogleFonts.poppins(
                                textStyle: TextStyle(fontSize: 13, color: Colors.grey))),
                        sizedBoxHT5,
                        // Row(
                        //   children: [
                        //     InkWell(
                        //         onTap:(){
                        //           launchMaps(enquiry.customerLat,enquiry.customerLong);
                        //         },
                        //         child: Image.asset('assets/mapButton.png', scale: 3)),
                        //     sizedBoxWT8,
                        //     InkWell(
                        //         onTap:(){
                        //           whatsappLaunch(number: enquiry.whatsappNumber, message: '');
                        //         },child: Image.asset('assets/whatsAppButton.png', scale: 3)),
                        //     sizedBoxWT8,
                        //     InkWell(
                        //         onTap:(){
                        //           // Convert List<String> to String for phone call
                        //           String phoneNumber = enquiry.customerPhone.isNotEmpty ? enquiry.customerPhone[0] : '';
                        //           launchUrl(Uri.parse("tel://$phoneNumber"));
                        //         },child: Image.asset('assets/callButton.png', scale: 3)),
                        //   ],
                        // ),
                        sizedBoxHT20,
                        Text_Widget(
                          text: enquiry.addedType,
                          fontSize: 14,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        sizedBoxHT5,
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    ],
  );
}

