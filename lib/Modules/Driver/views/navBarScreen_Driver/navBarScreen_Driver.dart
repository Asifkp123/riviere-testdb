import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/Provider/authProviderForDriver.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/homeScreen.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/profileScreenForDriver.dart'
    show ProfileScreenForDriver;
import 'package:riviere/Modules/Salesman/controllers/authProviderForSalesMan.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../Salesman/views/customerScreen/customersScreen.dart';
import '../../../Salesman/views/serviceAgreementScreen/serviceAgreementScreen.dart';
import '../../../Salesman/views/serviceRequestScreen/serviceRequestListScreen.dart';
import 'package:riviere/Modules/Salesman/models/ticketPendingModel.dart';
import '../inventory/inventoryScreen_ForDriver.dart';
import '../salesmanAssigned/views/salesmanAssigned_Home/salesmanAssigned_Homescreen.dart';
import '../stockTransferScreen/StockTransferScreen_ForDriver.dart';

class NavBarScreen_Driver extends StatefulWidget {
  final String userName;
  final String userId;
  final String userPhone;
  final String userRouteNumber;
  final String userRegionId;
  final String userRegion;
  final String userDesignation;
  final String userRouteId;

  const NavBarScreen_Driver({
    super.key,
    required this.userName,
    required this.userId,
    required this.userPhone,
    required this.userRouteNumber,
    required this.userRegionId,
    required this.userRegion,
    required this.userDesignation,
    required this.userRouteId,
  });

  @override
  State<NavBarScreen_Driver> createState() => _NavBarScreen_DriverState();
}

