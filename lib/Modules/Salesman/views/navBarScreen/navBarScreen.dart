import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/customersScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/homeScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/service_request_orderlist.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/notificationScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/my_functions.dart';
import '../../../Driver/Provider/authProviderForDriver.dart';
import '../../../Sales Executive/views/notifications/notification_main_screen.dart';
import '../../controllers/ServiceRequestControllers.dart';
import '../../controllers/customerStatusScreenController.dart';
import '../../controllers/saleReportScreenController.dart';
import '../../controllers/salesManProvider.dart';
import '../../controllers/serviceAgreementController.dart';
import '../loginScreen/profileScreenForSalesman.dart';
import '../serviceAgreementScreen/serviceAgreementScreen.dart';
import '../serviceRequestScreen/serviceRequestListScreen.dart';

class NavBarScreenForSaleMan extends StatelessWidget {
  String userId, userName, userPhone, region, regionId, route, routeId,userDesignation;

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
  Widget build(BuildContext context) {

    final homeProvider = Provider.of<SalesmenHomescreenProvider>(context);
    DriverProvider driverProvider = Provider.of<DriverProvider>(context);
    final List<Widget> pages = [
      HomeScreenForSalesMan(
        userName: userName,
        route: routeId,
        userPhone: userPhone,
        userId: userId,
        userDesignation: 'Salesman', regionId: regionId, routeId: routeId,
      ),
      SalesReportScreen(
        userId: userId,
        route: route,
        fromWhere: 'SALESMAN',
      ),
      CurrentStatusScreen(),
      ServiceAgreementScreenForSalesMan(
        userName: userName,
        route: route,
        userPhone: userPhone,
        userId: userId,
      ),
      CustomersScreen(
        userId: userId,
        userName: userName,
        userPhone: userPhone,
        region: region,
        regionId: regionId,
        route: route,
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
            title: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    callNext(
                        ProfileScreenForSalesMan(
                          userId: userId,
                          userPhone: userPhone,
                          userName: userName,
                        ),
                        context);
                  },
                  child: const CircleAvatar(
                    radius: 13,
                    backgroundImage: AssetImage('assets/person.png'),
                  ),
                ),
                const SizedBox(
                  width: 7,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: userName,
                      fontSize: 12.53,
                      fontweight: FontWeight.w600,
                      color: blue3F9D,
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                    // Container(
                    //   padding: const EdgeInsets.symmetric(horizontal: 5),
                    //   decoration: BoxDecoration(
                    //       color: blueF3FF,
                    //       borderRadius: BorderRadius.circular(4)),
                    //   child: Row(
                    //     children: [
                    //       Text(
                    //         'Route No :$route',
                    //         style: const TextStyle(
                    //           fontSize: 12.73,
                    //           fontWeight: FontWeight.w600,
                    //           color: blue3F9D,
                    //         ),
                    //       ),
                    // const Icon(Icons.keyboard_arrow_down, size: 20, color: blue3F9D),
                    //     ],
                    //   ),
                    // )


            Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
             builder: (context3,salesmanPro,homeProvider,child) {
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
                    salesmanPro.setSalesmanSection(value);
                    switch(homeProvider.selectedStatusCategory){
                      case "Pending":
                        final prefs = await SharedPreferences.getInstance();
                        String? route =  prefs.getString('route');
                        String? section = prefs.getString('section');
                        salesmanPro.buildingSearchClear();
                        homeProvider.selectCategory("Pending");
                        // onCategorySelected("Pending");
                        homeProvider.toggleModeBuildingList();
                        DateTime day = DateTime.now();
                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                        String formattedDate = DateFormat('E,dd MMM').format(firstDate);
                        salesmanPro.updateHomeDate(formattedDate,day);
                        salesmanPro.fetchPendingSaleBuildings(firstDate,endDate,route!,section!);
                        break;
                        case "Completed":
                          final prefs = await SharedPreferences.getInstance();
                          String? route =  prefs.getString('route');
                          String? section = prefs.getString('section');
                          salesmanPro.buildingSearchClear();
                          homeProvider.selectCategory("Completed");
                          // onCategorySelected("Completed");
                          homeProvider.toggleModeBuildingList();
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                          String formattedDate = DateFormat('E,dd MMM').format(firstDate);
                          salesmanPro.updateHomeDate(formattedDate,day);
                          salesmanPro.fetchCompletedSaleBuildings(firstDate,endDate,route!,section!);
                        break;
                        case "Cancelled":
                          final prefs = await SharedPreferences.getInstance();
                          String? route =  prefs.getString('route');
                          String? section = prefs.getString('section');
                          salesmanPro.buildingSearchClear();
                          homeProvider.selectCategory("Cancelled");
                          // onCategorySelected("Cancelled");
                          homeProvider.toggleModeBuildingList();
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                          String formattedDate = DateFormat('E,dd MMM').format(firstDate);
                          salesmanPro.updateHomeDate(formattedDate,day);
                          await salesmanPro.fetchCancelledSaleBuilding(firstDate, endDate,route!,section!);
                        break;

                    }
                  },
                  itemBuilder: (context) => [
                     PopupMenuItem(value: 'Section A', child: Text('Section A',  style: GoogleFonts.poppins(
                      textStyle: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight:FontWeight.w500,
                          fontSize: 14),
                    ),)),
                     PopupMenuItem(value: 'Section B', child: Text('Section B',style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontWeight:FontWeight.w500,
                        fontSize: 14),)),
                  ],
                  child: Row(
                    children: [
                      Consumer<SalesManProvider>(
                        builder: (context33,salesManPro,child) {
                          return FutureBuilder<String?>(
                            future: salesManPro.salesmanSection(),
                            builder: (context88, snapshot) {
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return Text('Route :$route ...',style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: blue3F9D,
                                ),); // show loading placeholder
                              } else if (snapshot.hasData) {
                                return Text('Route :$route ${snapshot.data}',style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: blue3F9D,
                                ),);
                              } else {
                                return Text('Route :$route',  style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: blue3F9D,
                                ),);
                              }
                            },
                          );
                        }
                      ),
                      const Icon(Icons.keyboard_arrow_down, size: 18, color: blue3F9D),
                    ],
                  ),
                ),
              );
            }
          ),

          ],
                ),
              ],
            ),
            actions: [
              Consumer<Servicerequestcontrollers>(
                builder: (context, provider, child) {
                  return Stack(
                    clipBehavior: Clip.none,
                    // Allows badge to overflow outside the stack
                    children: [
                      IconButton(
                        onPressed: () {
                          provider.fetchPendingServiceRequests(route);
                    callNext(Servicerequestlistscreen(
                      addedById: userId,
                      addedbyName: userName,
                      addedbyPhone: userPhone,
                      addedRoute: route,
                    ), context);
                        },
                        icon: const Icon(
                          Icons.task_outlined,
                          color:
                              blue3F9D, // Ensure blue3F9D is defined in your project
                        ),
                      ),
                      if (provider.pendingServiceRequestsCount > 0)
                        Positioned(
                          right: 8,
                          top: 2,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red, // Badge background color
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 16,
                              minHeight: 16,
                            ),
                            child: Text(
                              '${provider.pendingServiceRequestsCount}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
              // IconButton(
              //   onPressed: () {
              //     Navigator.push(
              //         context,
              //         MaterialPageRoute(
              //           builder: (context) => NotificationScreen(),
              //         ));
              //   },
              //   icon: const Icon(
              //     Icons.notifications_outlined,
              //     color: blue3F9D,
              //   ),
              // ),

              StreamBuilder<int>(
                  stream: provider.getUnreadNotificationsCountForSalesExecutive(regionId,route),
                  initialData: 0,
                  builder: (context47, snapshot) {
                    int notViewedCount = snapshot.data ?? 0;
                    return IconButton(
                      onPressed: () {
                        callNext(const NotificationforSalesExecutive(), context);
                        provider.markNotificationsAsViewed(userId);
                      },
                      icon: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const Icon(
                            Icons.notifications_outlined,
                            color: blue3F9D, // Replace with your blue color
                            size: 24,
                          ),
                          if (notViewedCount > 0)
                            Positioned(
                              right: -2,
                              top: -4,
                              child: Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 17,
                                  minHeight: 17,
                                ),
                                child:  Center(
                                  child: Text(
                                    notViewedCount.toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    );
                  }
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

              // Consumer2<AuthProviderForDriver, SalesManProvider>(
              //   builder: (context45, driverAuthPro, salesManPro, child) {
              //     return IconButton(
              //       onPressed: () async {
              //         // Show loader
              //         showDialog(
              //           context: context,
              //           barrierDismissible: false,
              //           builder: (BuildContext context) {
              //             return  Center(
              //               // child: CircularProgressIndicator(),
              //               child:Image.asset('assets/loading.gif', scale: 4.5,)
              //             );
              //           },
              //         );
              //
              //         try {
              //           String? phoneNumber = await salesManPro.fetchActiveDriverNumber(route, regionId);
              //
              //           if (phoneNumber != null) {
              //             await salesManPro.switchToDriver();
              //             await driverAuthPro.userAuthorizedForDriver(phoneNumber,'SALESMAN',context);
              //           } else {
              //             showSnackbar(context, 'No active driver found for this route');
              //             print("No active driver found for this route and region.");
              //             if (context.mounted) Navigator.of(context).pop();
              //           }
              //         } catch (e) {
              //           debugPrint("Error: $e");
              //           if (context.mounted) Navigator.of(context).pop();
              //         } finally {
              //           // Close loader
              //           // if (context.mounted) Navigator.of(context).pop();
              //         }
              //       },
              //       icon: const Icon(
              //         Icons.drive_eta_rounded,
              //         color: blue3F9D,
              //       ),
              //     );
              //   },
              // )


            ],
          ),
          body: pages[homeProvider.selectedIndex],
          // Display the selected page
          bottomNavigationBar: Container(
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
                  String? section = prefs.getString('section');
                  homeProvider.onItemTapped(index);
                  switch (index) {
                    case 0:
                      salesManPro.buildingSearchClear();
                      homeProvider.toggleModeBuildingList();
                      homeProvider.selectCategory("Pending");
                      homeProvider.toggleModeBuildingList();
                      salesExPro.fetchNotificationForSalesExecutive(regionId,route);
                      DateTime day = DateTime.now();
                      DateTime firstDate =
                          DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(
                          const Duration(hours: 23, seconds: 59, minutes: 59));
                      salesManPro.updateHomeDate(
                          DateFormat('E,dd MMM').format(day), day);
                      salesManPro.fetchPendingSaleBuildings(firstDate, endDate,route,section!);
                      break;
                    case 1:
                      DateTime day = DateTime.now();
                      DateTime firstDate =
                          DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(
                          const Duration(hours: 23, seconds: 59, minutes: 59));
                      salesReportPro.setSalesDashboardDateDefault();
                      salesReportPro.fetchDashboardReportForSalesman(
                          userId, firstDate, endDate);
                      salesReportPro.selectCategory('Dashboard');
                      break;
                    case 2:
                      salesManPro.fetchDailyClosingStatus(regionId,route);
                      driverProvider.getDamageData(route);
                      driverProvider.fetchDriverStatus(routeId);
                      break;
                    case 3:
                      DateTime day = DateTime.now();
                      DateTime firstDate =
                          DateTime(day.year, day.month, day.day);
                      DateTime endDate = DateTime(
                          day.year, day.month, day.day, 23, 59, 59, 999);
                      serviceProvider.fetchServiceAgreementsForSalesMan(
                          userId, "NEW", firstDate, endDate);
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
                          color:
                              homeProvider.selectedIndex == 0 ? blue8ED0 : null,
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
                          color:
                              homeProvider.selectedIndex == 1 ? blue8ED0 : null,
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
                          color:
                              homeProvider.selectedIndex == 2 ? blue8ED0 : null,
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
                          color:
                              homeProvider.selectedIndex == 3 ? blue8ED0 : null,
                          borderRadius: BorderRadius.circular(9)),
                      child: Image.asset(
                          scale: 1.2, 'assets/icons/ServiceAgreementIcon.png'),
                    ),
                    label: 'Agreements',
                  ),
                  BottomNavigationBarItem(
                    icon: Container(
                      height: 29,
                      width: 29,
                      decoration: BoxDecoration(
                          color:
                              homeProvider.selectedIndex == 4 ? blue8ED0 : null,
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
