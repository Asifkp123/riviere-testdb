import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_salesExecutive_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/transferReportForDriver.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/customerDetailScreenForSalesExective.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/calendarBox_Widget.dart';
import '../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Driver/Provider/Driver_provider.dart';
import '../../../../Driver/views/salesmanAssigned/views/salesmanAssigned_Home/salesmanAssigned_Homescreen.dart';
import '../../../../Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../Sales Executive/views/salesReportScreen/reports_Screen.dart';
import '../../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import '../../../../Store Operator/modals/class.dart';
import '../../../controllers/Salesman/salesmanController_SalesManager.dart';
import '../../../controllers/salesExecutiveScreenController.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../salesExecutiveScreen/Customers/Customers_salesexecutive.dart';
import '../../salesExecutiveScreen/phone_orders_screen.dart';
import '../../salesExecutiveScreen/salesExecutiveReportScreen/salesExecutiveReports_Screen.dart';
import '../../salesExecutiveScreen/vehicle_status.dart';
import '../../salesExecutiveScreen/widgets/customtabbar_for_salesenquiries.dart';
import 'StatisticsView/salesManagerDriverAssigned.dart';
import 'customers_for_route.dart';

class SaleExecutiveForRoute extends StatefulWidget {
  final String userId;
  final StaffDetailsClass? executive;
  final bool isSalesMen;
  final bool isSalesExecutive;
  final bool isDriver;
  final String route;
  final String regionId;
  final int? damageCount;
  final String? routeId;
  final String? staffId;
  SaleExecutiveForRoute({
    super.key,
    required this.userId,
    this.executive,
    this.isSalesMen = false,
    this.isSalesExecutive = false,
    this.isDriver = false,
    required this.route,
    required this.regionId,
     this.damageCount,
     this.routeId,
     this.staffId,
  });

  @override
  State<SaleExecutiveForRoute> createState() => _SaleExecutiveForRouteState();
}

class _SaleExecutiveForRouteState extends State<SaleExecutiveForRoute> {
  List<String> PetBottlesImages = [
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
  ];

