import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import 'package:riviere/Modules/Salesman/controllers/authProviderForSalesMan.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/customersScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/homeScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../Constants/my_functions.dart';
import '../../../Driver/Provider/authProviderForDriver.dart';
import '../../../Sales Executive/views/notifications/notification_main_screen.dart';
import '../../controllers/ServiceRequestControllers.dart';
import '../../controllers/saleReportScreenController.dart';
import '../../controllers/salesManProvider.dart';
import '../../controllers/serviceAgreementController.dart';
import '../../models/ticketPendingModel.dart';
import '../profile/views/profileScreenForSalesman.dart';
import '../serviceAgreementScreen/serviceAgreementScreen.dart';
import '../serviceRequestScreen/serviceRequestListScreen.dart';

class NavBarScreenForSaleMan extends StatefulWidget {
  String userId,
      userName,
      userPhone,
      region,
      regionId,
      route,
      routeId,
      userDesignation;

  NavBarScreenForSaleMan({
    super.key,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    required this.route,
    required this.routeId,
    required this.userDesignation,
  });

  @override
  State<NavBarScreenForSaleMan> createState() => _NavBarScreenForSaleManState();
}

class _NavBarScreenForSaleManState extends State<NavBarScreenForSaleMan> {
  @override
  void initState() {
    super.initState();
    // Initialize section when the screen loads
    context.read<SalesManProvider>().initializeSection();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final salesManPro = Provider.of<SalesManProvider>(context, listen: false);
      final serviceReqPro =
          Provider.of<Servicerequestcontrollers>(context, listen: false);
      salesManPro.fetchAssignedPendingTasks(
        widget.regionId,
        widget.route,
        'SALESMAN',
        widget.userId,
        status: "Pending",
      );
      serviceReqPro.fetchPendingServiceRequests(
        widget.route,
        widget.regionId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    print(widget.route);
    print("widget.route");
    final homeProvider = Provider.of<SalesmenHomescreenProvider>(context);
    DriverProvider driverProvider = Provider.of<DriverProvider>(context);

    final List<Widget> pages = [
      HomeScreenForSalesMan(
        userName: widget.userName,
        route: widget.route,
        userPhone: widget.userPhone,
        userId: widget.userId,
        userDesignation: 'Salesman',
        regionId: widget.regionId,
        routeId: widget.routeId,
      ),
      SalesReportScreen(
        userId: widget.userId,
        route: widget.route,
        fromWhere: 'SALESMAN',
      ),
      CurrentStatusScreen(
        userId: widget.userId,
      ),
      ServiceAgreementScreenForSalesMan(
        userName: widget.userName,
        route: widget.route,
        userPhone: widget.userPhone,
        userId: widget.userId,
      ),
      CustomersScreen(
        userId: widget.userId,
        userName: widget.userName,
        userPhone: widget.userPhone,
        region: widget.region,
        regionId: widget.regionId,
        route: widget.route,
        fromWhere: 'SALESMAN',
      ),
    ];

    return Consumer<SalesExecutiveProvider>(
        builder: (context23, provider, child) {
      return WillPopScope(
        onWillPop: () async {
          final now = DateTime.now();
          if (provider.lastPressed == null ||
              now.difference(provider.lastPressed!) >
                  const Duration(seconds: 3)) {
            provider.lastPressed = now;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text(
                  'Press back again to exit',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
                duration: const Duration(seconds: 3),
                backgroundColor: Colors.grey[800],
                behavior: SnackBarBehavior.floating,
                padding: const EdgeInsets.symmetric(vertical: 8),
                margin:
                    const EdgeInsets.symmetric(horizontal: 80, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            );
            return false;
          }

          final result = await showExitDialog(context);
          return result ?? false;
        },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            scrolledUnderElevation: 0,
            backgroundColor: whiteFFFF,
            titleSpacing: 10,
            title: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    callNext(
                        ProfileScreenForSalesMan(
                          userId: widget.userId,
                          userPhone: widget.userPhone,
                          userName: widget.userName,
                        ),
                        context);
                  },
                  child: const CircleAvatar(
                    radius: 13,
                    backgroundImage: AssetImage('assets/person.png'),
                  ),
                ),
                const SizedBox(
                  width: 6,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Consumer<AuthProviderForSalesMan>(
                      builder: (context, authPro, child) {
                        String nameToShow = authPro.staffFirstName.isNotEmpty
                            ? authPro.staffFirstName
                            : widget.userName;
                        return ConstrainedBox(
                          constraints:
                              BoxConstraints(maxWidth: context.width * 0.32),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text_Widget(
                              text: nameToShow,
                              fontSize: 12.33,
                              fontweight: FontWeight.w600,
                              color: blue3F9D,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
                        builder: (context3, salesmanPro, homeProvider, child) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: PopupMenuButton<String>(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          onSelected: (value) async {
                            await salesmanPro.setSalesmanSection(value);
                            final prefs = await SharedPreferences.getInstance();
                            String route = prefs.getString('route') ?? "";
                            String regionId = prefs.getString('regionId') ?? "";
                            String section = prefs.getString('section') ?? "";
                            final routeIdList = prefs.getStringList('routeId');
                            String routeId =
                                (routeIdList != null && routeIdList.isNotEmpty)
                                    ? routeIdList.first
                                    : (prefs.getString('routeId') ?? '');
                            switch (homeProvider.selectedStatusCategory) {
                              case "Pending":
                                salesmanPro.buildingSearchClear();
                                homeProvider.selectCategory("Pending");
                                // onCategorySelected("Pending");
                                homeProvider.toggleModeBuildingList();
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                DateTime endDate = firstDate.add(const Duration(
                                    hours: 23, seconds: 59, minutes: 59));
                                String formattedDate =
                                    DateFormat('E,dd MMM').format(firstDate);
                                salesmanPro.updateHomeDate(formattedDate, day);
                                salesmanPro.fetchSaleBuildings(
                                    'pending',
                                    firstDate,
                                    endDate,
                                    routeId,
                                    route,
                                    regionId,
                                    section);
                                break;
                              case "Completed":
                                salesmanPro.buildingSearchClear();
                                homeProvider.selectCategory("Completed");
                                // onCategorySelected("Completed");
                                homeProvider.toggleModeBuildingList();
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                DateTime endDate = firstDate.add(const Duration(
                                    hours: 23, seconds: 59, minutes: 59));
                                String formattedDate =
                                    DateFormat('E,dd MMM').format(firstDate);
                                salesmanPro.updateHomeDate(formattedDate, day);
                                salesmanPro.fetchSaleBuildings(
                                    'completed',
                                    firstDate,
                                    endDate,
                                    routeId,
                                    route,
                                    regionId,
                                    section);
                                break;
                              case "Cancelled":
                                salesmanPro.buildingSearchClear();
                                homeProvider.selectCategory("Cancelled");
                                // onCategorySelected("Cancelled");
                                homeProvider.toggleModeBuildingList();
                                DateTime day = DateTime.now();
                                DateTime firstDate =
                                    DateTime(day.year, day.month, day.day);
                                DateTime endDate = firstDate.add(const Duration(
                                    hours: 23, seconds: 59, minutes: 59));
                                String formattedDate =
                                    DateFormat('E,dd MMM').format(firstDate);
                                salesmanPro.updateHomeDate(formattedDate, day);
                                await salesmanPro.fetchSaleBuildings(
                                    'cancelled',
                                    firstDate,
                                    endDate,
                                    routeId,
                                    route,
                                    regionId,
                                    section);
                                break;
                            }
                          },
                          itemBuilder: (context) => [
                            PopupMenuItem(
                                value: 'Section A',
                                child: Text(
                                  'Section A',
                                  style: GoogleFonts.poppins(
                                    textStyle: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14),
                                  ),
                                )),
                            PopupMenuItem(
                                value: 'Section B',
                                child: Text(
                                  'Section B',
                                  style: GoogleFonts.poppins(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14),
                                )),
                          ],
                          child: Row(
                            children: [
                              Consumer<SalesManProvider>(
                                builder: (context15, salesManPro, _) {
                                  return RouteTextWidget(
                                    route: widget.route,
                                    salesManProvider: salesManPro,
                                  );
                                },
                              ),
                              const Icon(Icons.keyboard_arrow_down,
                                  size: 18, color: blue3F9D),
                            ],
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ],
            ),
            actions: [
              Consumer2<Servicerequestcontrollers, SalesManProvider>(
                builder: (context78, serviceReqPro, salesmanPro, child) {
                  final hasLostCases = salesmanPro.ticketPendingTasks.any((t) =>
                      t.callType == "LostAdjustment" ||
                      t.callType == "LostAgreement");

                  final ticketsToShow = hasLostCases
                      ? salesmanPro.ticketPendingTasks
                          .fold<Map<String, TicketModelSm>>({}, (map, item) {
                            if (item.callType == "LostAdjustment" ||
                                item.callType == "LostAgreement") {
                              String uniqueKey =
                                  "${item.customerId}_${item.callType}";
                              map[uniqueKey] = item;
                            } else {
                              map[item.docId] = item;
                            }
                            return map;
                          })
                          .values
                          .toList()
                      : salesmanPro.ticketPendingTasks;

                  final int pendingTicketsCount = ticketsToShow.length;
                  final int pendingServiceCount =
                      serviceReqPro.pendingserviceRequests.length;
                  final int totalPendingCount =
                      pendingTicketsCount + pendingServiceCount;

                  return IconButton(
                    onPressed: () async {
                      serviceReqPro.setCategory('Pending');
                      DriverProvider driver =
                          Provider.of<DriverProvider>(context, listen: false);
                      salesmanPro.fetchAssignedPendingTasks(widget.regionId,
                          widget.route, 'SALESMAN', widget.userId);
                      salesmanPro
                          .fetchAssignedShiftedLocationTasks(widget.userId);
                      serviceReqPro.fetchPendingServiceRequests(
                        widget.route,
                        widget.regionId,
                      );
                      driver.fetchBottleProductIds();
                      // provider.fetchReturnProductTask(widget.regionId,widget.route);
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PendingTaskScreenForSalesMan(
                            addedById: widget.userId,
                            addedbyName: widget.userName,
                            addedbyPhone: widget.userPhone,
                            addedRoute: widget.route,
                            region: widget.region,
                            regionId: widget.regionId,
                            taskId: '',
                            fromWhere: 'SM',
                            routeId: widget.routeId,
                          ),
                        ),
                      );
                      if (mounted) {
                        salesmanPro.fetchAssignedPendingTasks(widget.regionId,
                            widget.route, 'SALESMAN', widget.userId);
                        serviceReqPro.fetchPendingServiceRequests(
                          widget.route,
                          widget.regionId,
                        );
                      }
                    },
                    icon: Badge.count(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      isLabelVisible: totalPendingCount > 0,
                      count: totalPendingCount,
                      child: const Icon(
                        Icons.task_outlined,
                        color:
                            blue3F9D, // Ensure blue3F9D is defined in your project
                      ),
                    ),
                  );
                },
              ),
              // Replaced StreamBuilder with static IconButton to prevent background query listens
              IconButton(
                onPressed: () {
                  callNext(
                      NotificationforSalesExecutive(
                        regionId: widget.regionId,
                        route: widget.route,
                        userId: widget.userId,
                        forSalesman: true,
                      ),
                      context);
                },
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: blue3F9D,
                ),
              ),
              Consumer<SalesManProvider>(
                  builder: (context45, salesmanPro, child) {
                return IconButton(
                    onPressed: () {
                      salesmanPro.fetchInformationForSalesman();
                      callNext(Information_Screen(), context);
                    },
                    icon: const Icon(
                      Icons.info_outline,
                      color: blue3F9D,
                    ));
              }),
              Consumer2<AuthProviderForDriver, SalesManProvider>(
                builder: (context45, driverAuthPro, salesManPro, child) {
                  return IconButton(
                      onPressed: () async {
                        // Show loader
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (BuildContext context) {
                            return Image.asset(
                              'assets/loading.gif',
                            );
                          },
                        );

                        try {
                          String? phoneNumber =
                              await salesManPro.fetchActiveDriverNumber(
                                  widget.route, widget.regionId);

                          if (phoneNumber != null) {
                            await salesManPro.switchToDriver();
                            await driverAuthPro.userAuthorizedForDriver(
                                phoneNumber, 'SALESMAN', context);
                          } else {
                            showSnackbar(context,
                                'No active driver found for this route');

                            if (context.mounted) Navigator.of(context).pop();
                          }
                        } catch (e) {
                          debugPrint("Error: $e");
                          if (context.mounted) Navigator.of(context).pop();
                        } finally {
                          // Close loader
                          // if (context.mounted) Navigator.of(context).pop();
                        }
                      },
                      icon: Image.asset("assets/icons/truck.png", scale: 3));
                },
              )
            ],
          ),
          body: pages[homeProvider.selectedIndex],
          // Display the selected page
          bottomNavigationBar: SafeArea(
            child: Container(
              width: 410,
              height: 65,
              decoration: BoxDecoration(
                color: blue3F9D,
                boxShadow: [
                  BoxShadow(
                    color: black0000.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: const Offset(0, 0.75),
                  ),
                ],
              ),
              child: Consumer5<
                      SalesmenHomescreenProvider,
                      SalesExecutiveProvider,
                      SalesManProvider,
                      SaleReportScreenProvider,
                      ServiceAgreementProviderForSalesMan>(
                  builder: (context23, homeProvider, salesExPro, salesManPro,
                      salesReportPro, serviceProvider, child) {
                return BottomNavigationBar(
                  currentIndex: homeProvider.selectedIndex,
                  onTap: (index) async {
                    final prefs = await SharedPreferences.getInstance();
                    String section = prefs.getString('section') ?? "";
                    final routeIdList = prefs.getStringList('routeId');
                    String routeId = (routeIdList != null && routeIdList.isNotEmpty)
                        ? routeIdList.first
                        : '';
                    homeProvider.onItemTapped(index);
                    switch (index) {
                      case 0:
                        debugPrint("🚀 [NAVBAR CASE 0 START] Tapped Pending Tab");
                        salesManPro.buildingSearchClear();
                        homeProvider.toggleModeBuildingList();
                        homeProvider.selectCategory("Pending");
                        homeProvider.toggleModeBuildingList();
                        
                        debugPrint("🚀 [NAVBAR CASE 0] Fetching notifications for Salesman...");
                        // salesExPro.fetchNotificationForSalesMan(
                        //     widget.regionId, widget.route);
                            
                        DateTime day = DateTime.now();
                        DateTime firstDate =
                            DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(
                            hours: 23, seconds: 59, minutes: 59));
                        salesManPro.updateHomeDate(
                            DateFormat('E,dd MMM').format(day), day);
                            
                        debugPrint("🚀 [NAVBAR CASE 0] Calling fetchSaleBuildings('pending')...");
                        salesManPro.fetchSaleBuildings(
                            'pending',
                            firstDate,
                            endDate,
                            routeId,
                            widget.route,
                            widget.regionId,
                            section);
                        debugPrint("🚀 [NAVBAR CASE 0 END] Dispatched fetchSaleBuildings");
                        break;
                      case 1:
                        DateTime day = DateTime.now();
                        DateTime firstDate =
                            DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(
                            hours: 23, seconds: 59, minutes: 59));
                        salesReportPro.setSalesDashboardDateDefault();
                        salesReportPro.fetchDashboardReportForSalesman(
                            widget.userId, firstDate, endDate);
                        salesReportPro.selectCategory('Dashboard');
                        salesManPro.fetchCreditAmount(widget.userId);
                        // salesManPro.fetchTotalPaidCreditAmount();
                        break;
                      case 2:
                        driverProvider.getDamageDataHome();
                        driverProvider.fetchDriverStatus(widget.routeId);
                        driverProvider.getStaffCoupons(widget.userId);
                        salesManPro.fetchDailyClosingStatus(
                            widget.regionId, widget.route);
                        salesManPro.fetchDashboardData(
                            widget.regionId, widget.route, widget.userId);
                        log("called9999");
                        break;
                      case 3:
                        DateTime day = DateTime.now();
                        DateTime firstDate =
                            DateTime(day.year, day.month, day.day);
                        DateTime endDate = DateTime(
                            day.year, day.month, day.day, 23, 59, 59, 999);
                        serviceProvider.fetchServiceAgreementsForSalesMan(
                            widget.userId, "NEW", firstDate, endDate);
                        serviceProvider.updateSelectDateExtra(day);
                        break;
                      case 4:
                        salesManPro.categorySelection('Customers');
                        salesExPro.clearCalenderVariables();
                        break;
                    }
                  },
                  backgroundColor: blue3F9D,
                  selectedLabelStyle:
                      TextStyle(color: whiteFFFF, fontSize: font10),
                  unselectedLabelStyle:
                      TextStyle(color: whiteFFFF, fontSize: font10),
                  unselectedItemColor: whiteFFFF,
                  selectedItemColor: whiteFFFF,
                  showUnselectedLabels: true,
                  type: BottomNavigationBarType.fixed,
                  items: <BottomNavigationBarItem>[
                    BottomNavigationBarItem(
                      icon: Container(
                        height: 29,
                        width: 29,
                        decoration: BoxDecoration(
                            color: homeProvider.selectedIndex == 0
                                ? blue8ED0
                                : null,
                            borderRadius: BorderRadius.circular(9)),
                        child: Image.asset(scale: 2.5, 'assets/icons/home.png'),
                      ),
                      label: 'Home',
                    ),
                    BottomNavigationBarItem(
                      icon: Container(
                        height: 29,
                        width: 29,
                        decoration: BoxDecoration(
                            color: homeProvider.selectedIndex == 1
                                ? blue8ED0
                                : null,
                            borderRadius: BorderRadius.circular(9)),
                        child: Image.asset(
                            scale: 2.5, 'assets/icons/salesReport_Icon.png'),
                      ),
                      label: 'Sales Report',
                    ),
                    BottomNavigationBarItem(
                      icon: Container(
                        height: 29,
                        width: 29,
                        decoration: BoxDecoration(
                            color: homeProvider.selectedIndex == 2
                                ? blue8ED0
                                : null,
                            borderRadius: BorderRadius.circular(9)),
                        child: Image.asset(
                            scale: 2.5, 'assets/icons/vehicleStatus_icon.png'),
                      ),
                      label: 'Current Status',
                    ),
                    BottomNavigationBarItem(
                      icon: Container(
                        height: 29,
                        width: 29,
                        decoration: BoxDecoration(
                            color: homeProvider.selectedIndex == 3
                                ? blue8ED0
                                : null,
                            borderRadius: BorderRadius.circular(9)),
                        child: Image.asset(
                            scale: 1.2,
                            'assets/icons/ServiceAgreementIcon.png'),
                      ),
                      label: 'Agreements',
                    ),
                    BottomNavigationBarItem(
                      icon: Container(
                        height: 29,
                        width: 29,
                        decoration: BoxDecoration(
                            color: homeProvider.selectedIndex == 4
                                ? blue8ED0
                                : null,
                            borderRadius: BorderRadius.circular(9)),
                        child: Image.asset(
                            scale: 2.5, 'assets/icons/customers_Icon.png'),
                      ),
                      label: 'Customers',
                    ),
                  ],
                );
              }),
            ),
          ),
        ),
      );
    });
  }

  void _showDropdownMenu(BuildContext context, homeProvider) {
    showMenu(
      color: whiteFFFF,
      context: context,
      position:
          const RelativeRect.fromLTRB(45, 75, 100, 100), // Adjust as needed
      items: [
        PopupMenuItem(
          value: "Root No :101 A",
          child: const Text("Root No :101 A"),
        ),
        PopupMenuItem(
          value: "Root No :102 B",
          child: const Text("Root No :102 B"),
        ),
      ],
    ).then((value) {
      if (value != null) {
        homeProvider.setSelectedValue(value); // Update via Provider
      }
    });
  }
}

class RouteTextWidget extends StatelessWidget {
  final String route;
  final SalesManProvider salesManProvider;

  const RouteTextWidget({
    super.key,
    required this.route,
    required this.salesManProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context, provider, _) {
        final baseText = 'Route: $route';
        final section = provider.section;
        return Text(
          section != null ? '$baseText $section' : baseText,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: blue3F9D,
          ),
        );
      },
    );
  }
}
