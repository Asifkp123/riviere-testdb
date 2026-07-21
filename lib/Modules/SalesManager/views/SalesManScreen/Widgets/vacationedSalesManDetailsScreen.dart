import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_saleman_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/Customer/CustomersSalesman_salesManager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/VehicleStatus.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/CustomeTabbarthree.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/PendingSalesmenList_Salesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/cancelledOrderList_salesmenSalesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/completedSalesmenList_salesmanager.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/views/manageNotificationScreen/manageNotificationsScreee.dart';
import '../../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../salesExecutiveScreen/vehicle_status.dart';
import '../../serviceAgreement/serviceAgreementForSalesManager.dart';
import '../Widgets/LinearProgressIndicator.dart';

class VacationedSalesManDetailsScreen extends StatefulWidget {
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
  final String staffImage;
  final String staffId;
  final String status;
  final String staffLatitude;
  final String staffLongitude;
  final String staffSection;
  final String startdate;
  final String endDate;
  String? routeId;
  VacationedSalesManDetailsScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.staffName,
    required this.staffEMPID,
    required this.staffPhoneNumber,
    required this.staffEID,
    required this.staffRoutes,
    required this.staffImage,
    required this.staffId,
    required this.status,
    required this.staffLatitude,
    required this.staffLongitude,
    required this.staffSection,
    required this.startdate,
    required this.endDate,
    required this.staffRegionId,
    required this.routeId,
  });

  @override
  State<VacationedSalesManDetailsScreen> createState() => _VacationedSalesManDetailsScreenState();
}