  List<double> scales = [
    3,
    2.6,
    2.3,
    1,
  ];
  DateTime selectedDate = DateTime.now(); // Define this in your State class
  DateTime currentMonth =  DateTime.now();
  final ScrollController scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);
    _searchController.text = provider.searchQuery;
    _searchController.addListener(() {
      if (_debounce?.isActive ?? false) _debounce!.cancel();
      _debounce = Timer(const Duration(milliseconds: 300), () {
        provider.searchDriverEnquiry(_searchController.text);
      });
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;


    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: widget.isSalesExecutive
            ? "Sale Executive"
            : widget.isSalesMen
                ? "Sales Man"
                : widget.isDriver
                    ? "Driver"
                    : "Staff Details",
        fontSize: 16,
        fontWeight: wt600,
      ),
      body: SafeArea(
        child: GestureDetector(
        onTap: () {
            _searchFocusNode.unfocus(); // Dismiss keyboard on tap outside
            },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: SingleChildScrollView(
              child: Consumer<SalesExecutiveScreenProvider>(
                  builder: (context, value, child) {
                void showChangeRouteDialog(BuildContext context) {
        
                  showDialog(
                    context: context,
                    builder: (BuildContext dialogContext) {
                      return _buildOptimizedRouteChangeDialog(
                          dialogContext, widget.executive!.staffId,widget.route);
                    },
                  );
                }
          
                String selectedCategory = value.selectedCategory;
          
                return Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 14),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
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
                                  child: widget.executive!.settingsimage != null
                                      ? ClipRRect(
                                    borderRadius: BorderRadius.circular(17),
                                    child: Image(
                                      image: widget.executive!.settingsimage!,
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
                                        // crossAxisAlignment: CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(
                                                width:width/3.5,
                                                child: Text_Widget(
                                                  text: widget.executive!.staffName,
                                                  fontSize: 13,
                                                  fontweight: FontWeight.w500,
                                                  color: black1111,
                                                ),
                                              ),
                                              RichText(
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: "EMP ID ",
                                                      style: GoogleFonts.poppins(
                                                        fontSize: 9,
                                                        color: grey5454,
                                                        fontWeight:
                                                            FontWeight.w400,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text:  widget.executive!.staffEmployeeId,
                                                      style: GoogleFonts.poppins(
                                                        fontSize: 11,
                                                        color: blue008E,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Text_Widget(
                                                text: widget.executive!.staffPhoneNumber,
                                                fontSize: 9,
                                                fontweight: FontWeight.w400,
                                                color: grey5454,
                                              ),
                                              Text_Widget(
                                                text: widget.executive!.staffEmiratesId,
                                                fontSize: 9,
                                                fontweight: FontWeight.w400,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                          Flexible(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                // InkWell(
                                                //   onTap: () {
                                                //     callNext(
                                                //         EditSalesExecutiveForRoute(),
                                                //         context);
                                                //   },
                                                //   child: Image.asset(
                                                //     "assets/images/edits.png",
                                                //     scale: 4,
                                                //   ),
                                                // ),
        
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
                                                          BorderRadius.circular(
                                                              30),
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
                                                        Text_Widget(
                                                          text: 'Change',
                                                          fontSize: 14,
                                                          fontweight: wt500,
                                                          color: blue3F9D,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                sizedBoxHT10,
                                                Consumer<SalesExecutiveScreenProvider>(
                                                    builder:
                                                        (context, lValue, child) {
                                                  return Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
        
                                                      InkWell(
                                                        onTap: () {
                                                          final double latitude =
                                                              double.tryParse(widget.executive!
                                                                      .stafflatitude
                                                                      .toString()) ??
                                                                  0.0;
                                                          final double longitude =
                                                              double.tryParse(widget.executive!
                                                                      .stafflongitude
                                                                      .toString()) ??
                                                                  0.0;
        
                                                          launchMaps(latitude,
                                                              longitude);
                                                        },
                                                        child: Image.asset(
                                                          'assets/mapButton.png',
                                                          scale: 3,
                                                        ),
                                                      ),
                                                      InkWell(
                                                        onTap: () {
                                                          whatsappLaunch(number:widget.executive!.staffPhoneNumber, message: '');
                                                        },
                                                        child: Image.asset(
                                                          'assets/whatsAppButton.png',
                                                          scale: 3,
                                                        ),
                                                      ),
                                                      InkWell(
                                                        onTap: () {
                                                          launchUrl(Uri.parse("tel://${widget.executive!.staffPhoneNumber}"));
                                                        },
                                                        child: Image.asset(
                                                          'assets/callButton.png',
                                                          scale: 2.8,
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                }),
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
                            sizedBoxHT10,
                            widget.executive!.vacationCustomer=="On Vacation"?
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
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
                            ):  SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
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
                                        if (widget.executive != null && widget.executive!.staffRoute != null)
                                          ...widget.executive!.staffRoute.map(
                                                (route) => Padding(
                                                  padding: const EdgeInsets.only(right: 1.0),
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
                                                ),
                                          ).toList(),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
        
        
                          ],
                        ),
                      ),
                    ),
                    sizedBoxHT16,
                    !widget.isDriver
                        ? Column(
                            children: [
                              Consumer2<SalesExecutiveScreenProvider, SalesManagerMainProvider>(
                                builder: (context, provider, managerPro, _) {
                                  return provider.selectedCategory == "Sales"
                                      ? const SizedBox.shrink()
                                      : Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: grey.withOpacity(0.1),
                                          spreadRadius: 0,
                                          blurRadius: 2,
                                          offset: const Offset(0, 0),
                                        ),
                                      ],
                                    ),
                                    child:  buildHorizontalCalendar(
                                      context: context,
                                      staffRegion: widget.route,
                                      selectedDate: selectedDate,
                                      currentMonth: currentMonth,
                                      scrollController: scrollController,
                                      onMonthChanged: (DateTime newMonth) {
                                        setState(() {
                                          currentMonth = newMonth;
                                          // selectedDate = DateTime(newMonth.year, newMonth.month, 1);
                                        });
                                        // managerPro.filterEnquiriesByDate(selectedDate);
                                      },
                                      onDateSelected: (DateTime date) {
                                        setState(() {
                                          selectedDate = date;
                                        });
                                        managerPro.filterEnquiriesByDate(date);
                                      },
                                    )
          
          
          
                                  );
                                },
                              ),
          
          
                              ///report,customers
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 18),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: whiteFFFF,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Consumer<SaleReportScreenProvider>(
                                          builder:
                                              (context12, salesReportPro, child) {
                                        return _buildColumn(
                                            "Report",
                                            "assets/images/lab_profile.png",
                                            width,
                                            context, () {
                                          DateTime day = DateTime.now();
                                          DateTime firstDate = DateTime(
                                              day.year, day.month, day.day);
                                          DateTime endDate = firstDate.add(
                                              const Duration(
                                                  hours: 23,
                                                  seconds: 59,
                                                  minutes: 59));
                                          salesReportPro
                                              .setSalesDashboardDateDefault();
                                          salesReportPro
                                              .fetchDashboardReportForSalesman(
                                                  widget.executive!.staffId,
                                                  firstDate,
                                                  endDate);
                                          salesReportPro
                                              .selectCategory('Dashboard');
                                          // callNext(ReportScreen(userId: executive!.staffId, fromWhere: 'SALES_MANAGER',), context);
                                          callNext(
                                              SalesReportScreen(
                                                userId: widget.executive!.staffId,
                                                route: widget.executive!.staffRoute.first,
                                                fromWhere: 'SALES_MANAGER',
                                              ),
                                              context);
                                          // callNext(const SalesExecutiveReportScreen(), context);
                                        });
                                      }),
                                    ),
                                    sizedBoxWT5,
                                    widget.isDriver
                                        ? SizedBox()
                                        : Expanded(
                                            child: _buildColumn(
                                                "Referrals",
                                                "assets/images/user-group.png",
                                                width,
                                                context, () {
                                              final provider = Provider.of<
                                                      SalesManagerMainProvider>(
                                                  context,
                                                  listen: false);
                                              if (widget.executive != null &&
                                                  widget.executive!.staffId != null) {
                                                // print("Selected Staff ID: ${executive!.staffId}");
                                                // print("Is Sales Executive: $isSalesExecutive");
                                                // print("Is Sales Men: $isSalesMen");
                                                provider.getCustomersExecutive( widget.executive!.staffId!);
                                                // provider.getCustomers(
                                                //     widget.executive!.staffId!,
                                                //     widget.isSalesExecutive,
                                                //     widget.executive!.staffRegionId,'');
                                              }
                                              callNext(
                                                  CustomersForRoute(
                                                    executive: widget.executive,
                                                    isSalesExecutive:
                                                        widget.isSalesExecutive,
                                                    isSalesMen: widget.isSalesMen,
                                                  ),
                                                  context);
                                            }),
                                          ),
                                  ],
                                ),
                              ),
                              sizedBoxHT12,
                              Consumer<SalesManagerMainProvider>(
                                builder: (context, provider, _) {
                                  return CustomtabbarForSalesenquiries(
                                    onCategorySelected: (category) {
                                      print(category);
                                      print('category');
                                      value.onCategorySelected(category);
                                      _searchController.clear();
                                      provider.searchDriverEnquiry('');
                                      provider.setNeedsDataRefresh(true); // Trigger data refresh
                                    },
                                    EnquiriesCount: provider.enquiriesCount,
                                    Follow_UpCount: provider.followUpCount,
                                    SalesCount: provider.salesCount,
                                  );
                                },
                              ),
          
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Consumer<SalesManagerMainProvider>(
                                builder: (context, provider, _) {
                                  return SearchBar_Widget(
                                    label: "Search",
                                    length: width / 1.28,
                                    controller: _searchController,
                                    focusNode: _searchFocusNode,
                                    onChanged: (value) {
                                      provider.searchDriverEnquiry(value);
                                    },
                                  );
                                }),
                            // const CalenderBox_Widget(
                            //   iconColor: blue3F9D,
                            // )
                          ],
                        ),
                        sizedBoxHT12,
                              // Expanded(
                              //   child: ListView.builder(
                              //     itemCount: provider.buildingSettingsList.length,
                              //     itemBuilder: (context, index) {
                              //       final building = provider.buildingSettingsList[index];
                              //       final number = int.parse(building.buildingNumber);
                              //       final currentSection = provider.getSection(number);
                              //
                              //       Color cardColor = Colors.black;
                              //
                              //
                              //       AlignmentGeometry alignment = Alignment.center;
                              //       if (currentSection == "A") {
                              //         alignment = Alignment.centerLeft;
                              //       } else if (currentSection == "B") {
                              //         alignment = Alignment.centerRight;
                              //       }
                              //
                              //       return Padding(
                              //         padding: const EdgeInsets.only(bottom: 8.0),
                              //         child: Align(
                              //           alignment: alignment,
                              //           child: Dismissible(
                              //             key: Key("building_$number"),
                              //             direction: DismissDirection.horizontal,
                              //
                              //             // Swipe section ................................
                              //
                              //             confirmDismiss: (direction) async {
                              //               String targetSection = direction == DismissDirection.endToStart ? "A" : "B";
                              //
                              //               // Swipe section ................................
                              //
                              //               if (targetSection != currentSection) {
                              //                 bool? confirm = await showDialog<bool>(
                              //                   context: context,
                              //                   builder: (BuildContext context) {
                              //                     return AlertDialog(
                              //                       title: Text('Confirm Section Change'),
                              //                       content: Text('Are you sure you want to move Building $number to Section $targetSection?'),
                              //                       actions: <Widget>[
                              //                         TextButton(
                              //                           onPressed: () => Navigator.of(context).pop(false),
                              //                           child: Text('Cancel'),
                              //                         ),
                              //                         TextButton(
                              //                           onPressed: () => Navigator.of(context).pop(true),
                              //                           child: Text('Confirm'),
                              //                         ),
                              //                       ],
                              //                     );
                              //                   },
                              //                 );
                              //
                              //                 if (confirm == true) {
                              //                   await provider.updateBuildingSection(
                              //                       building.buildingId,
                              //                       building.routeNumber,
                              //                       targetSection
                              //                   );
                              //
                              //
                              //                   provider.setSection(number, targetSection);
                              //
                              //                   ScaffoldMessenger.of(context).showSnackBar(
                              //                     SnackBar(content: Text('Building $number moved to Section $targetSection')),
                              //                   );
                              //                 }
                              //               }
                              //
                              //               return false;
                              //             },
                              //             background: Container(
                              //               alignment: Alignment.centerLeft,
                              //               color: Colors.grey.withOpacity(0.3),
                              //               child: Padding(
                              //                 padding: const EdgeInsets.only(left: 20),
                              //                 child: Icon(Icons.arrow_forward, color: orange770A),
                              //               ),
                              //             ),
                              //             secondaryBackground: Container(
                              //               alignment: Alignment.centerRight,
                              //               color: Colors.grey.withOpacity(0.3),
                              //               child: Padding(
                              //                 padding: const EdgeInsets.only(right: 20),
                              //                 child: Icon(Icons.arrow_back, color: blue56CF),
                              //               ),
                              //             ),
                              //             child: Container(
                              //               width: MediaQuery.of(context).size.width / 1.2,
                              //               padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
                              //               decoration: BoxDecoration(
                              //                 borderRadius: BorderRadius.circular(18),
                              //                 color: whiteFFFF,
                              //                 image: const DecorationImage(
                              //                   image: AssetImage("assets/deliverInfoCardBgImage.png"),
                              //                   scale: 3,
                              //                   fit: BoxFit.fill,
                              //                 ),
                              //               ),
                              //               child: Row(
                              //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              //                 children: [
                              //                   Expanded(
                              //                     child: Column(
                              //                       crossAxisAlignment: CrossAxisAlignment.start,
                              //                       children: [
                              //                         Text_Widget(
                              //                           text: "$number",
                              //                           fontSize: font17,
                              //                           fontweight: wt700,
                              //                           color: currentSection == "A" ? blue56CF :
                              //                           currentSection == "B" ? orange770A : Colors.black,
                              //                         ),
                              //                         Text_Widget(
                              //                           text: building.buildingName,
                              //                           fontSize: font17,
                              //                           fontweight: wt700,
                              //                           color: currentSection == "A" ? blue56CF :
                              //                           currentSection == "B" ? orange770A : Colors.black,
                              //                           textOverflow: TextOverflow.ellipsis,
                              //                         )
                              //                       ],
                              //                     ),
                              //                   ),
                              //                   Row(
                              //                     children: [
                              //                       Image.asset(
                              //                         "assets/icons/water_bottle.png",
                              //                         scale: 2.5,
                              //                         color: currentSection == "A" ? blue56CF :
                              //                         currentSection == "B" ? orange770A : Colors.black,
                              //                       ),
                              //                       sizedBoxWT8,
                              //                       Text_Widget(
                              //                         text: building.dsrBottles.toString(),
                              //                         fontSize: font16,
                              //                         fontweight: wt600,
                              //                         color: currentSection == "A" ? blue56CF :
                              //                         currentSection == "B" ? orange770A : Colors.black,
                              //                       ),
                              //                     ],
                              //                   ),
                              //                 ],
                              //               ),
                              //             ),
                              //           ),
                              //         ),
                              //       );
                              //     },
                              //   ),
                              // ),
                        SizedBox(
                          width: width / 1.08,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.corporate_fare_outlined,
                                      size: 12,
                                      color: black0000,
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: 'Building',
                                      fontSize: font12,
                                      color: grey8181,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Row(
                                  children: [
                                    const Image(
                                      image: AssetImage('assets/icons/stackIcon.png'),
                                      width: 12,
                                      color: black0000,
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: 'floor',
                                      fontSize: font12,
                                      color: grey8181,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.circle,
                                      size: 12,
                                      color: greenCF08,
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: 'New',
                                      fontSize: font12,
                                      color: grey8181,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.remove_circle,
                                        size: 12,
                                        color: red30000,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(
                                        text: 'DND',
                                        fontSize: font12,
                                        color: grey8181,
                                      ),
                                    ],
                                  )),
                              sizedBoxWT10,
                              // Consumer<SalesManagerMainProvider>(
                              //     builder: (context,value,child) {
                              //     return Stack(
                              //       clipBehavior: Clip.none,
                              //       children: [
                              //         InkWell(
                              //           onTap: () {
                              //             print(widget.executive!.staffJobRole+"fffffff");
                              //             Navigator.push(
                              //                 context,
                              //                 MaterialPageRoute(
                              //                   builder: (context) =>
                              //                       PhoneOrdersScreen(userPhone:widget.executive!.staffPhoneNumber,userDesignation:widget.executive!.staffJobRole ,
                              //                           userName:widget.executive!.staffName ,userId:widget.executive!.staffId ,route: widget.executive!.staffRoute.first,from:widget.executive!.staffJobRole,whereFrom: 'route',
                              //                       ),
                              //                 ));
                              //           },
                              //           child: Container(
                              //             padding: const EdgeInsets.symmetric(
                              //                 horizontal: 7, vertical: 8),
                              //             decoration: BoxDecoration(
                              //               color: blue8ED0,
                              //               borderRadius: BorderRadius.circular(22),
                              //             ),
                              //             child: Row(
                              //               mainAxisAlignment: MainAxisAlignment.center,
                              //               crossAxisAlignment: CrossAxisAlignment.center,
                              //               children: [
                              //                 Image.asset("assets/icons/order.png",
                              //                     scale: 2),
                              //                 sizedBoxWT5,
                              //                 const Text_Widget(
                              //                   text: "Phone Orders",
                              //                   fontSize: 13,
                              //                   color: Colors.white,
                              //                 ),
                              //               ],
                              //             ),
                              //           ),
                              //         ),
                              //          Positioned(
                              //           top: -7,
                              //           right: 0,
                              //           child: CircleAvatar(
                              //             radius: 9,
                              //             backgroundColor: Colors.red,
                              //             child: Text(
                              //              value.phoneOrderCount.toString(),
                              //               style: TextStyle(
                              //                 color: Colors.white,
                              //                 fontSize: 12,
                              //                 fontWeight: FontWeight.w400,
                              //               ),
                              //             ),
                              //           ),
                              //         ),
                              //       ],
                              //     );
                              //   }
                              // ),
                            ],
                          ),
                        ),
                        sizedBoxHT15,
                        SingleChildScrollView(
                          child: getContentForSelectedCategory(selectedCategory,context),
                        ),
                      ],
                    )
                        : Builder(
                          builder: (context) {
                            return Column(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(10),
                                    margin: EdgeInsets.symmetric(horizontal: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        // Common column builder to avoid repetition
                                        // _buildIconColumn(
                                        // iconWidget: Image.asset(
                                        // 'assets/icons/stockTransfer_Icon.png',
                                        // scale: 2.5,
                                        // ),
                                        // label: "Stock\nTransfer",
                                        // ),
          
                                        Consumer2<SalesManagerMainProvider,SalesManProvider>(
                                            builder: (context, provider,salesmanPro ,child) {
                                            return InkWell(
                                                    onTap:() async {
                                                      provider.clearPhoneOrderCount();
                                                      await provider.fetchPhoneOrdersForSalesMan(widget.executive!.staffRoute.first??"",'PENDING',widget.executive!.staffId);
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (context) =>
                                                                PhoneOrdersScreen(userPhone:widget.executive!.staffPhoneNumber,userDesignation:widget.executive!.staffJobRole ,
                                                                  userName:widget.executive!.staffName ,userId:widget.staffId!,route:widget.executive!.staffRoute.first,from:'Salesman',whereFrom: 'Salesman',
                                                                ),
                                                          ));
                                                      await provider.markOrdersAsViewedForSm(widget.userId);
                                                      // print(widget.executive!.staffJobRole+"fffffff");
                                                // // await provider.fetchPhoneOrdersForSalesManagerByRoute(widget.executive!.staffRoute.first,'PENDING',widget.executive!.staffId);
                                                // // provider.unseenNotificationsCount=0;
                                                //
                                                // print(widget.executive!.staffId);
                                                // print(provider.filterSaleManagerPhoneOrdersList.length);
                                                // print("werftyuuuuuuuuertyuio");
                                                // Navigator.push(
                                                // context,
                                                // MaterialPageRoute(
                                                // builder: (context) =>
                                                // PhoneOrdersScreen(userPhone:widget.executive!.staffPhoneNumber,userDesignation:widget.executive!.staffJobRole ,
                                                // userName:widget.executive!.staffName ,userId:widget.executive!.staffId ,route: widget.executive!.staffRoute.first,from:widget.executive!.staffJobRole,whereFrom: 'route',
                                                // ),
                                                // ));
                                                //
                                                // await provider.markOrdersAsViewedForSm(widget.userId);
        
                                                },
                                                    child: _buildIconColumn(
                                                    iconWidget: Stack(
                                                    alignment: Alignment.topRight,
                                                    children: [
                                                    const Center(child: Icon(Icons.phone, color: Colors.white)),
                                                      Consumer<SalesManProvider>(
                                                          builder: (context12,salesManPro,child) {
        
                                                            return StreamBuilder<int>(
                                                                stream: salesManPro.getNotViewedPendingOrdersStreamSalesMan(widget.executive!.staffRoute.first,widget.executive!.staffRegionId,widget.userId),
                                                                initialData: 0,
                                                                builder: (context, snapshot) {
                                                                  int notViewedCount = snapshot.data ?? 0;
                                                                  return notViewedCount>0?
                                                                  Positioned(
                                                                    right: 2,
                                                                    top: -2,
                                                                    child: Container(
                                                                      padding: const EdgeInsets.all(3),
                                                                      decoration: const BoxDecoration(
                                                                        color: Colors.red,
                                                                        shape: BoxShape.circle,
                                                                      ),
                                                                      child: Text(
                                                                        notViewedCount.toString(),
                                                                        style: const TextStyle(color: Colors.white, fontSize: 8),
                                                                      ),
                                                                    ),
                                                                  ):const SizedBox.shrink();
                                                                }
                                                            );
                                                          }
                                                      ),
        
                                                    ],
                                                    ),
                                                    label: "Phone\nOrders",
                                                    ),
                                                  );
                                          }
                                        ),
          
                                        Consumer<DriverProvider>(
                                            builder: (context1,driverPro,child) {
                                            return InkWell(
                                              onTap:(){
        
                                                            DateTime day = DateTime.now();
                                                            DateTime firstDate = DateTime(day.year, day.month, day.day);
                                                            DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                                            driverPro.fetchSharedToDriverPendingBuilding(firstDate,endDate, widget.executive!.staffRoute.first,widget.executive!.staffRegionId);
                                                            driverPro.clearSharedDataCt();
                                                            Navigator.push(
                                                            context,
                                                            MaterialPageRoute(
                                                            builder: (context) =>
                                                                SalesmanAssignedDriverScreen(
                                                            userId:widget.executive!.staffId,
                                                            userPhone: widget.executive!.staffPhoneNumber,
                                                            userName: widget.executive!.staffName, userRouteNumber: widget.executive!.staffRoute.first,
                                                                  userRegionId: widget.executive!.staffRegionId, userJobRole:widget.executive!.staffJobRole,
                                                            ),
                                                            ));
          
                                                            },
                                              child: _buildIconColumn(
                                                iconWidget: Image.asset(
                                                  'assets/icons/user-switch.png',
                                                  width: 24,
                                                  height: 24,
                                                ),
                                                label: "Assigned",
                                              ),
                                            );
                                          }
                                        ),
                                        InkWell(
                                          onTap: () {
          
                                            callNext(transferReportDriver(
                                              addedByName: '',
                                              addedById: widget.executive!.staffId,
                                              addedByPhone: '',
                                              userRoute:widget.route,
                                              regionId: widget.regionId,
                                              staffId: widget.staffId,
                                              routeId: widget.routeId,
                                            ), context);
                                            print("idddddddddddddddd${widget.executive!.staffId}");
          
                                          },
          
                                          child: _buildIconColumn(
                                            iconWidget:
                                                Icon(Icons.receipt, color: Colors.white),
                                            label: "Transfer\nReport",
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  sizedBoxHT5,
                                  Consumer<SalesManagerMainProvider>(
                                      builder: (context122, pro, child) {
                                      return Consumer<DriverProvider>(
                                          builder: (context12, driverPro, child) {
                                            if (driverPro.istockLoading) {
                                              return const CircularProgressIndicator();
                                            }
        
                                            if (driverPro.driverCurrentStatus == "NO_DATA" ||
                                                driverPro.driverCurrentStatus == null) {
                                              return const Text("No Stock available");
                                            }
                                            return Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                sizedBoxHT10,
                                                Container(
                                                  padding: EdgeInsets.symmetric(vertical: 15),
                                                  decoration: BoxDecoration(
                                                      color: whiteFFFF,
                                                      borderRadius: BorderRadius.circular(8)),
                                                  child: Column(
                                                    children: [
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          const Text_Widget(
                                                            text: " Daily Closing Status: ",
                                                            fontSize: 15,
                                                            color: grey5454,
                                                          ),
                                                          Text_Widget(
                                                            text: pro.dailyClosingStatus,
                                                            // text: "Pending",
                                                            fontSize: 14,
                                                            color: pro.dailyClosingStatus == "CLOSED"
                                                                ? red30000
                                                                : orange9500,
                                                          )
                                                        ],
                                                      ),
                                                      sizedBoxHT5,
                                                      Row(
                                                        mainAxisAlignment: MainAxisAlignment.center,
                                                        children: [
                                                          const Text_Widget(
                                                            text: "Accounts Status: ",
                                                            fontSize: 15,
                                                            color: grey5454,
                                                          ),
                                                          Text_Widget(
                                                            text: pro.accountClosingStatus,//ss
                                                            // text: "Pending",
                                                            fontSize: 14,
                                                            color: pro.accountClosingStatus == "CLOSED"
                                                                ? red30000
                                                                : orange9500,
                                                          )
                                                        ],
                                                      ),
        
                                                    ],
                                                  ),
                                                ),
                                                sizedBoxHT10,
                                                Container(
                                                  height: 108,
                                                  width: double.infinity,
                                                  padding: const EdgeInsets.symmetric(
                                                      vertical: 14, horizontal: 26),
                                                  // margin: const EdgeInsets.symmetric(
                                                  //   horizontal: 16,
                                                  // ),
                                                  decoration: BoxDecoration(
                                                      color: blue4E9E,
                                                      borderRadius: BorderRadius.circular(17),
                                                      image: const DecorationImage(
                                                        image:
                                                        AssetImage('assets/bottleStatusBG_Img.png'),
                                                        fit: BoxFit.cover,
                                                      )),
                                                  child: Column(
                                                    children: [
                                                      FittedBox(
                                                        child: Text_Widget(
                                                          text: '5 Gallon Bottles ',
                                                          color: whiteFFFF,
                                                          fontSize: font14,
                                                          fontweight: wt600,
                                                        ),
                                                      ),
                                                      sizedBoxHT10,
                                                      SizedBox(
                                                        height: 50,
                                                        child: Row(
                                                          children: [
                                                            Expanded(
                                                              child: Row(
                                                                children: [
                                                                  const SizedBox(
                                                                      height: 50,
                                                                      child: Image(
                                                                          image: AssetImage(
                                                                              'assets/bottleFilled_Img.png'))),
                                                                  sizedBoxWT10,
                                                                  Expanded(
                                                                    child: Column(
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment.center,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment.start,
                                                                      children: [
                                                                        driverPro.istockLoading?
                                                                        Text("Loading...",style: TextStyle(color: Colors.white,fontSize: 12),) :
                                                                        FittedBox(
                                                                          child: Text_Widget(
                                                                            text: '${driverPro.driverCurrentStatus!.filledFiveGallonStock}',
                                                                            fontSize: font14,
                                                                            fontweight: wt600,
                                                                            color: whiteFFFF,
                                                                          ),
                                                                        ),
                                                                        FittedBox(
                                                                          child: Text_Widget(
                                                                            text: "Filled",
                                                                            fontSize: font12,
                                                                            color: whiteFFFF,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Row(
                                                                children: [
                                                                  const SizedBox(
                                                                      height: 50,
                                                                      child: Image(
                                                                          image: AssetImage(
                                                                              'assets/bottleEmpty_Img.png'))),
                                                                  sizedBoxWT10,
                                                                  Expanded(
                                                                    child: Column(
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment.center,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment.start,
                                                                      children: [
                                                                        driverPro.istockLoading?
                                                                        Text("Loading...",style: TextStyle(color: Colors.white,fontSize: 12),) :
                                                                        FittedBox(
                                                                          child: Text_Widget(
                                                                            text: '${driverPro.driverCurrentStatus!.emptyFiveGallonStock}',
                                                                            fontSize: font14,
                                                                            fontweight: wt600,
                                                                            color: whiteFFFF,
                                                                          ),
                                                                        ),
                                                                        FittedBox(
                                                                          child: Text_Widget(
                                                                            text: 'Empty',
                                                                            fontSize: font12,
                                                                            color: whiteFFFF,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            Expanded(
                                                              child: Row(
                                                                children: [
                                                                  const SizedBox(
                                                                      height: 50,
                                                                      child: Image(
                                                                          image: AssetImage(
                                                                              'assets/bottleDamage_Img.png'))),
                                                                  sizedBoxWT10,
                                                                  Expanded(
                                                                    child: Column(
                                                                      mainAxisAlignment:
                                                                      MainAxisAlignment.center,
                                                                      crossAxisAlignment:
                                                                      CrossAxisAlignment.start,
                                                                      children: [
                                                                        FittedBox(
                                                                          child: Text_Widget(
                                                                            text:
                                                                            '${driverPro.totalDamagedCountHome}',
                                                                            fontSize: font14,
                                                                            fontweight: wt600,
                                                                            color: whiteFFFF,
                                                                          ),
                                                                        ),
                                                                        FittedBox(
                                                                          child: Text_Widget(
                                                                            text: 'Damaged',
                                                                            fontSize: font12,
                                                                            color: whiteFFFF,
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
                                                      )
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  height: 20,
                                                ),
        
                                                Text_Widget(
                                                  text: 'Pet Bottles',
                                                  fontSize: font14,
                                                  fontweight: wt600,
                                                ),
                                                ListView.builder(
                                                  physics: const NeverScrollableScrollPhysics(),
                                                  itemCount: driverPro.driverCurrentStatus!.petBottles.length,
                                                  shrinkWrap: true,
                                                  itemBuilder: (BuildContext context, int index) {
                                                    final petBottle = driverPro.driverCurrentStatus!.petBottles[index];
                                                    final base64Str = petBottle.productImageBase64.split(',').last;
                                                    return Container(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 10, horizontal: 10),
                                                      margin: const EdgeInsets.symmetric(
                                                          horizontal: 3, vertical: 8),
                                                      width: width / 1.1,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(15),
                                                        color: whiteFFFF,
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Container(
                                                            height: 40,
                                                            width: 40,
                                                            margin: const EdgeInsets.only(right: 10),
                                                            padding: const EdgeInsets.all(3),
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(10),
                                                              boxShadow: const [
                                                                BoxShadow(
                                                                  color: grey0D0D,
                                                                  blurRadius: 1,
                                                                  spreadRadius: 1,
                                                                ),
                                                              ],
                                                              color: whiteFFFF,
                                                            ),
                                                            child:
                                                            Image.network(petBottle.productImage,scale: 3,
                                                              errorBuilder: (context, error, stackTrace) {
                                                                return Container(
                                                                  color: Colors.grey[200],
                                                                  child: const Icon(
                                                                    Icons.broken_image_outlined,
                                                                    color: Colors.grey,
                                                                    size: 32,
                                                                  ),
                                                                );
                                                              },
                                                              // scale: scales[index]
                                                            ),
                                                          ),
                                                          Text_Widget(
                                                            text: petBottle.name,
                                                            fontSize: font14,
                                                          ),
                                                          const Spacer(),
                                                          driverPro.istockLoading?
                                                          Text("Loading...",style: TextStyle(color: Colors.black,fontSize: 13),) :
                                                          Text_Widget(
                                                            text: '${petBottle.stock}',
                                                            fontSize: font16,
                                                            fontweight: wt600,
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                ),
                                                Text_Widget(
                                                  text: 'Accessories',
                                                  fontSize: font14,
                                                  fontweight: wt600,
                                                ),
                                                const SizedBox(
                                                  height: 13,
                                                ),
                                                ListView.builder(
                                                  physics: const NeverScrollableScrollPhysics(),
                                                  itemCount: driverPro.driverCurrentStatus!.accessories.length,
                                                  shrinkWrap: true,
                                                  itemBuilder: (BuildContext context, int index) {
                                                    final accessory = driverPro.driverCurrentStatus!.accessories[index];
                                                    return Container(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 10, horizontal: 10),
                                                      margin: const EdgeInsets.symmetric(
                                                          horizontal: 3, vertical: 8),
                                                      width: width / 1.1,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(15),
                                                        color: whiteFFFF,
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Container(
                                                            height:40,
                                                            width: 40,
                                                            margin: const EdgeInsets.only(right: 10),
                                                            padding: const EdgeInsets.all(6),
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(10),
                                                              boxShadow: const [
                                                                BoxShadow(
                                                                  color: grey0D0D,
                                                                  blurRadius: 1,
                                                                  spreadRadius: 1,
                                                                ),
                                                              ],
                                                              color: whiteFFFF,
                                                            ),
                                                            child: Image(
                                                              image:
                                                              NetworkImage(accessory.productImage,),
                                                              errorBuilder: (context, error, stackTrace) {
                                                                return Container(
                                                                  color: Colors.grey[200],
                                                                  child: const Icon(
                                                                    Icons.broken_image_outlined,
                                                                    color: Colors.grey,
                                                                    size: 32,
                                                                  ),
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                          Text_Widget(
                                                            text: accessory.name,
                                                            fontSize: font14,
                                                          ),
                                                          const Spacer(),
                                                          driverPro.istockLoading?
                                                          Text("Loading...",style: TextStyle(color: Colors.black,fontSize: 13),) :
                                                          Text_Widget(
                                                            text: '${accessory.stock}',
                                                            fontSize: font16,
                                                            fontweight: wt600,
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                ),
                                                const SizedBox(
                                                  height: 20,
                                                ),
                                                Text_Widget(
                                                  text: 'Others',
                                                  fontSize: font14,
                                                  fontweight: wt600,
                                                ),
                                                const SizedBox(
                                                  height: 13,
                                                ),
                                                ListView.builder(
                                                  physics: const NeverScrollableScrollPhysics(),
                                                  itemCount: driverPro.driverCurrentStatus!.others.length,
                                                  shrinkWrap: true,
                                                  itemBuilder: (BuildContext context, int index) {
                                                    final otherItem = driverPro.driverCurrentStatus!.others[index];
                                                    return Container(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 10, horizontal: 10),
                                                      margin: const EdgeInsets.symmetric(
                                                          horizontal: 3, vertical: 8),
                                                      width: width / 1.1,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(15),
                                                        color: whiteFFFF,
                                                      ),
                                                      child: Row(
                                                        children: [
                                                          Container(
                                                            height: 40,
                                                            width: 40,
                                                            margin: const EdgeInsets.only(right: 10),
                                                            padding: const EdgeInsets.all(6),
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(10),
                                                              boxShadow: const [
                                                                BoxShadow(
                                                                  color: grey0D0D,
                                                                  blurRadius: 1,
                                                                  spreadRadius: 1,
                                                                ),
                                                              ],
                                                              color: whiteFFFF,
                                                            ),
                                                            child:  Image(
                                                              image:
                                                              NetworkImage(otherItem.productImage,),
                                                              errorBuilder: (context, error, stackTrace) {
                                                                return Container(
                                                                  color: Colors.grey[200],
                                                                  child: const Icon(
                                                                    Icons.broken_image_outlined,
                                                                    color: Colors.grey,
                                                                    size: 32,
                                                                  ),
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                          Text_Widget(
                                                            text: otherItem.name,
                                                            fontSize: font14,
                                                          ),
                                                          const Spacer(),
                                                          driverPro.istockLoading?
                                                          Text("Loading...",style: TextStyle(color: Colors.black,fontSize: 13),) :
                                                          Text_Widget(
                                                            text: '${otherItem.stock}',
                                                            fontSize: font16,
                                                            fontweight: wt600,
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                ),
                                                sizedBoxHT25,
        
        
                                              ],
                                            );
                                          }
                                      );
                                    }
                                  ),
                            ],
                                              );
                          }
                        ),
          
          
          
          
                  ],
                );
              }),
            ),
          ),
        ),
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

  Widget _buildColumn(
    String label,
    String imageAssetPath,
    double buttonWidth,
    BuildContext context,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        width: buttonWidth,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: blue008E,
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(imageAssetPath, scale: 3),
              sizedBoxWT5,
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: whiteFFFF,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category, BuildContext context) {
    final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);

    DateTime? selectedDate = provider.selectedDateIfAny;
    bool isDateFilterActive = provider.isDateFilterActive;

    // Only fetch data if needed
    if (provider.needsDataRefresh || provider.filterdriverEnquiryList.isEmpty) {
      Future.microtask(() {
        provider.getDriverEnquiry(
          widget.executive!.staffId,
          category == "Enquiries"
              ? 'SAVED'
              : category == "Sales"
              ? 'SALE'
              : 'FOLLOW_UP',
          widget.executive!.staffRegion,
          filterByDate: isDateFilterActive,
          filterDate: selectedDate,
        ).then((_) {
          provider.setNeedsDataRefresh(false); // Reset the flag after fetching
        });
      });
    }

    switch (category) {
      case "Enquiries":
        return enquiriesTabView();
      case "Sales":
        return salesTabView();
      case "Follow-Up":
        return followUpTabView();
      default:
        return enquiriesTabView();
    }
  }

  Widget enquiriesTabView() {
    return Consumer<SalesManagerMainProvider>(
      builder: (context, smProvider, child) {

        if (smProvider.isStatusLoading) {
          return const Center(child: Padding(
            padding: EdgeInsets.all(30),
            child: CircularProgressIndicator(color: blue0DED,),
          ));
        } else if (smProvider.filterdriverEnquiryList.isNotEmpty) {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: smProvider.filterdriverEnquiryList.length,
            itemBuilder: (context, index) {
              var item = smProvider.filterdriverEnquiryList[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () {
                    final cDPro = Provider.of<CustomerDetailsProvider>(context, listen: false);
                    cDPro.weeklyAverageConsumption(item.customerId);
                    print('Tapped item at index cutomerId $index: ${item.customerId}');
                    print('Tapped item at index $index: ${item.customerName}');
                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   SnackBar(content: Text('Tapped ${item.customerName}')),
                    // );
                    callNext(CustomerDetailScreenForSalesExecutive(
                        customerData: item,customerRegion:  widget.executive!.staffRegion,
                    ), context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 4,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: item.buildingName,
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT3,
                        item.dndStatus=="YES"?
                        Align(
                          alignment: Alignment.topRight,
                          child: Icon(
                            Icons.remove_circle,
                            size: 12,
                            color: red30000,
                          ),
                        ):SizedBox(),
                        sizedBoxHT5,

                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                              decoration: BoxDecoration(
                                color: whiteF9F9,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Center(
                                child: Text_Widget(
                                  text: "Enquiry :${item.enquiryId}",
                                  fontSize: 10,
                                  fontweight: wt400,
                                ),
                              ),
                            ),
                            sizedBoxWT15,
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                              decoration: BoxDecoration(
                                color: whiteF9F9,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Center(
                                child: Text_Widget(
                                  text: "Follow-Up : ${DateFormat('dd-MM-yyyy').format(item.followUpDate)}",
                                  fontSize: 10,
                                  fontweight: wt400,
                                ),
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT8,
                        CustomerCardWidget(
                          showContactButtons: true,
                          items: item,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        } else {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(30),
              child: Text_Widget(text: "No enquiries found", fontSize: 15,color: Colors.black87,),
            ),
          );
        }
      },
    );
  }

  Widget salesTabView() {
    return Consumer<SalesManagerMainProvider>(
      builder: (context23, smProvider, child) {
        return Stack(
          children: [
            // Main content

            smProvider.isStatusLoading ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: CircularProgressIndicator(color: blue0DED,),
                )
            ):
            smProvider.filterdriverEnquiryList.isNotEmpty
                ? ListView.builder(
              shrinkWrap: true,
              itemCount: smProvider.filterdriverEnquiryList.length,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context56, index) {
                var item = smProvider.filterdriverEnquiryList[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () async{
                      final cDPro = Provider.of<CustomerDetailsProvider>(context, listen: false);
                      await cDPro.weeklyAverageConsumption(item.customerId);
                      print('Tapped item at index salesTabView cutomerId $index: ${item.customerId}');
                      callNext(

                        CustomerDetailScreenForSalesExecutive( customerData: item,customerRegion:  widget.executive!.staffRegion,), context,);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                "assets/images/corporate_fare.png",
                                scale: 4,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: item.buildingName,
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),

                            ],
                          ),
                          sizedBoxHT3,
                          item.dndStatus=="YES"?
                          Align(
                            alignment: Alignment.topRight,
                            child: Icon(
                              Icons.remove_circle,
                              size: 12,
                              color: red30000,
                            ),
                          ):SizedBox(),
                          sizedBoxHT5,
                          CustomerCardWidget(
                            showContactButtons: true,
                            items: item,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            )
                :  const Padding(
                              padding: EdgeInsets.all(30),
                              child: Text_Widget(text: "No Sales found", fontSize: 15,color: Colors.black87,),
                            ),
            // Loader

          ],
        );
      },
    );
  }

  Widget followUpTabView() {
    return Consumer<SalesManagerMainProvider>(
      builder: (context, smProvider, child) {
        return Stack(
          children: [
            // Main content
            smProvider.isStatusLoading ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: CircularProgressIndicator(color: blue0DED,),
                )
            ):
            smProvider.filterdriverEnquiryList.isNotEmpty
                ? ListView.builder(
              shrinkWrap: true,
              itemCount: smProvider.filterdriverEnquiryList.length,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                var item = smProvider.filterdriverEnquiryList[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () {

                      callNext(CustomerDetailScreenForSalesExecutive( customerData: item,customerRegion:  widget.executive!.staffRegion,), context);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                "assets/images/corporate_fare.png",
                                scale: 4,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: item.buildingName,
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                            ],
                          ),
                          sizedBoxHT3,
                          item.dndStatus=="YES"?
                          Align(
                            alignment: Alignment.topRight,
                            child: Icon(
                              Icons.remove_circle,
                              size: 12,
                              color: red30000,
                            ),
                          ):SizedBox(),
                          sizedBoxHT5,

                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 4),
                                decoration: BoxDecoration(
                                  color: whiteF9F9,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Center(
                                    child: Text_Widget(
                                      text: "Enquiry :${item.enquiryId}",
                                      fontSize: 10,
                                      fontweight: wt400,
                                    )),
                              ),
                              sizedBoxWT15,
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 4),
                                decoration: BoxDecoration(
                                  color: whiteF9F9,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Center(
                                    child: Text_Widget(
                                      text: "Follow-Up :${DateFormat('dd-MM-yyyy').format(item.followUpDate)}",
                                      fontSize: 10,
                                      fontweight: wt400,
                                    )),
                              )
                            ],
                          ),
                          sizedBoxHT8,
                          CustomerCardWidget(
                            showContactButtons: true,
                            items: item,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            )
                : const   Padding(
        padding: EdgeInsets.all(30),
        child: Text_Widget(text: "No follow-ups found", fontSize: 15,color: Colors.black87,),
        ),
            // Loader
          ],
        );
      },
    );
  }

  Widget buildMenuItem(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white),
        ),
        SizedBox(height: 5),
        Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
      ],
    );
  }
}

AlertDialog _buildOptimizedRouteChangeDialog(BuildContext context,String id,String route) {
  return AlertDialog(
    backgroundColor: whiteF4F4,
    insetPadding: const EdgeInsets.symmetric(horizontal: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
    content: Container(
      width: 400,
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: SingleChildScrollView( // <-- Wrap in scroll view
        child: Consumer<SalesManagerMainProvider>(
          builder: (context, value, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                CustomDropDownButton(
                  items: value.routeNumberChange,
                  initialValue: value.changeroutes.isNotEmpty &&
                      value.routeNumberChange.contains(value.changeroutes)
                      ? value.changeroutes
                      : null,
                  onChanged: (selected) {
                    if (selected != null) {
                      value.setChangeRoutes(selected);
                    }
                  },
                  label: 'Select Route',
                  title: 'Change to',
                  textColor: black1111,
                ),

                sizedBoxHT10,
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
                          if (value.changeroutes.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: Colors.red,
                                content: Text('Please select a valid route'),
                              ),
                            );
                            return;
                          }

                          showDialog(
                              context: context,
                              builder: (_) => const Center(child: CircularProgressIndicator()));

                          // await value.updateStaffRoute(staffId: id);
                          back(context); // loading
                          back(context); // dialog
                          back(context); // dialog

                          value.getExecutivesForRoute(route);
                          value.salesMenForRouteSelect(route);
                          value.driverForRouteSelect(route);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: Colors.green,
                              content: Text('Route updated'),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    ),

  );
}

class CustomerCardWidget extends StatelessWidget {

  CustomerCardWidget({
    super.key,
    this.items,
    this.showContactButtons,
    this.showCustomerId = true,
  });
  final EnquiryModel? items;
  final bool? showContactButtons;
  final bool showCustomerId;

  @override
  Widget build(BuildContext context) {
    final enquiry = items ?? EnquiryModel.dummy();
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(builder: (context48, value, child) {
      return Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Stack(
                  children: [
                    Container(
                      height: 60,
                      width: width / 5.5,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                        color: blue8ED0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text:enquiry.roomNumber.isNotEmpty?
                            'Room':'Floor',
                            fontSize: font14,
                            color: whiteFFFF,
                            fontweight: wt500,
                          ),
                          Text_Widget(
                            text: enquiry.roomNumber.isNotEmpty?enquiry.roomNumber.toString():enquiry.floor.toString(),
                            fontSize: 20,
                            fontweight: wt700,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: -2,
                      left: 20,
                      right: 20,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(2),
                            bottomRight: Radius.circular(2)),
                        child: Container(
                          height: 4,
                          width: 15,
                          decoration: const BoxDecoration(
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Stack(
                  children: [
                    Container(
                      height: 28,
                      width: width / 5.5,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                        color: blue8ED0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/icons/water_bottle.png",
                            scale: 3.5,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text:enquiry.enquiryStatus=="SAVED"?enquiry.requiredBottles.toString():enquiry.dsrBottles.toString(),
                            fontSize: font16,
                            color: whiteFFFF,
                            fontweight: wt600,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: -2,
                      left: 15,
                      right: 15,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(2),
                            topRight: Radius.circular(2)),
                        child: Container(
                          height: 4,
                          width: 20,
                          decoration: const BoxDecoration(
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(
              width: 14,
            ),
            Expanded(
              child: Column(
                children: [
                  Container(
                    // width: width / 1.44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color.fromARGB(125, 244, 244, 245),
                    ),
                    padding:
                    const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                            text: enquiry.customerName,
                            color: black0000,
                            fontweight: wt500,
                            fontSize: font13),
                        sizedBoxHT5,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: enquiry.customerPhone,
                                  fontSize: font13,
                                  color: grey5A5A,
                                ),
                                enquiry.enquiryStatus=="SALE"
                                    ? Text_Widget(
                                  // text: 'dummy',
                                  text: enquiry.customerId,
                                  fontSize: font13,
                                  color: grey5A5A,
                                )
                                    : const SizedBox(),
                              ],
                            ),
                            Column(
                              children: [
                                showContactButtons == true
                                    ? SizedBox()
                                    : SizedBox(),
                              ],
                            ),
                            Text_Widget(
                              text:"${enquiry.customerPrice.toStringAsFixed(1)} AED" ,
                              fontSize: 13.5,
                              fontweight: wt600,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 13,
                  ),
                  FittedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(

                            children: [
                              const Icon(
                                Icons.corporate_fare_outlined,
                                color: black0000,
                                size: 14,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: enquiry.buildingNumber,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),

                        enquiry.floor.isNotEmpty?
                        Container(
                          margin: const EdgeInsets.only(left: 10),
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/icons/stacks.png",
                                scale: 4,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: enquiry.floor.toString(),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ):const SizedBox.shrink(),
                        const SizedBox(width: 10,),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(
                            children: [
                              Text_Widget(
                                text: 'Route',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: enquiry.route,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}

