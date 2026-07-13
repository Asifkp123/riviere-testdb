import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/buidingWidget.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/sale_executive_for_route.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../../Salesman/views/homeScreen/widgets/orderCardLIst.dart';
// import '../../../../Salesman/views/homeScreen/widgets/salesmanSalesBuildings.dart';
import '../../../controllers/Salesman/salesmanController_SalesManager.dart';
import '../../../controllers/salesExecutiveScreenController.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../SalesManScreen/Views/SalesmanWithThreeTab.dart';
import '../../SalesManScreen/Widgets/pendingdetailsCard_widget.dart';
import '../../salesExecutiveScreen/sale_executive_screen_info.dart';
import '../../serviceAgreement/serviceAgreementForSalesManager.dart';
import '../BuildingSettings.dart';

class RouteDetailsScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedRegion;
  String routeNumber;
  String regionId;
  String? routeId;
  RouteDetailsScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.routeNumber,
    required this.regionId,
    this.routeId,
  });

  final ScrollController scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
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
    var width = MediaQuery.of(context).size.width;
    final managerProvider =
        Provider.of<SalesManagerMainProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Route $routeNumber',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  Consumer2<SalesManagerMainProvider,
                          SalesManagerHomeScreenProvider>(
                      builder: (context55, managerPro, homePro, _) {
                    return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 8),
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
                        child: buildHorizontalCalendar(
                          context: context,
                          staffRegion: addedRegion,
                          selectedDate: managerPro.routeSelectedDate,
                          currentMonth: managerPro.routeCurrentMonth,
                          scrollController: scrollController,
                          onMonthChanged: (DateTime newMonth) {
                            managerPro.setRouteCurrentMonth(newMonth);
                            managerPro.setRouteCurrentDate(
                                DateTime(newMonth.year, newMonth.month, 1));
                          },
                          onDateSelected: (DateTime date) async {
                            final managerProviderServive =
                                Provider.of<SalesManagerHomeScreenProvider>(
                                    context,
                                    listen: false);
                            // 1. Open the loading overlay
                            final today = DateFormat('EEEE').format(date);
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => Center(
                                child: Image.asset('assets/loading.gif',
                                    scale: 4.5),
                              ),
                            );

                            managerPro.setRouteCurrentDate(date);
                            // managerPro.filterSalesExecutiveByDate(date);
                            // homePro.updateSelectedDate(date);
                            final first =
                                DateTime(date.year, date.month, date.day);
                            final last = first.add(const Duration(
                                hours: 23, minutes: 59, seconds: 59));
                            try {
                              await Future.wait<void>([
                                managerProviderServive
                                    .fetchServiceAgreementsForSalesMan(
                                        first, 'route', routeNumber),
                                managerProvider.fetchTodayDeliveriesCount(
                                    regionId, routeNumber, first, last),
                                managerProvider.getBuildingsAndFloorsByRoute(
                                    routeNumber, today),
                              ]);
                            } catch (e, stackTrace) {
                              print('Error in parallel fetching: $e');
                              print(stackTrace);
                            }

                            // 3. Close the overlay
                            if (context.mounted) Navigator.of(context).pop();
                          },
                        ));
                  }),

                  // _buildOptimizedSection(
                  //   child: _buildCalendarContainer(),
                  //   bottomPadding: 10,
                  // ),

                  _buildOptimizedSection(
                    child: _buildTodayOverviewTitle(),
                    bottomPadding: 10,
                  ),
                  _buildOptimizedSection(
                    child: _buildStatusLegend(),
                    bottomPadding: 10,
                  ),

                  /// Progress bar ...........................................

                  Consumer<SalesManagerMainProvider>(
                      builder: (context58, provider, child) {
                    return Container(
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
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4),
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
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 6),
                                      child: Text(
                                        provider.totalPendingBuilding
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
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 6),
                                      child: Text(
                                        (provider.totalDeliveredBuilding +
                                                provider
                                                    .totalCancelledBuildings)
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
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 6),
                                      child: Text(
                                        provider.totalBuildings.toString(),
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
                  sizedBoxHT10,
                  Consumer<SalesManagerMainProvider>(
                    builder: (context, provider, _) {
                      if (provider.pendingProgressItems.isEmpty ||
                          provider.cancelledProgressItems.isEmpty ||
                          provider.deliveredProgressItems.isEmpty) {
                        return Image.asset('assets/loading.gif', scale: 4.5);
                      }

                      return ListView.separated(
                        separatorBuilder: (_, __) => const SizedBox(height: 10),
                        itemCount: productType.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (_, index) {
                          if (provider.totalProgressItems[index] <= 0.0) {
                            return const SizedBox.shrink();
                          }

                          final currentDelivered =
                              provider.deliveredProgressItems[index];
                          final currentCancelled =
                              provider.cancelledProgressItems[index];
                          final currentPending =
                              provider.pendingProgressItems[index];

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

                  // Service Agreement ...

                  sizedBoxHT10,
                  InkWell(
                    onTap: () async {
                      print("Route Number for clik : $routeNumber");

                      final managerProviderServive =
                          Provider.of<SalesManagerHomeScreenProvider>(context,
                              listen: false);
                      // managerProviderServive.CheckServiceAgreementsForSalesMan(route: "8181",selectedDate: DateTime.now(),);
                      await managerProviderServive
                          .fetchServiceAgreementsForSalesMan(
                              DateTime.now(), 'route', routeNumber,
                              agreementType: "NEW");

                      print(
                          "Data count: ${managerProviderServive.serviceAgreementsBySalesMan.length}");
                      callNext(
                          ServiceAgreementScreenForSalesManager(
                            route: routeNumber,
                            userId: addedById,
                            userName: addedByName,
                            userPhone: addedByPhone,
                            staffId: '',
                            from: "route",
                          ),
                          context);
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
                                mainAxisAlignment: MainAxisAlignment
                                    .center, // Center vertically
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
                          }),
                          Icon(Icons.arrow_forward_ios,
                              size: 14,
                              color: grey5454), // Moved outside Column
                        ],
                      ),
                    ),
                  ),

                  // managerProvider.executivesForRoute.isEmpty?
                  // SizedBox():
                  _buildSectionWithHeader(
                    title: 'Sales Executives',
                    onAddTap: () {},
                    // onAddTap: () => callNext(AddSalesExecutive(), context),
                    child: _buildSalesExecutiveContent(context, addedById),
                  ),
                  // managerProvider.salesMenForRoute.isEmpty?
                  // SizedBox():
                  _buildSectionWithHeader(
                    title: 'Salesman',
                    onAddTap: () {},
                    // onAddTap: () => callNext(AddSalesmanScreen(), context),
                    child: _buildSalesmanContent(context),
                  ),
                  // managerProvider.driverForRoute.isEmpty?
                  //     SizedBox():
                  _buildSectionWithHeader(
                    title: 'Driver',
                    onAddTap: () {},
                    // onAddTap: () => callNext(AddDriverForRoute(), context),
                    child: _buildDriverContent(
                      context,
                    ),
                  ),
                  sizedBoxHT10,
                  Consumer<SalesManagerMainProvider>(
                      builder: (context15, managerProvider, _) {
                    return _buildBuildingTitleHeader(
                        title: 'Buildings',
                        onTap: () {
                          final today = DateFormat('EEEE')
                              .format(managerProvider.routeSelectedDate);
                          // managerProvider.getBuildingSettings(routeNumber,today);
                          managerProvider.setWeekDay(routeNumber, today);
                          callNext(
                              BuildingSettings(
                                routeNumber: routeNumber,
                              ),
                              context);
                        });
                  }),
                  sizedBoxHT20,
                  BuildingWithFloorsCardList(
                    addedByPhone: '',
                    addedById: '',
                    addedByName: '',
                    region: addedRegion,
                    regionId: regionId,
                    fromWhere: '',
                  ),
                  sizedBoxHT10,
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBarsColumn(BuildContext context) {
    return Consumer<MainProvider>(
      builder: (context, provider, _) {
        return Column(
          children: List.generate(
            4,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _buildProgressBarItem(
                  MediaQuery.of(context).size.width, index, provider),
            ),
          ),
        );
      },
    );
  }

  Widget _buildOptimizedSection({
    required Widget child,
    double bottomPadding = 10,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: child,
    );
  }

  Widget _buildSectionWithHeader({
    required String title,
    required VoidCallback onAddTap,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildOptimizedSection(
          child: _buildTitleHeader(
            title: title,
            onTap: onAddTap,
            backgroundColor: blue3F9D,
          ),
          bottomPadding: 20,
        ),
        child,
      ],
    );
  }

  Widget _buildSalesExecutiveContent(BuildContext context, String addedById) {
    final managerProvider = Provider.of<SalesManagerMainProvider>(context);
    final salesExecutivePro =
        Provider.of<SalesExecutiveScreenProvider>(context);

    if (managerProvider.filteredExecutivesForRoute.isEmpty) {
      return const Center(
          child: Text('No Sales Executives found for this route'));
    }

    return _buildOptimizedSection(
      child:
          Consumer<SalesManagerMainProvider>(builder: (context1, admin, child) {
        return ListView.builder(
          itemCount: managerProvider.filteredExecutivesForRoute.length,
          shrinkWrap: true,
          physics: const ScrollPhysics(),
          itemBuilder: (context2, index) {
            final executive = managerProvider.filteredExecutivesForRoute[index];
            return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: InkWell(
                  onTap: () {
                    final todayMidnight = DateTime(
                      DateTime.now().year,
                      DateTime.now().month,
                      DateTime.now().day,
                    );
                    admin.getSalesExecutiveEnquiry(
                      executive.staffId,
                      'SAVED',
                      executive.staffRegionId,
                      filterByDate: true,
                      filterDate: todayMidnight,
                    );
                    admin.getPhoneOrdersCount(addedById);
                    callNext(
                        SaleExecutiveScreenInfo(
                          vacationStatus: executive.vacationCustomer,
                          userId: addedById,
                          staffName: executive.staffName,
                          staffImage: executive.settingsimage,
                          staffPhoneNumber: executive.staffPhoneNumber,
                          staffRoutes: executive.staffRoute.join(", "),
                          staffEID: executive.staffEmiratesId,
                          staffEMPID: executive.staffEmployeeId,
                          staffId: executive.staffId,
                          status: executive.staffId,
                          staffLatitude: executive.stafflatitude,
                          staffLongitude: executive.stafflongitude,
                          staffRegion: executive.staffRegion,
                          staffRegionId: executive.staffRegionId,
                        ),
                        context);
                  },

                  // onTap: ()async {
                  //   managerProvider.getRouteNumbersForChange(regionId);
                  //   managerProvider.getDriverEnquiry(addedById,'SAVED',regionId,filterByDate: true,
                  //     filterDate: DateTime.now(),);
                  //   salesExecutivePro.onCategorySelected("Enquiries");
                  //   managerProvider.listenToUnseenNotificationCount(routeNumber,regionId,executive!.staffId);
                  //   callNext(SaleExecutiveForRoute(executive: executive,isSalesExecutive: true,route: routeNumber,regionId: regionId,), context);
                  //
                  // },
                  child: Container(
                    child: _buildContainersCard(
                      context,
                      staffData: executive,
                      section: "",
                      type: "Sales Executive",
                      executiveMemoryImage: executive.settingsimage,
                      personName: executive.staffName,
                    ),
                  ),
                ));
          },
        );
      }),
    );
  }

  Widget _buildSalesmanContent(BuildContext context) {
    final managerProvider = Provider.of<SalesManagerMainProvider>(context);
    final managerProviderServive =
        Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);

    if (managerProvider.salesExecutives.isEmpty) {
      return Center(child: Text('No SalesMen found for this route'));
    }

    return _buildOptimizedSection(
      child: ListView.builder(
        itemCount: managerProvider.salesMenForRoute.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context2, index) {
          // DateTime date = DateTime.now();
          final executive = managerProvider.salesMenForRoute[index];
          return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: InkWell(
                onTap: () async {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    },
                  );
                  final managerProviderServive =
                      Provider.of<SalesManagerHomeScreenProvider>(context,
                          listen: false);
                  final categoryProvider =
                      Provider.of<SalesmenHomescreenProvider>(context,
                          listen: false);
                  categoryProvider.selectCategory("Pending");
                  managerProvider.getRouteNumbersForChange(regionId);
                  print("1111111111111111");
                  managerProvider.getDriverEnquiry(
                    addedById,
                    'SAVED',
                    regionId,
                    filterByDate: true,
                    filterDate: DateTime.now(),
                  );
                  // final today = DateFormat('EEEE').format(date);
                  DateTime date = DateTime.now();
                  final first = DateTime(date.year, date.month, date.day);
                  final last = first
                      .add(const Duration(hours: 23, minutes: 59, seconds: 59));

                  await managerProviderServive
                      .fetchServiceAgreementsForSalesMan(
                    DateTime.now(),
                    'salesman',
                    executive.staffRoute.first,
                    agreementType: "NEW",
                    staffId: executive.staffId,
                  );
                  await managerProvider.fetchSalesGraphDataForSalesMen(
                      first,
                      last,
                      executive.staffRouteId.first,
                      executive.staffRoute.first,
                      executive.staffRegionId,
                      executive.staffId,
                      executive.section);
                  print("222222222222222" + executive.staffId);
                  Navigator.of(context).pop();
                  print("werftgh" + executive.staffRegionId);
                  print(executive.vacationCustomer);
                  print("erftggggggggg");
                  callNext(
                      SalesmanDetailsWithThreeTab(
                        vacationStatus: executive.vacationCustomer,
                        staffEMPID: executive.staffEmployeeId ?? '',
                        staffEID: executive.staffEmiratesId ?? '',
                        staffPhoneNumber: executive.staffPhoneNumber ?? '',
                        staffImage: executive.settingsimage,
                        staffName: executive.staffName ?? '',
                        staffRoutes: executive.staffRoute.join(",") ?? "",
                        staffId: executive.staffId ?? '',
                        status: executive.staffPhoneNumber ?? "",
                        staffLatitude: executive.stafflatitude ?? "",
                        staffLongitude: executive.stafflongitude ?? "",
                        addedByPhone: addedByPhone,
                        addedByName: addedByName,
                        addedById: addedById,
                        addedRegion: addedRegion,
                        routeId: routeId,
                        routeNumber: routeNumber,
                        staffRegionId: executive.staffRegionId,
                        staffSection: executive.section,
                        from: "route",
                      ),
                      context);
                },

                // callNext(SaleExecutiveForRoute(executive: executive,isSalesMen: true,route: routeNumber), context);

                child: Container(
                  child: _buildContainersCard(
                    context,
                    staffData: executive,
                    section: executive.section,
                    type: "SalesMan",
                    executiveMemoryImage: executive.settingsimage,
                    personName: executive.staffName,
                  ),
                ),
              ));
        },
      ),
    );
  }

  Widget _buildDriverContent(
    BuildContext context,
  ) {
    final managerProvider = Provider.of<SalesManagerMainProvider>(context);
    final driver = Provider.of<DriverProvider>(context);

    if (managerProvider.driverForRoute.isEmpty) {
      return Center(child: Text('No driver found for this route'));
    }

    return _buildOptimizedSection(
      child: ListView.builder(
        itemCount: managerProvider.driverForRoute.length,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (context, index) {
          final executive = managerProvider.driverForRoute[index];
          return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: InkWell(
                onTap: () async {
                  final provider = Provider.of<SalesManagerMainProvider>(
                      context,
                      listen: false);
                  provider.fetchDailyClosingStatus(
                      executive.staffRouteId.first, executive.staffRegionId);
                  provider.fetchAccountClosingStatusSalesMen(executive.staffId);

                  driver.fetchDriverStatus(executive.staffRouteId.first);
                  driver.getDamageDataForSalesManager(
                      executive.staffRouteId.first);
                  String routeStr = "";
                  int damagedCount = await managerProvider
                      .fetchDamagedBottlesCount(routeNumber);

                  if (executive.staffRoute != null &&
                      executive.staffRoute.isNotEmpty) {
                    routeStr = executive.staffRoute[0];
                  }
                  print("Selected route: " + routeStr);
                  // managerProvider.listenToUnseenNotificationCount(routeNumber,regionId,executive!.staffId);
                  callNext(
                      SaleExecutiveForRoute(
                        userId: addedById,
                        executive: executive,
                        isDriver: true,
                        route: routeStr,
                        damageCount: damagedCount,
                        regionId: regionId,
                        routeId: executive.staffRouteId.first,
                        staffId: executive.staffId ?? '',
                      ),
                      context);
                },
                child: Container(
                  child: _buildContainersCard(
                    context,
                    staffData: executive,
                    section: "",
                    type: "Sales Executive",
                    executiveMemoryImage: executive.settingsimage,
                    personName: executive.staffName,
                  ),
                ),
              ));
        },
      ),
    );
  }

  Widget _buildCalendarContainer() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(12),
      ),
      child: HorizontalCalendar(
        routeNumber: routeNumber,
      ),
    );
  }

  Widget _buildTodayOverviewTitle() {
    return Text(
      "Today's Overview",
      style: GoogleFonts.inter(
        color: black1111,
        fontWeight: FontWeight.w500,
        fontSize: 14,
      ),
    );
  }

  void showChangeRouteDialog(BuildContext context) {
    // showDialog(
    //   context: context,
    //   // builder: (BuildContext dialogContext) {
    //   //   return _buildOptimizedRouteChangeDialog(dialogContext);
    //   // },
    // );
  }

  // AlertDialog _buildOptimizedRouteChangeDialog(BuildContext context) {
  //   return AlertDialog(
  //     backgroundColor: whiteF4F4,
  //     insetPadding: const EdgeInsets.symmetric(horizontal: 10),
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(15),
  //     ),
  //     content: Container(
  //       width: 400,
  //       padding: const EdgeInsets.symmetric(vertical: 1),
  //       child: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           Text_Widget(
  //             text: 'Change Route',
  //             fontSize: font14,
  //             fontweight: wt600,
  //             color: black1111,
  //           ),
  //           // Existing dialog content remains the same
  //           const CustomDropDownButton(
  //             items: ['Fujaira','Deira','Jumeirah',' Al Barsha','Dubai'],
  //             label: 'Dubai',
  //             title: 'Region',
  //             textColor: black1111,
  //
  //           ),
  //           const CustomDropDownButton(
  //             items: ['Fujaira','Deira','Jumeirah',' Al Barsha','Dubai'],
  //             label: 'Dubai',
  //             title: 'Change to',
  //             textColor: black1111,
  //           ),
  //           const CustomDropDownButton(
  //             items: ['Section A','Section B'],
  //             label: 'Section A',
  //             title: 'Building Section',
  //             textColor: black1111,
  //           ),
  //
  //           sizedBoxHT10,
  //           Row(
  //             children: [
  //               Expanded(
  //                 child: SecondaryButton_Widget(text: 'Cancel', onPressed: (){
  //                  back(context);
  //                 }),
  //               ),
  //               sizedBoxWT5,
  //               Expanded(
  //                 child: PrimaryButton_Widget(text: 'Send Requests', onPressed: (){
  //                   back(context);
  //                 }),
  //               )
  //             ],
  //           )
  //         ],
  //       ),
  //     ),
  //   );
  // }

  Widget _buildStatusLegend() {
    return Row(
      children: [
        //  _buildStatusItem(Colors.lightBlueAccent.withOpacity(0.18), "Total"),
        sizedBoxWT10,
        _buildStatusItem(green34C7, "Delivered"),
        sizedBoxWT10,
        _buildStatusItem(blue32AD, "Pending"),
        sizedBoxWT10,
        _buildStatusItem(redFF3B30, "Cancelled"),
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

  Widget _buildContainersCard(
    BuildContext context, {
    required StaffDetailsClass staffData,
    required MemoryImage? executiveMemoryImage,
    required String personName,
    required String type,
    required String section,
  }) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.all(8),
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
                child: executiveMemoryImage != null
                    ? Image(
                        image: executiveMemoryImage,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          print("MemoryImage error: $error");
                          return _buildDefaultImage();
                        },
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
                          text: personName,
                          fontSize: 14,
                          fontweight: FontWeight.w500,
                          color: black1111,
                        ),
                        type == "SalesMan"
                            ? Text_Widget(
                                text: section,
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              )
                            : SizedBox(),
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
                                      text: staffData.staffEmployeeId,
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
                                text: staffData.staffPhoneNumber,
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                              sizedBoxWT3,
                              Text_Widget(
                                text: staffData.staffEmiratesId,
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                        // sizedBoxHT20,
                        Consumer<SalesManagerHomeScreenProvider>(
                            builder: (context1, value1, child) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 0.0, horizontal: 20),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                sizedBoxWT10,
                                InkWell(
                                  onTap: () {
                                    print('map Button clicked');
                                    final double latitude = double.tryParse(
                                            staffData.stafflatitude
                                                .toString()) ??
                                        0.0;
                                    final double longitude = double.tryParse(
                                            staffData.stafflongitude
                                                .toString()) ??
                                        0.0;

                                    launchMaps(latitude, longitude);
                                  },
                                  child: Image.asset(
                                    'assets/mapButton.png',
                                    scale: 3,
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                InkWell(
                                  onTap: () {
                                    whatsappLaunch(
                                        number: staffData.staffPhoneNumber,
                                        message: '');
                                  },
                                  child: Image.asset(
                                    'assets/whatsAppButton.png',
                                    scale: 3,
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                InkWell(
                                  onTap: () {
                                    launchUrl(Uri.parse(
                                        "tel://${staffData.staffPhoneNumber}"));
                                  },
                                  child: Image.asset(
                                    'assets/callButton.png',
                                    scale: 2.8,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          sizedBoxHT10,
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     staffData.staffRoute.length > 1
          //         ? Container(
          //       padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
          //       decoration: const BoxDecoration(
          //         borderRadius: BorderRadius.only(
          //           topRight: Radius.circular(26),
          //           bottomRight: Radius.circular(26),
          //         ),
          //         color: blueDBF3,
          //       ),
          //       child: Row(
          //         children: [
          //           const Text_Widget(
          //             text: "In charge Route",
          //             fontSize: 10,
          //             fontweight: FontWeight.w400,
          //             color: blue2C3F,
          //           ),
          //           sizedBoxWT5,
          //
          //           SingleChildScrollView(
          //             scrollDirection: Axis.horizontal,
          //             child: Row(
          //               children: [
          //                 ... staffData.staffRoute.map((route) {
          //                   return Padding(
          //                     padding: const EdgeInsets.only(left: 5),
          //                     child: Container(
          //                       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          //                       decoration: BoxDecoration(
          //                         color: whiteFFFF,
          //                         borderRadius: BorderRadius.circular(18),
          //                       ),
          //                       child: Center(
          //                         child: Text_Widget(
          //                           text: route,
          //                           fontSize: 12,
          //                           fontweight: FontWeight.w400,
          //                           color: Colors.black,
          //                         ),
          //                       ),
          //                     ),
          //                   );
          //                 }),
          //               ],
          //             ),
          //           ),
          //         ],
          //       ),
          //     )
          //         : Container(
          //       padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
          //       decoration: const BoxDecoration(
          //         borderRadius: BorderRadius.only(
          //           topRight: Radius.circular(26),
          //           bottomRight: Radius.circular(26),
          //         ),
          //         color: blueDBF3,
          //       ),
          //       child: Row(
          //         children: [
          //           const Text_Widget(
          //             text: "In charge Route",
          //             fontSize: 10,
          //             fontweight: FontWeight.w400,
          //             color: blue2C3F,
          //           ),
          //           sizedBoxWT5,
          //           Container(
          //             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          //             decoration: BoxDecoration(
          //               color: whiteFFFF,
          //               borderRadius: BorderRadius.circular(18),
          //             ),
          //             child: Center(
          //               child: Text_Widget(
          //                 text: staffData.staffRoute.isEmpty ? 'None' : staffData.staffRoute[0],
          //                 fontSize: 12,
          //                 fontweight: FontWeight.w400,
          //                 color: Colors.black,
          //               ),
          //             ),
          //           ),
          //         ],
          //       ),
          //     ),
          //     sizedBoxWT5,
          //   ],
          // )
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                // 👈 Wrap your Left side inside Flexible
                child: Container(
                  padding: const EdgeInsets.only(
                      top: 1, left: 6, right: 6, bottom: 1),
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
                        // 👈 Important: Expanded here for routes to scroll if needed
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: staffData.staffRoute.isNotEmpty
                                ? staffData.staffRoute.map((route) {
                                    return Padding(
                                      padding: const EdgeInsets.only(left: 5),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(18),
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
                                  }).toList()
                                : [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: 'None',
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: Colors.black,
                                        ),
                                      ),
                                    )
                                  ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxWT5, // Optional, small space after
            ],
          )
        ],
      ),
    );
  }

  Widget _buildTitleHeader({
    required String title,
    required VoidCallback onTap,
    required Color backgroundColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            color: black1111,
            fontWeight: FontWeight.w400,
            fontSize: 16,
          ),
        ),
        // InkWell(
        //   onTap: onTap,
        //   child: Container(
        //     width: 80,
        //     padding: const EdgeInsets.only(top: 4,  bottom: 4,),
        //     decoration: BoxDecoration(
        //       borderRadius: BorderRadius.circular(30),
        //       border: Border.all(color: blue3F9D, width: 1),
        //       color: Colors.transparent,
        //     ),
        //     child: Row(
        //       mainAxisAlignment: MainAxisAlignment.center,
        //       children: [
        //         const Icon(Icons.add_circle_outline, color: blue3F9D,size: 18,),
        //         const SizedBox(width: 3),
        //         Text_Widget(text: 'Add', fontSize: 14, fontweight: wt500,color: blue3F9D,),
        //       ],
        //     ),
        //   ),
        // ),
      ],
    );
  }

  Widget _buildProgressBarItem(double width, int index, MainProvider provider) {
    final progressBarItem = provider.progressBarsForRoute[index];
    List<String> percentText = ['60', '182', '560', '40'];

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: blueEEF8,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(width: width / 5, child: _buildItemIcon(index)),
          const SizedBox(width: 5),
          Expanded(child: _buildProgressBar(width, progressBarItem)),
          const SizedBox(width: 5),
          _buildTotalCountContainer(percentText[index]),
        ],
      ),
    );
  }

  Widget _buildItemIcon(int index) {
    final iconDetails = [
      ("assets/images/buildings.png", "Buildings", 4.0, blue8ED0),
      ("assets/images/user-group.png", "Customers", 3.8, blue8ED0),
      ("assets/images/waterbottle.png", "Bottles", 4.0, blue8ED0),
      ("assets/images/orderbox.png", "Phone Orders", 4.0, blue8ED0)
    ];

    final details = iconDetails[index];
    final color = details.$4;

    return Column(
      children: [
        Image.asset(
          details.$1,
          scale: details.$3,
          color: color,
        ),
        Text(
          details.$2,
          style: GoogleFonts.poppins(
            color: grey5454,
            fontWeight: FontWeight.w500,
            fontSize: 10,
          ),
        )
      ],
    );
  }

  Widget _buildProgressBar(double width, dynamic progressBarItem) {
    return Stack(
      children: [
        Container(
          width: width / 1.5,
          height: 22,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(23),
            color: Colors.grey[300],
          ),
        ),
        Row(
          children: [
            _buildProgressSection(
              progressBarItem.percentage1.toInt(),
              green34C7,
              isLeftRounded: progressBarItem.percentage2 == 0 &&
                  progressBarItem.percentage3 == 0,
            ),
            _buildProgressSection(
              progressBarItem.percentage2.toInt(),
              Colors.red.shade400,
            ),
            _buildProgressSection(
              progressBarItem.percentage3.toInt(),
              blue32AD,
              isRightRounded: progressBarItem.percentage1 == 0 &&
                  progressBarItem.percentage2 == 0,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProgressSection(int percentage, Color color,
      {bool isLeftRounded = false, bool isRightRounded = false}) {
    return Expanded(
      flex: percentage,
      child: Container(
        height: 22,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(isLeftRounded ? 4 : 0),
            right: Radius.circular(isRightRounded ? 4 : 0),
          ),
        ),
        child: percentage != 0
            ? Padding(
                padding: const EdgeInsets.only(left: 3),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    percentage.toString(),
                    style: GoogleFonts.inter(
                      color: whiteFFFF,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              )
            : const SizedBox(),
      ),
    );
  }

  Widget _buildTotalCountContainer(String percentageText) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        color: whiteFFFF,
      ),
      child: Text(
        percentageText,
        style: GoogleFonts.inter(
          color: black1111,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildBuildingTitleHeader({
    required String title,
    required VoidCallback onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            color: black1111,
            fontWeight: FontWeight.w400,
            fontSize: 16,
          ),
        ),
        InkWell(
          onTap: onTap,
          child: Container(
            padding:
                const EdgeInsets.only(top: 4, right: 8, bottom: 4, left: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: blueDBF3,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/images/buildingSettings.png',
                  scale: 4,
                  color: blue3F9D,
                ),
                const SizedBox(width: 3),
                Text_Widget(
                  text: 'Building Settings',
                  fontSize: 14,
                  fontweight: wt500,
                  color: blue3F9D,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

Widget _buildContainersCard(
  BuildContext context, {
  required List<String> routeNumbers,
  required String personImage,
  required String personName,
  required String empId,
  required String phoneNumber,
  required String eidNumber,
}) {
  final width = MediaQuery.of(context).size.width;

  return Container(
    padding: const EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              height: 70,
              width: width / 4.9,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(17),
                image: DecorationImage(
                  image: AssetImage(personImage),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    personName,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 5),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "EMP ID ",
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextSpan(
                          text: empId,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blue[800],
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    phoneNumber,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    eidNumber,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset(
                    'assets/mapButton.png',
                    scale: 2.8,
                  ),
                  Image.asset(
                    'assets/whatsAppButton.png',
                    scale: 2.8,
                  ),
                  Image.asset(
                    'assets/callButton.png',
                    scale: 2.8,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Container(
              padding:
                  const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(26),
                  bottomRight: Radius.circular(26),
                ),
                color: Colors.blue[200],
              ),
              child: Row(
                children: [
                  const Text(
                    "In charge Route",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      color: Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(width: 5),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: routeNumbers.map((route) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 5),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Center(
                              child: Text(
                                route,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

// Assume this is part of HorizontalCalendar widget ....

class HorizontalCalendar extends StatefulWidget {
  final String? routeNumber; // Added route number parameter

  const HorizontalCalendar({
    super.key,
    this.routeNumber, // Optional route number parameter
  });

  @override
  _HorizontalCalendarState createState() => _HorizontalCalendarState();
}

class _HorizontalCalendarState extends State<HorizontalCalendar> {
  late DateTime selectedDate;
  DateTime currentMonth = DateTime(DateTime.now().year, DateTime.now().month);
  final ScrollController _scrollController = ScrollController();
  bool _isInitialScroll = true;

  List<DateTime> generateDateList(DateTime month) {
    int daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    return List<DateTime>.generate(daysInMonth, (index) {
      return DateTime(month.year, month.month, index + 1);
    });
  }

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    selectedDate = DateTime(now.year, now.month, now.day);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToCurrentDate();
      Provider.of<SalesManagerMainProvider>(context, listen: false)
          .setSelectedDate(selectedDate);

      // If a route is available during initialization, load data
      // _loadDataIfRouteAvailable();
    });
  }

  void _scrollToCurrentDate() {
    if (!_isInitialScroll) return;
    List<DateTime> dateList = generateDateList(currentMonth);
    int currentIndex = dateList.indexWhere((date) =>
        date.day == selectedDate.day &&
        date.month == selectedDate.month &&
        date.year == selectedDate.year);
    if (currentIndex != -1) {
      double scrollTo =
          (currentIndex * 60.0) - (MediaQuery.of(context).size.width / 2) + 30;
      _scrollController.jumpTo(
          scrollTo.clamp(0, _scrollController.position.maxScrollExtent));
    }
    _isInitialScroll = false;
  }

  String? _getEffectiveRouteNumber() {
    final managerProvider =
        Provider.of<SalesManagerMainProvider>(context, listen: false);

    String? routeNumber = widget.routeNumber ??
        (managerProvider.routeNumber.isNotEmpty
            ? managerProvider.routeNumber[0]
            : null);

    return (routeNumber != null && routeNumber != "Select Route")
        ? routeNumber
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final managerProvider =
        Provider.of<SalesManagerMainProvider>(context, listen: false);
    List<DateTime> dateList = generateDateList(currentMonth);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, size: 12),
                onPressed: () {
                  setState(() {
                    currentMonth =
                        DateTime(currentMonth.year, currentMonth.month - 1);
                  });
                },
              ),
              Text_Widget(
                text: DateFormat.yMMMM().format(currentMonth),
                fontSize: font14,
                fontweight: wt600,
              ),
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios, size: 12),
                onPressed: () {
                  setState(() {
                    currentMonth =
                        DateTime(currentMonth.year, currentMonth.month + 1);
                  });
                },
              ),
            ],
          ),
        ),
        SizedBox(
          height: 65,
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            itemCount: dateList.length,
            itemBuilder: (context, index) {
              DateTime date = dateList[index];
              bool isSelected = date.year == selectedDate.year &&
                  date.month == selectedDate.month &&
                  date.day == selectedDate.day;
              bool isToday = date.day == DateTime.now().day &&
                  date.month == DateTime.now().month &&
                  date.year == DateTime.now().year;

              final today = DateTime(DateTime.now().year, DateTime.now().month,
                  DateTime.now().day);
              bool isPastOrToday = date.compareTo(today) <= 0;
              bool isFuture = date.compareTo(today) > 0;

              return GestureDetector(
                onTap: isPastOrToday
                    ? () async {
                        setState(() {
                          selectedDate = date;
                        });
                        managerProvider.setSelectedDate(date);

                        String? routeNumber = _getEffectiveRouteNumber();

                        if (routeNumber != null) {
                          print(
                              'Loading data for route: $routeNumber, date: $selectedDate');

                          DateTime startDate =
                              DateTime(date.year, date.month, date.day);
                          DateTime endDate = DateTime(
                              date.year, date.month, date.day, 23, 59, 59);

                          await managerProvider.fetchTodayDeliveriesCount(
                              '', routeNumber, startDate, endDate);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('route not fetch ..')),
                          );
                          print('No route selected or invalid route');
                        }
                      }
                    : null,
                child: Container(
                  width: 60,
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isSelected
                          ? [blueE9FF, blueFAFC, whiteFFFF]
                          : isToday
                              ? [
                                  blueE9FF.withOpacity(0.5),
                                  blueFAFC.withOpacity(0.5),
                                  whiteFFFF
                                ]
                              : [transparent, transparent],
                      begin: FractionalOffset.bottomCenter,
                      end: FractionalOffset.topCenter,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat.d().format(date),
                        style: TextStyle(
                          fontSize: font16,
                          color: isSelected
                              ? blue3F9D
                              : isToday
                                  ? blue3F9D.withOpacity(0.7)
                                  : isFuture
                                      ? Colors.grey.withOpacity(
                                          0.5) // Future dates are grayed out
                                      : Colors.black,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      Text(
                        DateFormat.E().format(date),
                        style: TextStyle(
                          fontSize: font16,
                          color: isSelected
                              ? blue3F9D
                              : isToday
                                  ? blue3F9D.withOpacity(0.7)
                                  : isFuture
                                      ? Colors.grey.withOpacity(
                                          0.5) // Future dates are grayed out
                                      : Colors.black,
                        ),
                      ),
                      if (isSelected)
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: blue3F9D,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class PendingDetailsCardWidget extends StatelessWidget {
  final String locationName;
  final String bottleCount;
  final bool showDeliveryButton;
  final bool showFloorToggleButton;
  final String? shareToDriveButtonName;
  final Color? shareToDriveButtonColor;
  final Color? shareToDriveButtonTextColor;
  final Color? shareToDriveButtonIconColor;
  String addedById;
  String addedByName;
  String addedByPhone;

  PendingDetailsCardWidget(
      {super.key,
      required this.locationName,
      required this.bottleCount,
      required this.showDeliveryButton,
      required this.showFloorToggleButton,
      this.shareToDriveButtonName,
      this.shareToDriveButtonColor,
      this.shareToDriveButtonTextColor,
      this.shareToDriveButtonIconColor,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<SalesmanProvider_SalesManager>(context);
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Main Card
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          // height: 87,
          decoration: BoxDecoration(
            color: blue3F9D,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                backgroundImage: AssetImage('assets/icons/buildingIcon.png'),
                radius: 23.64,
              ),
              const SizedBox(width: 15.6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(
                      text: locationName,
                      fontSize: 15,
                      fontweight: FontWeight.w700,
                      color: whiteFFFF,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'assets/icons/water_bottle.png',
                              color: whiteFFFF,
                              scale: 3,
                            ),
                            sizedBoxWT5,
                            Text(
                              bottleCount,
                              style: const TextStyle(
                                color: whiteFFFF,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        if (showDeliveryButton)
                          _buildDeliveryButton(width, height, context),
                        sizedBoxWT10,
                        if (showFloorToggleButton)
                          FloorToggleButton(
                            isVisible: controller.isFloorListVisible,
                            onToggle: controller.toggleFloorListVisibility,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Expanded Floor List
        if (controller.isFloorListVisible) _buildFloorList(context),
      ],
    );
  }

  Widget _buildFloorList(BuildContext context) {
    final controller = context.watch<SalesmanProvider_SalesManager>();

    final List<String> floorNames = ["Floor 01", "Floor 02", "Floor 03"];

    return ListView.builder(
      shrinkWrap: true,
      itemCount: floorNames.length,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => Column(
        children: [
          sizedBoxHT10,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(13.6),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 13.5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.layers_outlined, color: blue3F9D),
                sizedBoxWT10,
                Text(
                  floorNames[index],
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: blue3F9D),
                ),
                sizedBoxWT20,
                Image.asset(
                  'assets/icons/waterBottleIcon.png',
                  color: blue3F9D,
                ),
                const SizedBox(width: 5),
                const Text(
                  '60',
                  style: TextStyle(
                    color: blue3F9D,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const Spacer(),
                OrderToggleButton(
                  isVisible: controller.isDropdownOpen(index),
                  onToggle: () {
                    controller.toggleDropdown(index);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (controller.isDropdownOpen(index))
            OrderCardList(
              addedByPhone: addedByPhone,
              addedById: addedById,
              addedByName: addedByName,
              orders: [],
            ),
        ],
      ),
    );
  }

  Widget _buildDeliveryButton(
      double width, double height, BuildContext context) {
    return InkWell(
      onTap: () {
        if (shareToDriveButtonName == "Change Day or Route") {
          showChangeDayOrRouteDialog(context);
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        height: height / 28,
        decoration: BoxDecoration(
          color: shareToDriveButtonColor ?? whiteFFFF,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.transparent),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/icons/shareDeliverIcon (2).png",
              color: shareToDriveButtonIconColor ?? blue3F9D,
              scale: 3,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(
                shareToDriveButtonName ?? "Share to Drive",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: shareToDriveButtonTextColor ?? blue3F9D,
                    fontWeight: wt500,
                    fontSize: font14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showChangeDayOrRouteDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: whiteF4F4,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                sizedBoxHT10,
                Text_Widget(
                  text: 'Change Day or Route',
                  fontSize: font14,
                  fontweight: wt600,
                  color: black1111,
                ),
                const DropDownButton_Widget(
                  items: [
                    'Route 101',
                    'Route 102',
                    'Route 103',
                    'Route 104',
                    'Route 105'
                  ],
                  label: 'Route',
                  title: 'Category',
                ),
                sizedBoxHT10,
                const DropDownButton_Widget(
                  items: [
                    'Route 101',
                    'Route 102',
                    'Route 103',
                    'Route 104',
                    'Route 105'
                  ],
                  label: 'Route',
                  title: 'Change to',
                ),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Send Request",
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class MultiSegmentLinearIndicatorCustom extends StatefulWidget {
  final double width;
  final double lineHeight;
  final Radius barRadius;
  final bool animation;
  final int animationDuration;
  final Curve curve;
  final bool animateFromLastPercent;
  final List<SegmentLinearIndicatorCustom> segments;
  final bool showPercentages;

  const MultiSegmentLinearIndicatorCustom({
    super.key,
    required this.width,
    required this.lineHeight,
    required this.barRadius,
    this.animation = true,
    this.animationDuration = 1000,
    this.curve = Curves.easeInOut,
    this.animateFromLastPercent = false,
    required this.segments,
    this.showPercentages = true,
  });

  @override
  State<MultiSegmentLinearIndicatorCustom> createState() =>
      _MultiSegmentLinearIndicatorCustomState();
}

class _MultiSegmentLinearIndicatorCustomState
    extends State<MultiSegmentLinearIndicatorCustom> {
  late List<double> animatedPercents; // 0‑1 numbers

  @override
  void initState() {
    super.initState();
    animatedPercents = List.filled(widget.segments.length, 0.0);

    // start animation on next frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        for (int i = 0; i < widget.segments.length; i++) {
          animatedPercents[i] = _normSegments[i].percent;
        }
      });
    });
  }

  List<SegmentLinearIndicatorCustom> get _normSegments {
    final total =
        widget.segments.fold<double>(0.0, (sum, s) => sum + s.percent);

    if (total == 0) {
      // avoid /0
      return widget.segments.map((s) => s.copyWith(percent: 0)).toList();
    }

    return widget.segments
        .map((s) => s.copyWith(percent: s.percent / total))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final segs = _normSegments;

    return Stack(
      children: [
        SizedBox(
          width: widget.width,
          height: widget.lineHeight,
          child: ClipRRect(
            borderRadius: BorderRadius.all(widget.barRadius),
            clipBehavior: Clip.hardEdge,
            child: Row(children: _buildSegments(segs)),
          ),
        ),
        if (widget.showPercentages)
          Positioned(
            top: 1,
            child: SizedBox(
              width: widget.width,
              height: 20,
              child: _buildPercentageLabels(segs),
            ),
          ),
      ],
    );
  }

  List<Widget> _buildSegments(List<SegmentLinearIndicatorCustom> segs) {
    return List.generate(segs.length, (i) {
      final max = segs[i].percent > 0.0 ? segs[i].percent : 0.00001;
      final pct = animatedPercents[i].clamp(0.0, max);

      return Flexible(
        flex: (pct * 1000).round(),
        child: AnimatedContainer(
          duration: Duration(
              milliseconds: widget.animation ? widget.animationDuration : 0),
          curve: widget.curve,
          width: widget.width * pct,
          height: widget.lineHeight,
          color: widget.segments[i].color,
        ),
      );
    });
  }

  /// --------  Build labels  ------------------------------------------------

  Widget _buildPercentageLabels(List<SegmentLinearIndicatorCustom> segs) {
    return Stack(
        alignment: Alignment.center, children: _buildPercentagePositions(segs));
  }

  // List<Widget> _buildPercentagePositions(List<SegmentLinearIndicatorCustom> segs) {
  //   List<Widget> labels = [];
  //   double left = 0;
  //
  //   for (final s in segs) {
  //
  //     final segW = widget.width * s.percent;
  //     labels.add(Positioned(
  //       top: 0,
  //       left: left,
  //       width: segW,
  //       height: 20,
  //       child: Center(
  //         child: Text(
  //           s.originalCount!=0?'${(s.originalCount).round()}':'',
  //           style: const TextStyle(
  //             fontWeight: FontWeight.bold,
  //             fontSize: 12,
  //             color: Colors.white,
  //           ),
  //           overflow: TextOverflow.visible,
  //         ),
  //       ),
  //     ));
  //
  //     left += segW;
  //   }
  //   return labels;
  // }

  List<Widget> _buildPercentagePositions(
      List<SegmentLinearIndicatorCustom> segs) {
    List<Widget> labels = [];
    double left = 0;

    for (int i = 0; i < segs.length; i++) {
      final s = segs[i];
      final segW = widget.width * s.percent;

      // Skip zero-width segments
      if (segW < 1) continue;

      // Calculate center position for text
      final centerPos = left + (segW / 2);

      // Ensure text stays within bounds
      double textPosition = centerPos;
      if (textPosition < 10)
        textPosition = 10; // Keep text from going too far left
      if (textPosition > widget.width - 10)
        textPosition = widget.width - 10; // Keep text from going too far right

      labels.add(Positioned(
        top: 0,
        left: textPosition -
            10, // Center around the position with some adjustment
        width: 20, // Fixed width for the text container
        height: 20,
        child: Center(
          child: Text(
            s.originalCount != 0 ? '${(s.originalCount).round()}' : '',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.white,
            ),
            overflow: TextOverflow.visible,
          ),
        ),
      ));

      left += segW;
    }
    return labels;
  }
}

class SegmentLinearIndicatorCustom {
  final double percent;
  final double originalCount;
  final Color color;

  const SegmentLinearIndicatorCustom({
    required this.percent,
    required this.originalCount,
    required this.color,
  });

  SegmentLinearIndicatorCustom copyWith({
    double? percent,
    double? originalCount,
    Color? color,
  }) =>
      SegmentLinearIndicatorCustom(
        percent: percent ?? this.percent,
        originalCount: originalCount ?? this.originalCount,
        color: color ?? this.color,
      );
}

Widget _buildDefaultImage() {
  return Image.asset(
    'assets/images/personimg.png',
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return const Icon(
        Icons.account_circle,
        size: 50,
        color: Colors.grey,
      );
    },
  );
}