class _NavBarScreen_DriverState extends State<NavBarScreen_Driver> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final driverProv = Provider.of<DriverProvider>(context, listen: false);
      driverProv.getStockTransferPending();
      driverProv.getDriverPendingCoupons(widget.userId);
      final salesManPro = Provider.of<SalesManProvider>(context, listen: false);
      final serviceReqPro =
          Provider.of<Servicerequestcontrollers>(context, listen: false);
      salesManPro.fetchAssignedPendingTasks(
        widget.userRegionId,
        widget.userRouteNumber,
        'DRIVER',
        widget.userId,
        status: "Pending",
      );
      serviceReqPro.fetchPendingServiceRequests(
        widget.userRouteNumber,
        widget.userRegionId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    print("userid ${widget.userId} ${widget.userDesignation}");

    final List<Widget> _pages = [
      HomeScreen_Driver(
        userName: widget.userName,
        userId: widget.userId,
        userPhone: widget.userPhone,
        userRoute: widget.userRouteNumber,
        userRegionId: widget.userRegionId,
        userRegion: widget.userRegion,
        userDesignation: widget.userDesignation,
        userRouteId: widget.userRouteId,
      ),
      stockTransferScreenForDriver(
        addedByPhone: widget.userPhone,
        addedById: widget.userId,
        addedByName: widget.userName,
        userRoute: widget.userRouteNumber,
        userRegionId: widget.userRegionId,
        userRegion: widget.userRegion,
        userRouteId: widget.userRouteId,
        userDesignation: widget.userDesignation,
      ),
      SalesmanAssignedHomeScreen(
        userId: widget.userId,
        userPhone: widget.userPhone,
        userName: widget.userName,
        userRouteNumber: widget.userRouteNumber,
        userRegionId: widget.userRegionId,
      ),
      ServiceAgreementScreenForSalesManDriver(
        userName: widget.userName,
        route: widget.userRouteNumber,
        userPhone: widget.userPhone,
        userId: widget.userId,
      ),
      InventoryReport_driver(
        staffId: widget.userId,
        routeId: widget.userRouteId,
      ),
    ];
    final driverProvider = Provider.of<DriverProvider>(context, listen: false);
    final salesManPro = Provider.of<SalesManProvider>(context, listen: false);
    return Consumer<DriverProvider>(builder: (context1, value, child) {
      return WillPopScope(
        onWillPop: () async {
          final smData = await salesManPro.fetchSMSharedPrefs();
          print("C : ${smData['SM_userId']}");
          if (smData['SM_userId'] != null) {
            // salesManPro.switchToSalesman();
            print("entered to :");
            return false;
          } else {
            return showExitPopup(context);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            backgroundColor: Colors.white,
            toolbarHeight: 66,
            elevation: 0,
            titleSpacing: 0,
            leading: InkWell(
              onTap: () {
                callNext(
                  ProfileScreenForDriver(
                    userId: widget.userId,
                    userName: widget.userName,
                    userPhone: widget.userPhone,
                  ),
                  context,
                );
              },
              child: Transform.scale(
                scale: 0.6,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.white,
                    child: ClipOval(
                      child: value.currentStaffDetails != null &&
                              value.currentStaffDetails!.staffImage.isNotEmpty
                          ? Image.memory(
                              base64Decode(
                                  value.currentStaffDetails!.staffImage),
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset('assets/person.png',
                                    fit: BoxFit.cover);
                              },
                            )
                          : Image.asset('assets/person.png', fit: BoxFit.cover),
                    ),
                  ),
                ),
              ),
            ),
            title: FittedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text_Widget(
                      //   text: userName ,
                      //   fontSize: font14,
                      //   color: blue3F9D,
                      //   fontweight: wt600,
                      // ),
                      Consumer<AuthProviderForDriver>(
                        builder: (context, authPro, child) {
                          String nameToShow = authPro.driverFirstName.isNotEmpty
                              ? authPro.driverFirstName
                              : widget.userName;
                          return ConstrainedBox(
                            constraints:
                                BoxConstraints(maxWidth: context.width * 0.32),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Text_Widget(
                                text: nameToShow,
                                fontSize: font14,
                                color: blue3F9D,
                                fontweight: wt600,
                              ),
                            ),
                          );
                        },
                      ),
                      Text_Widget(
                        text: (driverProvider.currentStaffDetails?.staffRoute !=
                                    null &&
                                driverProvider
                                    .currentStaffDetails!.staffRoute.isNotEmpty)
                            ? driverProvider
                                .currentStaffDetails!.staffRoute.first
                            : (widget.userRouteNumber.isNotEmpty
                                ? widget.userRouteNumber
                                : ''),
                        fontSize: font14,
                        color: grey5454,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ],
              ),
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
                      salesmanPro.fetchAssignedPendingTasks(widget.userRegionId,
                          widget.userRouteNumber, 'DRIVER', widget.userId);
                      salesmanPro
                          .fetchAssignedShiftedLocationTasks(widget.userId);
                      serviceReqPro.fetchPendingServiceRequests(
                        widget.userRouteNumber,
                        widget.userRegionId,
                      );
                      driver.fetchBottleProductIds();
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PendingTaskScreenForSalesMan(
                            addedById: widget.userId,
                            addedbyName: widget.userName,
                            addedbyPhone: widget.userPhone,
                            addedRoute: widget.userRouteNumber,
                            region: widget.userRegion,
                            regionId: widget.userRegionId,
                            taskId: '',
                            fromWhere: 'DRIVER',
                            routeId: widget.userRouteId,
                          ),
                        ),
                      );
                      if (mounted) {
                        salesmanPro.fetchAssignedPendingTasks(
                            widget.userRegionId,
                            widget.userRouteNumber,
                            'DRIVER',
                            widget.userId);
                        serviceReqPro.fetchPendingServiceRequests(
                          widget.userRouteNumber,
                          widget.userRegionId,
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
                        color: blue3F9D,
                      ),
                    ),
                  );
                },
              ),
              InkWell(
                onTap: () {
                  callNext(
                      CustomersScreen(
                          regionId: widget.userRegionId,
                          region: widget.userRegion,
                          userName: widget.userName,
                          route: widget.userRouteNumber,
                          userId: widget.userId,
                          userPhone: widget.userPhone,
                          fromWhere: 'DRIVER'),
                      context);
                },
                child: Icon(
                  Icons.people,
                  size: 30,
                  color: blue3F9D,
                ),
              ),
              sizedBoxWT10,
              Consumer<DriverProvider>(builder: (context4, value4, child) {
                return Stack(
                  children: [
                    InkWell(
                      onTap: () {
                        value4.markNotificationsAsRead();
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NotificationScreen_Driver(),
                            ));
                      },
                      child: const Icon(
                        Icons.notifications_outlined,
                        size: 32,
                        color: blue3F9D,
                      ),
                    ),
                    Consumer<DriverProvider>(
                      builder: (context1, value, child) {
                        if (value.unreadCount > 0) {
                          return Positioned(
                            right: 0,
                            top: 0,
                            child: CircleAvatar(
                              radius: 7,
                              backgroundColor: red3B30,
                              child: Center(
                                child: Text_Widget(
                                  text: value.unreadCount.toString(),
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          );
                        } else {
                          return SizedBox.shrink();
                        }
                      },
                    ),
                  ],
                );
              }),
              sizedBoxWT5,
              IconButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Information_Screen(),
                        ));
                  },
                  icon: const Icon(
                    Icons.info_outline,
                    color: blue3F9D,
                    size: 28,
                  )),
              Consumer2<AuthProviderForSalesMan, SalesManProvider>(
                builder: (context15, salesManAuthPro, salesManPro, child) {
                  return FutureBuilder(
                    future: Future.wait([
                      salesManPro.salesmanSection(),
                      salesManPro.fetchSMSharedPrefs(),
                    ]),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        final section = snapshot.data![0] as String?;
                        final prefs = snapshot.data![1] as Map<String, dynamic>;
                        final phone = prefs["SM_phoneNumber"];

                        if (phone != null) {
                          return IconButton(
                            onPressed: () async {
                              // Show loader
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (BuildContext context) {
                                  return Center(
                                    child: Image.asset('assets/loading.gif'),
                                  );
                                },
                              );

                              try {
                                await salesManAuthPro.userAuthorizedForSalesMan(
                                    phone, context);
                              } catch (e) {
                                print("Error: $e");
                                if (context.mounted)
                                  Navigator.of(context).pop();
                              }
                            },
                            // onPressed: () {
                            //
                            //   salesManAuthPro.userAuthorizedForSalesMan(phone, context);
                            // },
                            icon: Image.asset(
                              "assets/icons/account-setting.png",
                              color: blue3F9D,
                              scale: 3.5,
                            ),
                          );
                        }
                      }
                      return const SizedBox.shrink();
                    },
                  );
                },
              ),
            ],
          ),
          body: SafeArea(child: _pages[driverProvider.selectedIndex]),
          bottomNavigationBar: SafeArea(
            child:
                Consumer2<ServiceAgreementProviderForSalesMan, DriverProvider>(
                    builder: (context58, serviceProvider, value, child) {
              return Container(
                height: 87,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: black0000.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 10,
                      offset: const Offset(0, 0.75),
                    ),
                  ],
                ),
                child: BottomNavigationBar(
                  currentIndex: value.selectedIndex,
                  onTap: (index) {
                    value.setSelectedIndex(index);
                    switch (index) {
                      case 0:
                        value.fetchDailyClosingStatus();
                        value.getStaffCouponsHome(widget.userId);
                        value.getExcessShortageDataForSalesReport();
                        value.checkTodayClosingData();
                        // value.checkTodayDamageData();
                        value.getDamageDataHome();
                        // value. startNotificationListener();
                        value.fetchDriverStatus(widget.userRouteId);
                        value.setSelectedIndex(index);
                        break;
                      case 1:
                        value.setTabIndex(0);
                        value.getStockTransferPending();
                        value.getDriverPendingCoupons(widget.userId);
                        break;
                      case 2:
                        final mainPro =
                            Provider.of<MainProvider>(context, listen: false);
                        DateTime day = DateTime.now();
                        DateTime firstDate =
                            DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(
                            hours: 23, seconds: 59, minutes: 59));
                        value.selectCategoryAssigned("Pending");
                        value.fetchSharedToDriverPendingBuilding(
                            firstDate, endDate, widget.userRouteNumber, widget.userRegionId);
                        value.clearSharedDataCt();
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
                        value.resetDates();
                        break;
                      default:
                        break;
                    }
                  },
                  backgroundColor: whiteFFFF,
                  selectedLabelStyle: TextStyle(
                      color: whiteFFFF,
                      fontSize: font10,
                      fontWeight: FontWeight.w400),
                  unselectedLabelStyle:
                      TextStyle(color: whiteFFFF, fontSize: font10),
                  unselectedItemColor: black0000,
                  unselectedFontSize: 10,
                  selectedItemColor: black0000,
                  showUnselectedLabels: true,
                  type: BottomNavigationBarType.fixed,
                  items: <BottomNavigationBarItem>[
                    BottomNavigationBarItem(
                      icon: Container(
                        height: 29,
                        width: 29,
                        decoration: BoxDecoration(
                            color: driverProvider.selectedIndex == 0
                                ? blue3F9D
                                : null,
                            borderRadius: BorderRadius.circular(9)),
                        child: Image.asset(
                            color: driverProvider.selectedIndex == 0
                                ? whiteFFFF
                                : black0000,
                            scale: 2.5,
                            'assets/icons/vehicleStatus_icon.png'),
                      ),
                      label: 'Current Status',
                    ),
                    BottomNavigationBarItem(
                      icon: Consumer<DriverProvider>(
                          builder: (context1, value, child) {
                        int totalCount = (value.loadedOnlyList.length +
                            value.unloadedOnlyList.length +
                            (value.loadedAndUnloadedList.length ~/ 2));
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              height: 29,
                              width: 29,
                              decoration: BoxDecoration(
                                color: driverProvider.selectedIndex == 1
                                    ? blue3F9D
                                    : null,
                                borderRadius: BorderRadius.circular(9),
                              ),
                              child: Image.asset(
                                color: driverProvider.selectedIndex == 1
                                    ? whiteFFFF
                                    : black0000,
                                scale: 2.5,
                                'assets/icons/stockTransfer_Icon.png',
                              ),
                            ),
                            if (totalCount > 0)
                              Positioned(
                                right: -5,
                                top: -5,
                                child: CircleAvatar(
                                  radius: 10,
                                  backgroundColor: red3B30,
                                  child: Center(
                                    child: Text_Widget(
                                      text: totalCount.toString(),
                                      fontSize: font10,
                                      fontweight: wt400,
                                      color: whiteFFFF,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      }),
                      label: 'Stock Transfer',
                    ),
                    BottomNavigationBarItem(
                      icon: Container(
                        height: 29,
                        width: 29,
                        decoration: BoxDecoration(
                            color: driverProvider.selectedIndex == 2
                                ? blue3F9D
                                : null,
                            borderRadius: BorderRadius.circular(9)),
                        child: Image.asset(
                            color: driverProvider.selectedIndex == 2
                                ? whiteFFFF
                                : black0000,
                            scale: 4,
                            'assets/icons/salesAssigedNew.png'),
                      ),
                      label: 'Assigned',
                    ),
                    BottomNavigationBarItem(
                      icon: Container(
                        height: 29,
                        width: 29,
                        decoration: BoxDecoration(
                            color: driverProvider.selectedIndex == 3
                                ? blue3F9D
                                : null,
                            borderRadius: BorderRadius.circular(9)),
                        child: Image.asset(
                            color: driverProvider.selectedIndex == 3
                                ? whiteFFFF
                                : black0000,
                            scale: 4,
                            'assets/icons/serviceAgreementNew.png'),
                      ),
                      label: 'Service Agreements',
                    ),
                    BottomNavigationBarItem(
                      icon: Container(
                        height: 29,
                        width: 29,
                        decoration: BoxDecoration(
                            color: driverProvider.selectedIndex == 4
                                ? blue3F9D
                                : null,
                            borderRadius: BorderRadius.circular(9)),
                        child: Image.asset(
                            color: driverProvider.selectedIndex == 4
                                ? whiteFFFF
                                : black0000,
                            scale: 2.2,
                            'assets/icons/inventory_Icon.png'),
                      ),
                      label: 'Transfer Report',
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      );
    });
  }
}

Future<bool> showExitPopup(BuildContext context) async {
  return await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          content: SizedBox(
            height: 95,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Text("Do you want to exit?"),
                const SizedBox(height: 19),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: () async {
                            exit(0);
                          },
                          child: Container(
                            height: 35,
                            alignment: Alignment.center,
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              shadows: const [
                                BoxShadow(
                                  color: Color(0x1C000000),
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                  spreadRadius: 0,
                                )
                              ],
                            ),
                            child: const Text(
                              'Yes',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        )),
                    const SizedBox(width: 15),
                    Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 35,
                          decoration: ShapeDecoration(
                            gradient: LinearGradient(
                              begin: const Alignment(-1.00, -0.00),
                              end: const Alignment(1, 0),
                              colors: [blue51C2, blue5BCC],
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'No',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      });
}