class _VacationedSalesManDetailsScreenState extends State<VacationedSalesManDetailsScreen> {
  late Future<Widget> contentFuture;
  String? _currentCategory;
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _currentCategory = Provider.of<SalesmanProvider_SalesManager>(context, listen: false).selectedSalesMenCategory;
    contentFuture = getContentForSelectedCategory(_currentCategory!, widget.staffId, widget.addedRegion,widget.staffRegionId, widget.routeId??"",widget.staffRoutes,widget.staffSection, context);
  }

  void _debouncedCategoryChange(String category, SalesmanProvider_SalesManager provider) {
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      provider.setSalesMenCategory(category);
      setState(() {
        _currentCategory = category;
        contentFuture = getContentForSelectedCategory(category, widget.staffId, widget.addedRegion,widget.staffRegionId, widget.routeId??"",widget.staffRoutes,widget.staffSection, context);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final phoneOrderProvider = Provider.of<SalesmanProvider_SalesManager>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Salesman",
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      body: SizedBox(
        height: height,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Column(
              children: [
                sizedBoxHT10,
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
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: height / 10,
                              width: width / 4,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(17),
                                image: widget.staffImage != null && widget.staffImage.isNotEmpty
                                    ? DecorationImage(
                                  image: NetworkImage(widget.staffImage),
                                  onError: (exception, stackTrace) {},
                                  fit: BoxFit.cover,
                                )
                                    : null,
                              ),
                              child: (widget.staffImage == null || widget.staffImage.isEmpty)
                                  ? Icon(Icons.account_circle, size: width / 6, color: Colors.grey)
                                  : null,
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
                                        text: widget.staffName,
                                        fontSize: 14,
                                        fontweight: FontWeight.w500,
                                        color: black1111,
                                      ),
                                    ],
                                  ),
                                  Row(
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
                                                  text: widget.staffEMPID,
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
                                            text: widget.staffPhoneNumber,
                                            fontSize: 10,
                                            fontweight: FontWeight.w400,
                                            color: grey5454,
                                          ),
                                          sizedBoxWT3,
                                          Text_Widget(
                                            text: "EID ${widget.staffEID}",
                                            fontSize: 10,
                                            fontweight: FontWeight.w400,
                                            color: grey5454,
                                          ),
                                        ],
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
                                              text: widget.startdate,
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
                                              text: widget.endDate,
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
                                  const SizedBox(height: 5,),
                                  Row(
                                    children: [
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
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.end,
                                          children: [
                                            // InkWell(
                                            //   onTap: () {
                                            //     print('map Button clicked');
                                            //     final double latitude = double.tryParse(widget.staffLatitude.toString()) ?? 0.0;
                                            //     final double longitude = double.tryParse(widget.staffLongitude.toString()) ?? 0.0;
                                            //     launchMaps(latitude, longitude);
                                            //   },
                                            //   child: Image.asset(
                                            //     'assets/mapButton.png',
                                            //     scale: 2.9,
                                            //   ),
                                            // ),
                                            InkWell(
                                              onTap: () {
                                                whatsappLaunch(number: widget.staffPhoneNumber, message: '');
                                              },
                                              child: Image.asset(
                                                'assets/whatsAppButton.png',
                                                scale: 3.1,
                                              ),
                                            ),
                                            const SizedBox(width: 10,),
                                            InkWell(
                                              onTap: () {
                                                launchUrl(Uri.parse("tel://${widget.staffPhoneNumber}"));
                                              },
                                              child: Image.asset(
                                                'assets/callButton.png',
                                                scale: 2.8,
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
                ),
                sizedBoxHT5,
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 17),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child:  HorizontalCalendar(staffRegionId: ''),
                ),
                sizedBoxHT10,
                ProgressBarListWidget(
                  width: MediaQuery.of(context).size.width,
                  whiteFFFF: Colors.white,
                  blue2C3F: Colors.blue,
                  greenC759: Colors.green,
                  red3B30: Colors.red,
                  blue32AD: Colors.lightBlue,
                  grey5454: Colors.grey,
                  blueDBF3: Colors.blue[200]!,
                  black1111: Colors.black,
                ),
                sizedBoxHT10,
                InkWell(
                  onTap: () async {
                    final managerProviderService = Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
                    await managerProviderService.fetchServiceAgreementsForSalesMan(
                      DateTime.now(),'salesman',"",
                      agreementType: "NEW",
                      staffId: widget.staffId,
                    );
                    callNext(
                      ServiceAgreementScreenForSalesManager(
                        route: "routeNumber",
                        userId: widget.addedById,
                        userName: widget.addedByName,
                        userPhone: widget.addedByPhone,
                        staffId: widget.staffId,
                      ),
                      context,
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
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
                                    value.serviceAgreementsCount.toString(),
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
                          },
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 14, color: grey5454),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT18,
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 16),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: SizedBox(
                    height: 80,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Consumer<SalesManagerMainProvider>(
                              builder: (context11,value11,child) {
                                return InkWell(
                                  onTap: () async{
                                    // value11.fetchSalesMenStatus(widget.routeId??'');
                                    value11.getDamageDataHome(widget.routeId??'');
                                    value11.fetchDailyClosingStatus(widget.routeId??'',widget.staffRegionId);
                                    callNext(VehicleStatusForSalesMen(
                                      addedByName:widget.addedByName,addedById:widget.addedById,
                                      addedByPhone: widget.addedByPhone,
                                      userRoute:widget.staffRoutes,
                                      regionId: widget.staffRegionId,routeId:widget.routeId??'' ,
                                    ),
                                        context);
                                  },
                                  child:  _buildIconColumn(
                                    iconWidget:
                                    Image.asset(
                                      "assets/icons/vehicleStatus_icon.png",
                                      scale: 2,
                                    ),
                                    label: "Vehicle\n Status",
                                  ),

                                );
                              }
                          ),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              final provider = Provider.of<SalesManagerMainProvider>(context, listen: false);
                              if (widget.staffId != null) {
                                // provider.getCustomers(widget.staffId!, false, widget.staffRoutes,);
                              }
                              callNext(
                                CustomersSalesman_salesManager(
                                  addedById: widget.addedById,
                                  addedByName: widget.addedByName,
                                  addedByPhone: widget.addedByPhone,
                                  staffRoute: widget.staffRoutes,staffId: widget.staffId,staffRegion: widget.addedRegion,isSalesExecutive: false,
                                ),
                                context,
                              );
                            },
                            child: _buildIconColumn(
                              iconWidget: const Icon(
                                Icons.person_2_outlined,
                                color: Colors.white,
                                size: 24,
                              ),
                              label: "Customers",
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Consumer<SaleReportScreenProvider>(
                            builder: (context12, salesReportPro, child) {
                              return InkWell(
                                onTap: () {
                                  DateTime day = DateTime.now();
                                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                  salesReportPro.setSalesDashboardDateDefault();
                                  salesReportPro.fetchDashboardReportForSalesman(widget.staffId, firstDate, endDate);
                                  salesReportPro.selectCategory('Dashboard');
                                  callNext(
                                    SalesReportScreen(
                                      userId: widget.staffId,
                                      route: widget.staffRoutes,
                                      fromWhere: 'SALES_MANAGER',
                                    ),
                                    context,
                                  );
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
                            },
                          ),
                        ),
                        const SizedBox(width: 5),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT10,
                Consumer<SalesManagerMainProvider>(
                    builder: (context58, provider, child) {
                    return CustomTabBarThree(
                      showServiceTab: false,
                      onCategorySelected: (category) => _debouncedCategoryChange(category, phoneOrderProvider),
                        customersCount:provider.buildingCustomerCount.toString()
                    );
                  }
                ),
                sizedBoxHT10,
                const SearchBar_Widget(label: "Search"),
                sizedBoxHT18,
                FutureBuilder<Widget>(
                  future: contentFuture,
                  builder: (BuildContext context, AsyncSnapshot<Widget> snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    } else if (!snapshot.hasData) {
                      return const Center(child: Text('No data available.'));
                    } else {
                      return snapshot.data!;
                    }
                  },
                ),
                sizedBoxHT15,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<Widget> getContentForSelectedCategory(
      String category, String staffId, String region,String regionId,String routeId,String route,String section, BuildContext context) async {
    final salesmanProvider = Provider.of<SalesManagerMainProvider>(context, listen: false);
    DateTime day = DateTime.now();
    DateTime firstDate = DateTime(day.year, day.month, day.day);
    DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

    try {
      switch (category) {
        case "Pending":
          print('Fetching Pending data for ID: $staffId');
          await salesmanProvider.fetchRequiredBottlesForPendingBuilding(firstDate, endDate, staffId, regionId,routeId,route,section);
          if (salesmanProvider.filterSalesBuildingsSMData == null ||
              salesmanProvider.filterSalesBuildingsSMData!.buildings.isEmpty) {
            print('No buildings fetched for Pending');
            return const Center(child: Text('No pending buildings available'));
          }
          return PendingSalesmenList_Salesmanager(
            addedByPhone: widget.addedByPhone,
            addedById: widget.addedById,
            addedByName: widget.addedByName,
            addedRegion: region, userJobRole: '',
          );
        case "Completed":
          await salesmanProvider.fetchRequiredBottlesForCompleteBuilding(firstDate, endDate, staffId, regionId,routeId,route,section);
          if (salesmanProvider.filterSalesBuildingsSMData?.buildings.isNotEmpty ?? false) {
            salesmanProvider.collapseAllBuildings();
          }
          return completedSalesmenList_salesmanager(
            addedByPhone: widget.addedByPhone,
            addedById: widget.addedById,
            addedByName: widget.addedByName,
            addedRegion: region,
          );
        case "Cancelled":
          await salesmanProvider.fetchCancelledForBuilding(firstDate, endDate,staffId, regionId,routeId,route,section);
          if (salesmanProvider.filterSalesBuildingsSMData?.buildings.isNotEmpty ?? false) {
            salesmanProvider.collapseAllBuildings();
          }
          return cancelledOrderList_salesmenSalesmanager(
            addedByPhone: widget.addedByPhone,
            addedById: widget.addedById,
            addedByName: widget.addedByName,
            addedRegion: region,
          );
        default:
          print('Unknown category: $category');
          return const Center(child: Text('No Orders Available'));
      }
    } catch (e, st) {
      print('Error in getContentForSelectedCategory for $category: $e\n$st');
      return const Center(child: Text('Error loading data'));
    }
  }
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
      const SizedBox(height: 5),
      Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 10, color: Colors.black),
      ),
    ],
  );
}
