import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/CustomeTabbarthree.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/PendingSalesmenList_Salesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/cancelledOrderList_salesmenSalesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/completedSalesmenList_salesmanager.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import '../../../controllers/salesExecutiveScreenController.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../salesExecutiveScreen/phone_orders_screen.dart';
import '../../salesExecutiveScreen/vehicle_status.dart';
import '../../serviceAgreement/serviceAgreementForSalesManager.dart';
import 'Customer/CustomersSalesman_salesManager.dart';

class SalesmanDetailsWithThreeTab extends StatefulWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
  String staffRegionId;
  final String staffName;
  final String staffEMPID;
  final String staffPhoneNumber;
  final String staffEID;
  final String staffRoutes;
  final MemoryImage? staffImage;
  final String staffId;
  final String status;
  final String staffLatitude;
  final String staffLongitude;
  final String staffSection;
  String? routeId;
  String? from;
  String? routeNumber;
  final String? vacationStatus;
  SalesmanDetailsWithThreeTab(
      {super.key,
      required this.staffName,
      required this.staffEMPID,
      required this.staffPhoneNumber,
      required this.staffEID,
      required this.staffRoutes,
      required this.staffImage,
      required this.staffId,
      required this.status,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.staffLatitude,
      required this.staffLongitude,
      required this.staffSection,
      required this.addedRegion,
      required this.staffRegionId,
      this.routeId,
      this.from,
      this.routeNumber,
      required this.vacationStatus});

  @override
  State<SalesmanDetailsWithThreeTab> createState() =>
      _SalesmanDetailsWithThreeTabState();
}

class _SalesmanDetailsWithThreeTabState
    extends State<SalesmanDetailsWithThreeTab> {
  late Future<Widget> contentFuture;
  String? _currentCategory;
  Timer? _debounceTimer;
  DateTime selectedDate = DateTime.now(); // Define this in your State class
  DateTime currentMonth = DateTime.now();
  final ScrollController scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  @override
  void initState() {
    super.initState();
    super.initState();
    _currentCategory =
        Provider.of<SalesmanProvider_SalesManager>(context, listen: false)
            .selectedSalesMenCategory;
    contentFuture = getContentForSelectedCategory(
      _currentCategory!,
      widget.staffId,
      widget.staffId,
      widget.staffRegionId, widget.routeId ?? "",
      widget.routeNumber ?? widget.staffRoutes, widget.staffSection,
      context,
      selectedDate, // Add the selectedDate
    );
  }

  void _onSearchChanged(String query) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    _debounceTimer = Timer(Duration(milliseconds: 300), () {
      setState(() {
        _searchQuery = query;
        final salesmanProvider =
            Provider.of<SalesManagerMainProvider>(context, listen: false);
        salesmanProvider.setSearchQuery(query);
        contentFuture = getContentForSelectedCategory(
          _currentCategory!,
          widget.staffId,
          widget.staffId,
          widget.staffRegionId,
          widget.routeId ?? "",
          widget.routeNumber ?? widget.staffRoutes,
          widget.staffSection,
          context,
          selectedDate,
        );
      });
    });
  }

  void _debouncedCategoryChange(
      String category, SalesmanProvider_SalesManager provider) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    _debounceTimer = Timer(Duration(milliseconds: 100), () {
      provider.setSalesMenCategory(category);
      // Clear the search controller and reset the search query
      _searchController.clear();
      _searchQuery = '';
      final salesmanProvider =
          Provider.of<SalesManagerMainProvider>(context, listen: false);
      salesmanProvider
          .setSearchQuery(''); // Reset the search query in the provider
      // Update contentFuture to reflect the new category and cleared search
      setState(() {
        contentFuture = getContentForSelectedCategory(
          category,
          widget.staffId,
          widget.staffId,
          widget.staffRegionId,
          widget.routeId ?? "",
          widget.routeNumber ?? widget.staffRoutes,
          widget.staffSection,
          context,
          selectedDate,
        );
      });
    });
  }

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

  @override
  Widget build(BuildContext context) {
    final phoneOrderProvider =
        Provider.of<SalesmanProvider_SalesManager>(context);
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
    final value = Provider.of<SalesManagerMainProvider>(context);
    final managerProviderServive =
        Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    if (phoneOrderProvider.selectedSalesMenCategory != _currentCategory) {
      _currentCategory = phoneOrderProvider.selectedSalesMenCategory;
      contentFuture = getContentForSelectedCategory(
          _currentCategory!,
          widget.addedById,
          widget.staffId,
          widget.staffRegionId,
          widget.routeId ?? "",
          widget.routeNumber ?? widget.staffRoutes,
          widget.staffSection,
          context,
          selectedDate);
    }
    void showChangeRouteDialog(BuildContext context) {
      showDialog(
        context: context,
        builder: (BuildContext dialogContext) {
          return _buildOptimizedRouteChangeDialog(dialogContext, widget.staffId,
              widget.staffRoutes, widget.addedRegion, widget.from);
        },
      );
    }

    log("From : ${widget.from}");
    return Scaffold(
        backgroundColor: whiteF4F4,
        appBar: Appbar_WidgetSalesMen(
          title: "Salesman",
          fontSize: 16,
          fontWeight: FontWeight.w500,
          onBackPressed: () {
            back(context);
          },
        ),
        body: SafeArea(
          child: SingleChildScrollView(
              child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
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
                                  child: widget.staffImage != null
                                      ? ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(17),
                                          child: Image(
                                            image: widget.staffImage!,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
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
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  width: 100,
                                                  child: Text_Widget(
                                                    text: widget.staffName,
                                                    fontSize: 14,
                                                    fontweight: FontWeight.w500,
                                                    color: black1111,
                                                  ),
                                                ),
                                                RichText(
                                                  overflow:
                                                      TextOverflow.ellipsis,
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
                                                        text: widget.staffEMPID
                                                                    .length >
                                                                5
                                                            ? "${widget.staffEMPID.substring(0, 5)}..."
                                                            : widget.staffEMPID,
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
                                                Text_Widget(
                                                  text: widget.staffPhoneNumber,
                                                  fontSize: 10,
                                                  fontweight: FontWeight.w400,
                                                  color: grey5454,
                                                ),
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
                                                        text: widget.staffEID
                                                                    .length >
                                                                5
                                                            ? "${widget.staffEID.substring(0, 5)}..."
                                                            : widget.staffEID,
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
                                            Flexible(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      showChangeRouteDialog(
                                                          context);
                                                    },
                                                    child: Container(
                                                      width: 97,
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 8,
                                                          vertical: 4),
                                                      decoration: BoxDecoration(
                                                        color: blueDBF3,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(30),
                                                      ),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          const Icon(
                                                            Icons
                                                                .change_circle_outlined,
                                                            color: blue3F9D,
                                                            size: 18,
                                                          ),
                                                          sizedBoxWT3,
                                                          Flexible(
                                                            child: Text_Widget(
                                                              text: 'Change',
                                                              fontSize: 14,
                                                              fontweight: wt500,
                                                              color: blue3F9D,
                                                              textOverflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  sizedBoxHT10,
                                                  Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.end,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      sizedBoxWT5,
                                                      InkWell(
                                                        onTap: () {
                                                          print(
                                                              'map Button clicked');
                                                          final double
                                                              latitude =
                                                              double.tryParse(widget
                                                                      .staffLatitude
                                                                      .toString()) ??
                                                                  0.0;
                                                          final double
                                                              longitude =
                                                              double.tryParse(widget
                                                                      .staffLongitude
                                                                      .toString()) ??
                                                                  0.0;

                                                          launchMaps(latitude,
                                                              longitude);
                                                        },
                                                        child: Image.asset(
                                                          'assets/mapButton.png',
                                                          scale: 2.9,
                                                        ),
                                                      ),
                                                      // sizedBoxWT5,
                                                      InkWell(
                                                        onTap: () {
                                                          whatsappLaunch(
                                                              number: widget
                                                                  .staffPhoneNumber,
                                                              message: '');
                                                        },
                                                        child: Image.asset(
                                                          'assets/whatsAppButton.png',
                                                          scale: 3.1,
                                                        ),
                                                      ),
                                                      // sizedBoxWT5,
                                                      InkWell(
                                                        onTap: () {
                                                          launchUrl(Uri.parse(
                                                              "tel://${widget.staffPhoneNumber}"));
                                                        },
                                                        child: Image.asset(
                                                          'assets/callButton.png',
                                                          scale: 2.8,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),

                                            // Column(
                                            //   children: [
                                            //     InkWell(
                                            //       onTap: () => callNext(
                                            //           EditSalesManForRoute(), context),
                                            //       child: Image.asset(
                                            //         "assets/images/edits.png",
                                            //         scale: 4,
                                            //       ),
                                            //     ),
                                            //     Expanded(
                                            //       child: Row(
                                            //         mainAxisAlignment:
                                            //         MainAxisAlignment.spaceEvenly,
                                            //         children: [
                                            //           Image.asset(
                                            //             'assets/mapButton.png',
                                            //             scale: 2.8,
                                            //           ),
                                            //           //sizedBoxWT5,
                                            //           Image.asset(
                                            //             'assets/whatsAppButton.png',
                                            //             scale: 2.8,
                                            //           ),
                                            //           //sizedBoxWT5,
                                            //           Image.asset(
                                            //             'assets/callButton.png',
                                            //             scale: 2.6,
                                            //           ),
                                            //         ],
                                            //       ),
                                            //     ),
                                            //   ],
                                            // ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            widget.from == "vacation" ||
                                    widget.vacationStatus == "On Vacation"
                                ? Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: Colors.orange[100],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text_Widget(
                                      text: "On Vacation",
                                      fontSize: 12,
                                      fontweight: FontWeight.w600,
                                      color: Colors.orange[700],
                                    ),
                                  )
                                : Container(
                                    padding: const EdgeInsets.only(
                                        top: 1, left: 6, right: 6, bottom: 1),
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(26),
                                        bottomRight: Radius.circular(26),
                                      ),
                                      color: blueDBF3,
                                    ),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          const Text_Widget(
                                            text: "In charge Route",
                                            fontSize: 10,
                                            fontweight: FontWeight.w400,
                                            color: blue2C3F,
                                          ),
                                          sizedBoxWT5,
                                          if (widget.staffId != null &&
                                              widget.staffRoutes != null)
                                            ...widget.staffRoutes!
                                                .split(',')
                                                .map(
                                                  (route) => Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            right: 6),
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 10,
                                                          vertical: 4),
                                                      decoration: BoxDecoration(
                                                        color: whiteFFFF,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(18),
                                                      ),
                                                      child: Center(
                                                        child: Text_Widget(
                                                          text: route.trim(),
                                                          fontSize: 12,
                                                          fontweight:
                                                              FontWeight.w400,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                        ],
                                      ),
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                sizedBoxHT5,
                Consumer2<SalesExecutiveScreenProvider,
                    SalesManagerMainProvider>(
                  builder: (context4, provider, managerPro, _) {
                    return Container(
                      padding: EdgeInsets.symmetric(vertical: 17),
                      decoration: BoxDecoration(
                        color:
                            Colors.white, // Assuming whiteFFFF is Colors.white
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: buildHorizontalCalendar(
                        context: context,
                        staffRegion: widget.staffRoutes,
                        selectedDate: selectedDate,
                        currentMonth: currentMonth,
                        scrollController: scrollController,
                        allowFutureDates: true,
                        onMonthChanged: (DateTime newMonth) {
                          setState(() {
                            currentMonth = newMonth;
                          });
                        },
                        // onDateSelected: (DateTime date)async  {
                        //   print("clikkkkkkkkkkkkkkkkkkkkkkk");
                        //   setState(() {
                        //     selectedDate = date;
                        //     // Update contentFuture with new selectedDate
                        //     contentFuture = getContentForSelectedCategory(
                        //       _currentCategory ?? "Pending", // Fallback to "Pending" if null
                        //       widget.addedById,
                        //       widget.staffId,
                        //       widget.staffRegionId,widget.staffRoutes,widget.staffSection,
                        //       context,
                        //       selectedDate,
                        //     );
                        //   });
                        //   managerPro.setSelectedDate2(date);
                        //   final first = DateTime(date.year, date.month, date.day);
                        //   final last = first.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                        //
                        //   // Progress bar data fetch API call
                        //   await managerPro.fetchTodayDeliveriesCount(
                        //     widget.staffRegionId,
                        //     widget.staffRoutes,
                        //     first,
                        //     last,
                        //   );
                        // },
                        onDateSelected: (DateTime date) async {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => Center(
                              child:
                                  Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5),
                            ),
                          );

                          setState(() {
                            selectedDate = date;
                            contentFuture = getContentForSelectedCategory(
                              _currentCategory ?? "Pending",
                              widget.addedById,
                              widget.staffId,
                              widget.staffRegionId,
                              widget.routeId ?? "",
                              widget.routeNumber ?? widget.staffRoutes,
                              widget.staffSection,
                              context,
                              selectedDate,
                            );
                          });
                          managerPro.setSelectedDate2(date);

                          final first =
                              DateTime(date.year, date.month, date.day);
                          final last = first.add(const Duration(
                              hours: 23, minutes: 59, seconds: 59));

                          await managerPro.fetchSalesGraphDataForSalesMen(
                            first,
                            last,
                            widget.routeId ?? '',
                            widget.routeNumber ?? widget.staffRoutes,
                            widget.staffRegionId,
                            widget.staffId,
                            widget.staffSection,
                          );

                          if (context.mounted) Navigator.of(context).pop();
                        },
                      ),
                    );
                  },
                ),

                /// progress bar ............
                sizedBoxHT10,
                _buildStatusLegend(),
                sizedBoxHT10,
                // Consumer<SalesManagerMainProvider>(
                //     builder: (context58, provider, child) {
                //       return Container(
                //         width: width,
                //         padding:  const EdgeInsets.symmetric(
                //             horizontal: 8, vertical: 10),
                //         decoration: BoxDecoration(
                //             borderRadius: BorderRadius.circular(6),
                //             color: whiteFFFF),
                //         child: Row(
                //           children: [
                //             SizedBox(
                //               width: 53,
                //               child: Column(
                //                 children: [
                //                   Image.asset(
                //                     color:blue2C3F,
                //                     "assets/images/buildings.png", scale:3.9,),
                //                   const SizedBox(height: 3,),
                //                   Text('Building',
                //                     style: GoogleFonts.inter(
                //                       color: grey5454,
                //                       fontWeight: FontWeight.w500,
                //                       fontSize: 7.34,
                //                     ),
                //                     maxLines: 1,
                //                   ),
                //                 ],
                //               )
                //               ,
                //             ),
                //             const SizedBox(
                //               width: 10,
                //             ),
                //
                //
                //             SizedBox(
                //               width: MediaQuery.of(context).size.width * .56,
                //               height: 33,
                //               child: SfCartesianChart(
                //                   margin: EdgeInsets.zero,
                //                   plotAreaBorderWidth: 0,
                //                   primaryXAxis: const CategoryAxis(isVisible: false),
                //                   primaryYAxis: const NumericAxis(isVisible: false, maximum: 100),
                //                   series: <CartesianSeries>[
                //                     StackedBar100Series<ChartData, String>(
                //                       color: green34C7,
                //                       borderRadius: const BorderRadius.horizontal(left: Radius.circular(4)),
                //                       dataSource: provider.buildingOverViewFromRoute,
                //                       xValueMapper: (ChartData data, _) => '',
                //                       yValueMapper: (ChartData data, _) =>
                //                       data.delivered == 0 ? null : data.delivered,   // null hides the segment & label
                //                       dataLabelSettings: DataLabelSettings(
                //                         isVisible: provider.totalDeliveredBuilding!=0,
                //                         labelPosition: ChartDataLabelPosition.inside,
                //                         textStyle: GoogleFonts.inter(
                //                           color: whiteFFFF,
                //                           fontWeight: FontWeight.w600,
                //                           fontSize: 12,
                //                         ),
                //                       ),
                //                     ),
                //                     StackedBar100Series<ChartData, String>(
                //                       color: blue32AD,
                //                       borderRadius:  BorderRadius.horizontal(right: const Radius.circular(4),left: Radius.circular(
                //                           provider.totalDeliveredBuilding!=0?0:4)),
                //                       dataSource: provider.buildingOverViewFromRoute,
                //                       xValueMapper: (ChartData data, _) => '',
                //                       yValueMapper: (ChartData data, _) =>
                //                       data.pending == 0 ? null : data.pending,
                //                       dataLabelSettings: DataLabelSettings(
                //                         showZeroValue: false,
                //                         isVisible: provider.totalPendingBuilding!=0,
                //                         labelPosition: ChartDataLabelPosition.inside,
                //                         textStyle: GoogleFonts.inter(
                //                           color: whiteFFFF,
                //                           fontWeight: FontWeight.w600,
                //                           fontSize: 12,
                //                         ),
                //                       ),
                //                     ),
                //
                //                   ]
                //               ),
                //             ),
                //
                //             const SizedBox(
                //               width: 5,
                //             ),
                //             Container(
                //               padding: const EdgeInsets.symmetric(
                //                   horizontal: 8, vertical: 5),
                //               decoration: BoxDecoration(
                //                   borderRadius: BorderRadius.circular(5),
                //                   color: blueDBF3),
                //               child: Text(provider.totalBuildings.toString(),
                //                   style: GoogleFonts.inter(
                //                     color: black1111,
                //                     fontWeight: FontWeight.w500,
                //                     fontSize: 12,
                //                   )),
                //             )
                //           ],
                //         ),
                //       );
                //     }
                // ),
                // sizedBoxHT10,
                // Consumer<SalesManagerMainProvider>(
                //   builder: (context58, provider, child) {
                //     print(provider.pendingProgressItems.length);
                //     print(provider.cancelledProgressItems.length);
                //     print(provider.deliveredProgressItems.length);
                //     print("sdfgh");
                //     return provider.pendingProgressItems.isNotEmpty&&provider.cancelledProgressItems.isNotEmpty&&provider.deliveredProgressItems.isNotEmpty?
                //     ListView.separated(
                //       separatorBuilder: (BuildContext context58, int index) {
                //         return const SizedBox(
                //           height: 10,
                //         );
                //       },
                //       itemCount: productType.length,
                //       shrinkWrap: true,
                //       physics: const NeverScrollableScrollPhysics(),
                //       itemBuilder: (context58, index) {
                //         return Container(
                //           width: width,
                //           padding: const EdgeInsets.symmetric(
                //               horizontal: 8, vertical: 10),
                //           decoration: BoxDecoration(
                //               borderRadius: BorderRadius.circular(6),
                //               color: whiteFFFF),
                //           child: Row(
                //             children: [
                //               SizedBox(
                //                 width: 53,
                //                 child: Column(
                //                   children: [
                //                     Image.asset(
                //                       color:blue2C3F,
                //                       listItems[index], scale:3.9,),
                //                     const SizedBox(height: 3,),
                //                     Text(productType[index],
                //                       style: GoogleFonts.inter(
                //                         color: grey5454,
                //                         fontWeight: FontWeight.w500,
                //                         fontSize: 7.34,
                //                       ),
                //                       maxLines: 1,
                //                     ),
                //                   ],
                //                 )
                //                 ,
                //               ),
                //               const SizedBox(
                //                 width: 10,
                //               ),
                //               SizedBox(
                //                 width: MediaQuery.of(context).size.width * .56,
                //                 height: 33,
                //                 child: SfCartesianChart(
                //                     margin: EdgeInsets.zero,
                //                     plotAreaBorderWidth: 0,
                //                     primaryXAxis: const CategoryAxis(isVisible: false),
                //                     primaryYAxis: const NumericAxis(isVisible: false, maximum: 100),
                //                     series: <CartesianSeries>[
                //                       StackedBar100Series<ChartData, String>(
                //                         color: green34C7,
                //                         borderRadius: const BorderRadius.horizontal(left: Radius.circular(4)),
                //                         dataSource: provider.buildingOverViewFromRoute,
                //                         xValueMapper: (ChartData data, _) => '',
                //                         yValueMapper: (ChartData data, _) {
                //                           if (index == 0) { // Customers
                //                             return data.saleCustomers == 0 ? null : data.saleCustomers;
                //                           } else if (index == 1) { // Bottles
                //                             return data.deliveredBottles == 0 ? null : data.deliveredBottles;
                //                           } else if (index == 2) { // Phone Orders
                //                             return data.deliveredPhoneOrders == 0 ? null : data.deliveredPhoneOrders;
                //                           } else {
                //                             return data.delivered == 0 ? null : data.delivered;
                //                           }
                //                         },
                //                         dataLabelSettings: DataLabelSettings(
                //                           isVisible: true,
                //                           labelPosition: ChartDataLabelPosition.inside,
                //                           textStyle: GoogleFonts.inter(
                //                             color: whiteFFFF,
                //                             fontWeight: FontWeight.w600,
                //                             fontSize: 12,
                //                           ),
                //                         ),
                //                       ),
                //                       StackedBar100Series<ChartData, String>(
                //                         color: blue32AD,
                //                         borderRadius: BorderRadius.horizontal(
                //                             right: const Radius.circular(4),
                //                             left: Radius.circular(provider.totalDeliveredBuilding != 0 ? 0 : 4)
                //                         ),
                //                         dataSource: provider.buildingOverViewFromRoute,
                //                         xValueMapper: (ChartData data, _) => '',
                //                         yValueMapper: (ChartData data, _) {
                //                           if (index == 0) {
                //                             return provider.pendingProgressItems[0] == 0 ? null : provider.pendingProgressItems[0];
                //                           } else if (index == 1) {
                //                             int pendingBottles = (data.totalExpectedBottles ?? 0) - (data.deliveredBottles ?? 0);
                //                             return pendingBottles == 0 ? null : pendingBottles;
                //                           } else if (index == 2) {
                //                             return provider.pendingProgressItems[2] == 0 ? null : provider.pendingProgressItems[2];
                //                           } else {
                //                             return data.pending == 0 ? null : data.pending;
                //                           }
                //                         },
                //                         dataLabelSettings: DataLabelSettings(
                //                           isVisible: true,
                //                           labelPosition: ChartDataLabelPosition.inside,
                //                           textStyle: GoogleFonts.inter(
                //                             color: whiteFFFF,
                //                             fontWeight: FontWeight.w600,
                //                             fontSize: 12,
                //                           ),
                //                         ),
                //                       ),
                //                     ]
                //                 ),
                //               ),
                //               const SizedBox(
                //                 width: 5,
                //               ),
                //               Container(
                //                 // height: 10,
                //                 padding: const EdgeInsets.symmetric(
                //                     horizontal: 8, vertical: 5),
                //                 decoration: BoxDecoration(
                //                     borderRadius: BorderRadius.circular(5),
                //                     color: blueDBF3),
                //                 child: Text(provider.totalProgressItems[index].toString(),
                //                     style: GoogleFonts.inter(
                //                       color: black1111,
                //                       fontWeight: FontWeight.w500,
                //                       fontSize: 12,
                //                     )),
                //               )
                //             ],
                //           ),
                //         );
                //       },
                //     ):Center(
                //       child: Text(
                //         "No data",
                //         style: TextStyle(
                //           color: grey5454,
                //           fontSize: 16,
                //           fontWeight: FontWeight.w500,
                //         ),
                //       ),
                //     );
                //
                //   },
                // ),

                Consumer<SalesManagerMainProvider>(
                    builder: (context58, provider, child) {
                  return Container(
                    width: width,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        color: whiteFFFF),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 53,
                          child: Column(
                            children: [
                              Image.asset(
                                color: blue2C3F,
                                "assets/images/buildings.png",
                                scale: 3.9,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text(
                                'Building',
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
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: Table(
                            border: TableBorder.all(
                              color: Colors.grey.shade300,
                              width: 1,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            columnWidths: const {
                              0: FlexColumnWidth(1),
                              1: FlexColumnWidth(1),
                              2: FlexColumnWidth(1),
                            },
                            children: [
                              TableRow(
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade50,
                                ),
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    child: Text(
                                      'Pending',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        color: grey5454,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    child: Text(
                                      'Completed',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        color: grey5454,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 4),
                                    child: Text(
                                      'Total',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        color: grey5454,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              TableRow(
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 6),
                                    child: Text(
                                      provider.totalPendingBuildingSalesMen
                                          .toString(),
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        color: blue32AD,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 6),
                                    child: Text(
                                      (provider.totalDeliveredBuildingSalesMen +
                                              provider
                                                  .totalCancelledBuildingsSalesMen)
                                          .toString(),
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        color: green34C7,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 6),
                                    child: Text(
                                      provider.totalBuildingsSalesMen
                                          .toString(),
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.inter(
                                        color: black1111,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                Consumer<SalesManagerMainProvider>(
                  builder: (context15, provider, _) {
                    if (provider.pendingProgressItemsSalesMen.isEmpty ||
                        provider.cancelledProgressItemsSalesMen.isEmpty ||
                        provider.deliveredProgressItemsSalesMen.isEmpty) {
                      return Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5);
                    }

                    return ListView.separated(
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemCount: productType.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (_, index) {
                        if (provider.totalProgressItemsSalesMen[index] <= 0.0) {
                          return const SizedBox.shrink();
                        }

                        final currentDelivered =
                            provider.deliveredProgressItemsSalesMen[index];
                        final currentCancelled =
                            provider.cancelledProgressItemsSalesMen[index];
                        final currentPending =
                            provider.pendingProgressItemsSalesMen[index];

                        return Container(
                          width: width,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            children: [
                              // icon + label column
                              SizedBox(
                                width: 50,
                                child: Column(
                                  children: [
                                    Image.asset(listItems[index],
                                        scale: 3.9, color: blue2C3F),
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

                              // 3-column table
                              Expanded(
                                child: Table(
                                  border: TableBorder.all(
                                    color: Colors.grey.shade300,
                                    width: 1,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  columnWidths: const {
                                    0: FlexColumnWidth(1),
                                    1: FlexColumnWidth(1),
                                    2: FlexColumnWidth(1),
                                  },
                                  children: [
                                    TableRow(
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade50,
                                      ),
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4),
                                          child: Text(
                                            'Pending',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4),
                                          child: Text(
                                            'Delivered',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4),
                                          child: Text(
                                            'Cancelled',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: grey5454,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    TableRow(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6),
                                          child: Text(
                                            currentPending.toString(),
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: blue32AD,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6),
                                          child: Text(
                                            currentDelivered.toString(),
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: green34C7,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6),
                                          child: Text(
                                            currentCancelled.toString(),
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.inter(
                                              color: redFF3B30,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),

                // Consumer<SalesManagerMainProvider>(
                //   builder: (context15, provider, _) {
                //     if (provider.pendingProgressItemsSalesMen.isEmpty ||
                //         provider.cancelledProgressItemsSalesMen.isEmpty ||
                //         provider.deliveredProgressItemsSalesMen.isEmpty) {
                //       return Image.asset('assets/loading.gif', scale: 4.5);
                //     }
                //
                //     return ListView.separated(
                //       separatorBuilder: (_, __) => const SizedBox(height: 10),
                //       itemCount: productType.length,
                //       shrinkWrap: true,
                //       physics: const NeverScrollableScrollPhysics(),
                //       itemBuilder: (_, index) {
                //         if (provider.totalProgressItemsSalesMen[index] <= 0.0) {
                //           return const SizedBox.shrink();
                //         }
                //
                //         // Get original values
                //         final currentDelivered = provider.deliveredProgressItemsSalesMen[index];
                //         final currentCancelled = provider.cancelledProgressItemsSalesMen[index];
                //         final currentPending = provider.pendingProgressItemsSalesMen[index];
                //
                //         // Calculate minimum value for 5% width
                //         final total = currentDelivered + currentCancelled + currentPending;
                //
                //         final minValueFor8Percent = total * 0.08;
                //
                //         final adjustedCancelled = currentCancelled > 0 && currentCancelled < minValueFor8Percent
                //             ? minValueFor8Percent
                //             : currentCancelled;
                //
                //         // Build chart data with adjusted value
                //         final chartData = [
                //           ChartData(
                //             delivered: currentDelivered,
                //             cancelled: adjustedCancelled.toInt(),
                //             pending: currentPending,
                //           ),
                //         ];
                //
                //         // Check which segments exist
                //         bool hasDelivered = currentDelivered > 0;
                //         bool hasCancelled = currentCancelled > 0;
                //         bool hasPending = currentPending > 0;
                //
                //         // Determine if only one segment exists
                //         bool onlyDelivered = hasDelivered && !hasCancelled && !hasPending;
                //         bool onlyCancelled = !hasDelivered && hasCancelled && !hasPending;
                //         bool onlyPending = !hasDelivered && !hasCancelled && hasPending;
                //
                //         return Container(
                //           width: width,
                //           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                //           decoration: BoxDecoration(
                //             borderRadius: BorderRadius.circular(6),
                //             color: whiteFFFF,
                //           ),
                //           child: Row(
                //             children: [
                //               SizedBox(
                //                 width: 50,
                //                 child: Column(
                //                   children: [
                //                     Image.asset(listItems[index], scale: 3.9, color: blue2C3F),
                //                     const SizedBox(height: 3),
                //                     Text(
                //                       productType[index],
                //                       style: GoogleFonts.inter(
                //                         color: grey5454,
                //                         fontWeight: FontWeight.w500,
                //                         fontSize: 7.34,
                //                       ),
                //                       maxLines: 1,
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //               const SizedBox(width: 10),
                //
                //               SizedBox(
                //                 width: MediaQuery.of(context).size.width * 0.54,
                //                 height: 36,
                //                 child: SfCartesianChart(
                //                   margin: EdgeInsets.zero,
                //                   plotAreaBorderWidth: 0,
                //                   primaryXAxis: const CategoryAxis(isVisible: false),
                //                   primaryYAxis: const NumericAxis(isVisible: false, maximum: 100),
                //                   series: <CartesianSeries>[
                //                     StackedBar100Series<ChartData, String>(
                //                       dataSource: chartData,
                //                       xValueMapper: (ChartData d, _) => '',
                //                       yValueMapper: (ChartData d, _) => d.delivered,
                //                       pointColorMapper: (_, __) => green34C7,
                //                       borderRadius: onlyDelivered
                //                           ? BorderRadius.circular(4)
                //                           : const BorderRadius.horizontal(left: Radius.circular(4)),
                //                       dataLabelSettings: DataLabelSettings(
                //                         isVisible: hasDelivered,
                //                         showZeroValue: false,
                //                         labelPosition: ChartDataLabelPosition.outside,
                //                         labelAlignment: ChartDataLabelAlignment.middle,
                //                         textStyle: GoogleFonts.inter(
                //                           color: whiteFFFF,
                //                           fontWeight: FontWeight.w600,
                //                           fontSize: 8,
                //                         ),
                //                       ),
                //                     ),
                //
                //                     StackedBar100Series<ChartData, String>(
                //                       dataSource: chartData,
                //                       xValueMapper: (ChartData d, _) => '',
                //                       yValueMapper: (ChartData d, _) => d.cancelled,
                //                       pointColorMapper: (_, __) => Colors.red.shade400,
                //                       borderRadius: onlyCancelled
                //                           ? BorderRadius.circular(4)
                //                           : BorderRadius.zero,
                //                       dataLabelSettings: DataLabelSettings(
                //                         isVisible: hasCancelled,
                //                         showZeroValue: false,
                //                         labelPosition: ChartDataLabelPosition.inside,
                //                         labelAlignment: ChartDataLabelAlignment.middle,
                //                         textStyle: GoogleFonts.inter(
                //                           color: whiteFFFF,
                //                           fontWeight: FontWeight.w600,
                //                           fontSize: 2,
                //                         ),
                //                       ),
                //                     ),
                //
                //                     StackedBar100Series<ChartData, String>(
                //                       dataSource: chartData,
                //                       xValueMapper: (ChartData d, _) => '',
                //                       yValueMapper: (ChartData d, _) => d.pending,
                //                       pointColorMapper: (_, __) => blue32AD,
                //                       borderRadius: onlyPending
                //                           ? BorderRadius.circular(4)
                //                           : const BorderRadius.horizontal(right: Radius.circular(4)),
                //                       dataLabelSettings: DataLabelSettings(
                //                         isVisible: hasPending,
                //                         showZeroValue: false,
                //                         labelPosition: ChartDataLabelPosition.outside,
                //                         labelAlignment: ChartDataLabelAlignment.middle,
                //                         textStyle: GoogleFonts.inter(
                //                           color: whiteFFFF,
                //                           fontWeight: FontWeight.w600,
                //                           fontSize: 8,
                //                         ),
                //                       ),
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //
                //               const SizedBox(width: 5),
                //               Container(
                //                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                //                 decoration: BoxDecoration(
                //                   borderRadius: BorderRadius.circular(5),
                //                   color: blueDBF3,
                //                 ),
                //                 child: Text(
                //                   provider.totalProgressItemsSalesMen[index].toString(),
                //                   style: GoogleFonts.inter(
                //                     color: black1111,
                //                     fontWeight: FontWeight.w500,
                //                     fontSize: 12,
                //                   ),
                //                 ),
                //               ),
                //             ],
                //           ),
                //         );
                //       },
                //     );
                //   },
                // ),

                sizedBoxHT20,
                InkWell(
                  onTap: () async {
                    print("tapped............. ${widget.from}");
                    if (widget.from == "salesMen") {
                      final managerProviderServive =
                          Provider.of<SalesManagerHomeScreenProvider>(context,
                              listen: false);
                      await managerProviderServive
                          .fetchServiceAgreementsForSalesMan(
                        DateTime.now(),
                        'salesman',
                        widget.staffRoutes,
                        agreementType: "NEW",
                        staffId: widget.staffId,
                      );
                    }

                    callNext(
                        ServiceAgreementScreenForSalesManager(
                          route: widget.staffRoutes,
                          userId: widget.addedById,
                          userName: widget.addedByName,
                          userPhone: widget.addedByPhone,
                          staffId: widget.staffId,
                          from: "salesman",
                        ),
                        context);

                    // if(widget.from == "salesMen"){
                    //   await managerProviderServive.fetchServiceAgreementsForSalesMan(
                    //     DateTime.now(),
                    //       widget.staffRoutes,
                    //     agreementType: "NEW",
                    //     staffId: widget.staffId,
                    //   );
                    //   callNext(ServiceAgreementScreenForSalesManager(route:widget.staffRoutes,
                    //     userId: widget.addedById,userName: widget.addedByName,userPhone: widget.addedByPhone,staffId: widget.staffId,from: "salesMen",), context);
                    // }
                    // else if(widget.from == "route"){
                    //   await managerProviderServive.fetchServiceAgreementsForSalesMan(
                    //     DateTime.now(),
                    //     widget.staffRoutes,
                    //     agreementType: "NEW",
                    //     staffId: widget.staffId,
                    //   );
                    //   callNext(ServiceAgreementScreenForSalesManager(route:widget.staffRoutes,
                    //     userId: widget.addedById,userName: widget.addedByName,userPhone: widget.addedByPhone,from: "route", staffId: '',), context);
                    // }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 13),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/agreement.png",
                          scale: 3.6,
                        ),
                        const SizedBox(width: 7),
                        Consumer<SalesManagerHomeScreenProvider>(
                            builder: (context1, value, child) {
                          return Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  value.salesmanServiceAgreementsCount
                                      .toString(),
                                  style: GoogleFonts.inter(
                                    color: black1111,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  "Service Agreements",
                                  style: GoogleFonts.inter(
                                    color: grey5454,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 9,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        Icon(Icons.arrow_forward_ios,
                            size: 14, color: grey5454), // Moved outside Column
                      ],
                    ),
                  ),
                ),
                sizedBoxHT18,
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 16),
                  // height: height / 7,
                  width: width / 1,
                  decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(13)),
                  child: SizedBox(
                    height: 90,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Consumer<DriverProvider>(
                              builder: (context22, value22, child) {
                            return Consumer<SalesManagerMainProvider>(
                                builder: (context11, value11, child) {
                              return InkWell(
                                onTap: () async {
                                  // value11.fetchSalesMenStatus(widget.routeId??'');
                                  value11.fetchDailyClosingStatus(
                                      widget.routeId ?? '',
                                      widget.staffRegionId);
                                  value22
                                      .fetchDriverStatus(widget.routeId ?? '');
                                  print(
                                      "routeId............${widget.routeId ?? ''}");
                                  print(
                                      "regionid............${widget.staffRegionId}");
                                  value22.getDamageDataForSalesManager(
                                      widget.routeId ?? '');
                                  value11.fetchAccountClosingStatusSalesMen(
                                      widget.staffId);
                                  callNext(
                                      VehicleStatusForSalesMen(
                                        addedByName: widget.addedByName,
                                        addedById: widget.addedById,
                                        addedByPhone: widget.addedByPhone,
                                        userRoute: widget.staffRoutes,
                                        regionId: widget.staffRegionId,
                                        routeId: widget.routeId ?? '',
                                      ),
                                      context);
                                },
                                child: _buildIconColumn(
                                  iconWidget: Image.asset(
                                    "assets/icons/vehicleStatus_icon.png",
                                    scale: 2,
                                  ),
                                  label: "Vehicle\n Status",
                                ),
                              );
                            });
                          }),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              print(widget.staffRegionId + "staffRegionId");
                              final provider =
                                  Provider.of<SalesManagerMainProvider>(context,
                                      listen: false);
                              // if (widget.staffId != null) {
                              // print("Selected Staff ID: ${executive!.staffId}");
                              // print("Is Sales Executive: $isSalesExecutive");
                              // print("Is Sales Men: $isSalesMen");
                              print(widget.staffId + "idididdidid");
                              print(widget.staffRoutes + "route salesMen");

                              provider.getCustomers(widget.staffId!, false,
                                  widget.staffRegionId, 'SAVED');
                              provider.getExecutiveCounts(
                                  widget.staffId, widget.staffRegionId);
                              // }
                              callNext(
                                  CustomersSalesman_salesManager(
                                    addedById: widget.addedById,
                                    addedByName: widget.addedByName,
                                    addedByPhone: widget.addedByPhone,
                                    staffRoute: widget.staffRoutes,
                                    staffId: widget.staffId,
                                    staffRegion: widget.staffRegionId,
                                  ),
                                  context);
                            },
                            child: _buildIconColumn(
                              iconWidget: Icon(Icons.person_2_outlined,
                                  color: Colors.white),
                              label: "Customers",
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          child: Consumer<SaleReportScreenProvider>(
                              builder: (context12, salesReportPro, child) {
                            return InkWell(
                              onTap: () {
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                DateTime endDate = firstDate.add(const Duration(
                                    hours: 23, seconds: 59, minutes: 59));
                                salesReportPro.setSalesDashboardDateDefault();
                                salesReportPro.fetchDashboardReportForSalesman(
                                    widget.staffId, firstDate, endDate);
                                salesReportPro.selectCategory('Dashboard');
                                callNext(
                                    SalesReportScreen(
                                      userId: widget.staffId,
                                      route: widget.staffRoutes,
                                      fromWhere: 'SALES_MANAGER',
                                    ),
                                    context);
                              },
                              child: _buildIconColumn(
                                iconWidget: Image.asset(
                                  "assets/icons/salesReport_Icon.png",
                                  width: 24,
                                  height: 24,
                                ),
                                label: "Report",
                              ),
                            );
                          }),
                        ),
                        const SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          child: Consumer2<SaleReportScreenProvider,
                                  SalesManagerMainProvider>(
                              builder:
                                  (context12, salesReportPro, value, child) {
                            return InkWell(
                              onTap: () async {
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                DateTime endDate = firstDate.add(const Duration(
                                    hours: 23, seconds: 59, minutes: 59));
                                SalesExecutiveScreenProvider salesExPro =
                                    Provider.of<SalesExecutiveScreenProvider>(
                                        context,
                                        listen: false);
                                salesExPro.setPhoneOrderCategory('Pending');
                                salesReportPro.setSalesDashboardDateDefault();
                                // salesReportPro.fetchDashboardReportForSalesman(widget.staffId,firstDate,endDate);
                                salesReportPro.selectCategory('Dashboard');
                                value.fetchPhoneOrdersForSalesMan(
                                    widget.staffRoutes,
                                    'PENDING',
                                    widget.staffId);
                                callNext(
                                    PhoneOrdersScreen(
                                        userName: widget.addedByName,
                                        userId: widget.staffId,
                                        userPhone: widget.addedByPhone,
                                        userDesignation: 'SALESMAN',
                                        route: widget.staffRoutes,
                                        from: 'Salesman',
                                        whereFrom: ''),
                                    context);
                                await value
                                    .markOrdersAsViewedForSm(widget.addedById);
                              },
                              child: _buildIconColumn(
                                iconWidget: Stack(
                                  alignment: Alignment.topRight,
                                  children: [
                                    const Center(
                                        child: Icon(Icons.phone,
                                            color: Colors.white)),
                                    Consumer<SalesManProvider>(builder:
                                        (context12, salesManPro, child) {
                                      return StreamBuilder<int>(
                                          stream: salesManPro
                                              .getNotViewedPendingOrdersStreamSalesMan(
                                                  widget.staffRoutes,
                                                  widget.staffRegionId,
                                                  widget.addedById),
                                          initialData: 0,
                                          builder: (context, snapshot) {
                                            int notViewedCount =
                                                snapshot.data ?? 0;
                                            return notViewedCount > 0
                                                ? Positioned(
                                                    right: 2,
                                                    top: -2,
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              3),
                                                      decoration:
                                                          const BoxDecoration(
                                                        color: Colors.red,
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Text(
                                                        notViewedCount
                                                            .toString(),
                                                        style: const TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 8),
                                                      ),
                                                    ),
                                                  )
                                                : const SizedBox.shrink();
                                          });
                                    }),
                                  ],
                                ),
                                label: "Phone\nOrders",
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,
                Consumer<SalesManagerMainProvider>(
                    builder: (context58, smMainPro, child) {
                  return CustomTabBarThree(
                    showServiceTab: false,
                    onCategorySelected: (category) =>
                        _debouncedCategoryChange(category, phoneOrderProvider),
                    customersCount: smMainPro.buildingCustomerCount.toString(),
                  );
                }),

                sizedBoxHT10,
                SearchBar_Widget(
                  label: "Search",
                  onChanged: _onSearchChanged,
                  controller: _searchController,
                ),
                // sizedBoxHT28,
                sizedBoxHT18,

                Consumer<SalesmanProvider_SalesManager>(
                    builder: (context55, provider, child) {
                  return FutureBuilder<Widget>(
                    future: contentFuture,
                    builder:
                        (BuildContext context, AsyncSnapshot<Widget> snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                            child: Padding(
                          padding: EdgeInsets.only(top: 20),
                          child: CircularProgressIndicator(),
                        ));
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      } else if (!snapshot.hasData) {
                        return Center(child: Text('No data available.'));
                      } else {
                        return snapshot.data!;
                      }
                    },
                  );
                }),
              ],
            ),
          )),
        ));
  }

  // Future<Widget> getContentForSelectedCategory(
  //     String categoryn, String id, String region,BuildContext context) async {
  //
  //   final salesmanProvider = Provider.of<SalesManagerMainProvider>(context, listen: false);
  //   bool showPhoneOrderButton = categoryn != "Pending" && categoryn != "Cancelled";
  //   DateTime day = DateTime.now();
  //   DateTime firstDate = DateTime(day.year, day.month, day.day);
  //   DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
  //
  //   try {
  //     switch (categoryn) {
  //       case "Pending":
  //         print('Fetching Pending data for ID: $id');
  //         await salesmanProvider.fetchRequiredBottlesForPendingBuilding(firstDate, endDate, id,region);
  //         if (salesmanProvider.filterSalesBuildingsSMData == null ||
  //             salesmanProvider.filterSalesBuildingsSMData!.buildings.isEmpty) {
  //           print('No buildings fetched for Pending');
  //           return const Center(child: Text('No pending buildings available'));
  //         }
  //         return PendingSalesmenList_Salesmanager(
  //           addedByPhone: widget.addedByPhone,
  //           addedById: widget.addedById,
  //           addedByName: widget.addedByName,
  //           addedRegion: widget.addedRegion,
  //         );
  //       case "Completed":
  //         await salesmanProvider.fetchRequiredBottlesForCompleteBuilding(firstDate, endDate, id,region);
  //         if (salesmanProvider.filterSalesBuildingsSMData?.buildings.isNotEmpty ?? false) {
  //           salesmanProvider.collapseAllBuildings();
  //         }
  //         return completedSalesmenList_salesmanager(
  //           addedByPhone: widget.addedByPhone,
  //           addedById: widget.addedById,
  //           addedByName: widget.addedByName,
  //           addedRegion: widget.addedRegion,
  //         );
  //       case "Cancelled":
  //         await salesmanProvider.fetchCancelledForBuilding(firstDate, endDate, );
  //         if (salesmanProvider.filterSalesBuildingsSMData?.buildings.isNotEmpty ?? false) {
  //           salesmanProvider.collapseAllBuildings();
  //         }
  //         return cancelledOrderList_salesmenSalesmanager(
  //           addedByPhone: widget.addedByPhone,
  //           addedById: widget.addedById,
  //           addedByName: widget.addedByName,
  //           addedRegion: widget.addedRegion,
  //         );
  //       default:
  //         print('Unknown category: $categoryn');
  //         return const Center(child: Text('No Orders Available'));
  //     }
  //   } catch (e, st) {
  //     print('Error in getContentForSelectedCategory for $categoryn: $e\n$st');
  //     return const Center(child: Text('Error loading data'));
  //   }
  // }
  Future<Widget> getContentForSelectedCategory(
      String categoryn,
      String id,
      String staffId,
      String regionId,
      String routeId,
      String route,
      String section,
      BuildContext context,
      DateTime selectedDate) async {
    final salesmanProvider =
        Provider.of<SalesManagerMainProvider>(context, listen: false);
    bool showPhoneOrderButton =
        categoryn != "Pending" && categoryn != "Cancelled";

    // Use the selectedDate for filtering
    DateTime firstDate =
        DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
    DateTime endDate =
        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    try {
      switch (categoryn) {
        case "Pending":
          print('Fetching Pending data for ID: $id');
          await salesmanProvider.fetchRequiredBottlesForPendingBuilding(
              firstDate, endDate, id, regionId, routeId, route, section);
          if (salesmanProvider.filterSalesBuildingsSMData == null ||
              salesmanProvider.filterSalesBuildingsSMData!.buildings.isEmpty) {
            print('No buildings fetched for Pending');
            return const Center(child: Text('No pending buildings available'));
          }
          return PendingSalesmenList_Salesmanager(
            addedByPhone: widget.addedByPhone,
            addedById: widget.addedById,
            addedByName: widget.addedByName,
            addedRegion: widget.addedRegion,
            userJobRole: '',
          );
        case "Completed":
          await salesmanProvider.fetchRequiredBottlesForCompleteBuilding(
              firstDate, endDate, staffId, regionId, routeId, route, section);
          if (salesmanProvider
                  .filterSalesBuildingsSMData?.buildings.isNotEmpty ??
              false) {
            salesmanProvider.collapseAllBuildings();
          }
          return completedSalesmenList_salesmanager(
            addedByPhone: widget.addedByPhone,
            addedById: widget.addedById,
            addedByName: widget.addedByName,
            addedRegion: widget.addedRegion,
          );
        case "Cancelled":
          await salesmanProvider.fetchCancelledForBuilding(
              firstDate, endDate, staffId, regionId, routeId, route, section);
          if (salesmanProvider
                  .filterSalesBuildingsSMData?.buildings.isNotEmpty ??
              false) {
            salesmanProvider.collapseAllBuildings();
          }
          return cancelledOrderList_salesmenSalesmanager(
            addedByPhone: widget.addedByPhone,
            addedById: widget.addedById,
            addedByName: widget.addedByName,
            addedRegion: widget.addedRegion,
          );
        default:
          print('Unknown category: $categoryn');
          return const Center(child: Text('No Orders Available'));
      }
    } catch (e, st) {
      print('Error in getContentForSelectedCategory for $categoryn: $e\n$st');
      return const Center(child: Text('Error loading data'));
    }
  }
}

AlertDialog _buildOptimizedRouteChangeDialog(
    BuildContext context, String id, String route, String region, from) {
  return AlertDialog(
    backgroundColor: whiteF4F4,
    insetPadding: const EdgeInsets.symmetric(horizontal: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
    content: Container(
      width: 400,
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Consumer<SalesManagerMainProvider>(
          builder: (context58, value, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomDropDownButton(
              items: value.routeNumberChange,
              initialValue:
                  value.changeroutes.isNotEmpty ? value.changeroutes : null,
              onChanged: (selected) {
                if (selected != null) {
                  print("Route Selected: $selected");
                  value.setChangeRoutes(selected);
                }
              },
              label: 'Select Route',
              title: 'Change to',
              textColor: black1111,
            ),
            sizedBoxHT10,
            CustomDropDownButton(
              items: const ['Section A', 'Section B'],
              initialValue:
                  value.changeSection.isNotEmpty ? value.changeSection : null,
              label: 'Section A',
              title: 'Building Section',
              textColor: black1111,
              onChanged: (selected) {
                if (selected != null) {
                  print("Section Selected: $selected");
                  value.setChangeSection(selected);
                }
              },
            ),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton_Widget(
                    text: 'Cancel',
                    onPressed: () {
                      back(context);
                    },
                  ),
                ),
                sizedBoxWT5,
                Expanded(
                  child: PrimaryButton_Widget(
                    text: 'Confirm',
                    onPressed: () async {
                      showDialog(
                          context: context,
                          builder: (_) =>
                              const Center(child: CircularProgressIndicator()));
                      await value.updateStaffRoute(staffId: id);

                      value.getActiveAndVacationCount(region, "Salesman");
                      // value.getExecutivesForRoute(route);
                      // value.salesMenForRouteSelect(route);
                      // value.driverForRouteSelect(route);
                      if (from == "route") {
                        back(context);
                        back(context);
                        back(context);
                        back(context);
                      } else {
                        back(context);
                        back(context);
                        back(context);
                      }

                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          backgroundColor: Colors.green,
                          content: Text('Route updated')));
                    },
                  ),
                )
              ],
            ),
          ],
        );
      }),
    ),
  );
}

Widget _buildIconColumn({required Widget iconWidget, required String label}) {
  return Column(
    children: [
      Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(child: iconWidget),
      ),
      SizedBox(height: 5),
      Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 10, color: Colors.black),
      ),
    ],
  );
}

Widget _buildStatusItem(Color color, String label) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        height: 12,
        width: 12,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: color == Colors.white
              ? Border.all(color: black0000.withOpacity(0.04), width: 1)
              : null,
        ),
      ),
      const SizedBox(width: 3),
      Text(
        label,
        style: GoogleFonts.inter(
          color: grey5454,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      )
    ],
  );
}

Widget _buildStatusLegend() {
  return Row(
    children: [
      //_buildStatusItem(Colors.lightBlueAccent.withOpacity(0.18), "Total"),
      sizedBoxWT10,
      _buildStatusItem(green34C7, "Delivered"),
      sizedBoxWT10,
      _buildStatusItem(blue32AD, "Pending"),
      sizedBoxWT10,
      _buildStatusItem(redFF3B30, "Cancelled"),
    ],
  );
}
