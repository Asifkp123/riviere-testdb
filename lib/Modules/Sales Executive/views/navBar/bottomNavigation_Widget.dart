import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/authProviderForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/profileScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reports_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/stockTransfer_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../Salesman/views/serviceAgreementScreen/serviceAgreementScreen.dart';
import '../../../Salesman/views/serviceRequestScreen/serviceRequestListScreen.dart';
import '../../../Salesman/models/ticketPendingModel.dart';
import '../../controller/salesExecutiveHomeScreenProvider.dart';
import '../../customers_Screen.dart';
import '../homeScreen/home_Screen.dart';
import '../homeScreen/view/TaskScreenForSe/taskScreenForSe.dart';
import '../notifications/notification_main_screen.dart';
import '../vehicleStatusScreen/vehicleStatus_Screen.dart';

class BottomNavigation extends StatefulWidget {
  final String userId, userName, userPhone, region, regionId;
  const BottomNavigation({
    super.key,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
  });

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final salesManPro = Provider.of<SalesManProvider>(context, listen: false);
      final serviceReqPro =
          Provider.of<Servicerequestcontrollers>(context, listen: false);
      salesManPro.fetchAssignedPendingTasks(
        widget.regionId,
        '',
        'SE',
        widget.userId,
        status: "Pending",
      );
      serviceReqPro.fetchPendingServiceRequests(
        '',
        widget.regionId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    String userId = widget.userId;
    String userName = widget.userName;
    String userPhone = widget.userPhone;
    String region = widget.region;
    String regionId = widget.regionId;
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isWeb = width > 600;
    final mainProvider = Provider.of<MainProvider>(context);
    SalesExecutiveHomeScreenProvider salesExHomePro =
        Provider.of<SalesExecutiveHomeScreenProvider>(context);
    final List<Widget> pages = [
      HomeScreenForSalesExecutive(
        userId: userId,
        userName: userName,
        userPhone: userPhone,
        region: region,
        regionId: regionId,
        taskId: '',
      ),
      ReportScreen(
        userId: userId,
        fromWhere: 'SALES_EXECUTIVE',
        regionId: regionId,
      ),
      ServiceAgreementScreenForExecutive(
        userId: userId,
        userName: userName,
        userPhone: userPhone,
        route: '',
      ),
      CustomersScreen(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          region: region,
          regionId: regionId),
      StockTransferScreen(
          addedByName: userName,
          addedById: userId,
          addedByPhone: userPhone,
          region: region,
          regionId: regionId),
      VehicleStatusScreen(userId: userId, region: region, regionId: regionId),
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
          appBar: PreferredSize(
            preferredSize: mainProvider.selectedIndex == 0 ||
                    mainProvider.selectedIndex == 3
                ? const Size.fromHeight(96)
                : const Size.fromHeight(50),
            child: Column(
              children: [
                AppBar(
                  scrolledUnderElevation: 0,
                  backgroundColor: whiteFFFF,
                  toolbarHeight: 50,
                  elevation: 0,
                  leading: InkWell(
                    onTap: () {
                      callNext(
                          ProfileScreenForSalesExecutive(
                            userId: userId,
                            userPhone: userPhone,
                            userName: userName,
                          ),
                          context);
                    },
                    child: const CircleAvatar(
                      radius: 0.1,
                      backgroundColor: whiteFFFF,
                      child: CircleAvatar(
                        radius: 15,
                        backgroundColor: whiteFFFF,
                        backgroundImage: AssetImage('assets/person.png'),
                      ),
                    ),
                  ),
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Consumer<AuthProviderForSE>(
                        builder: (context, authPro, child) {
                          String nameToShow = authPro.seFirstName.isNotEmpty
                              ? authPro.seFirstName
                              : userName;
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
                        text: userPhone,
                        fontSize: font14,
                        color: grey5454,
                        fontweight: wt600,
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
                            /// old
                            // SalesManProvider salesmanPro= Provider.of<SalesManProvider>(context,listen: false);
                            // salesmanPro.fetchAssignedPendingTickets(widget.regionId,widget.route);
                            // provider.fetchPendingServiceRequests(widget.route);
                            // provider.fetchReturnProductTask(widget.regionId,widget.route);
                            // callNext(Servicerequestlistscreen(
                            //   addedById: widget.userId,
                            //   addedbyName: widget.userName,
                            //   addedbyPhone: widget.userPhone,
                            //   addedRoute: widget.route,
                            // ), context);
                            /// yasar commented
                            // sePro.fetchAssignedPendingTicketsForSe(regionId,userId);
                            // callNext(TaskScreenForSe(), context);

                            SalesExecutiveProvider saleExPro =
                                Provider.of<SalesExecutiveProvider>(context,
                                    listen: false);
                            DriverProvider driver = Provider.of<DriverProvider>(
                                context,
                                listen: false);
                            await saleExPro.fetchDeliveriesCount(
                                regionId, 'PENDING');
                            salesmanPro.fetchAssignedPendingTasks(
                                regionId, '', 'SE', userId);
                            salesmanPro
                                .fetchAssignedShiftedLocationTasks(userId);
                            driver.fetchBottleProductIds();
                            serviceReqPro.setCategory('Pending');
                            serviceReqPro.fetchPendingServiceRequests(
                              '',
                              regionId,
                            );

                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => PendingTaskScreenForSalesMan(
                                  addedById: userId,
                                  addedbyName: userName,
                                  addedbyPhone: userPhone,
                                  addedRoute: '',
                                  region: region,
                                  regionId: regionId,
                                  taskId: '',
                                  fromWhere: 'SE',
                                  routeId: '',
                                ),
                              ),
                            );
                            if (mounted) {
                              salesmanPro.fetchAssignedPendingTasks(
                                  regionId, '', 'SE', userId);
                              serviceReqPro.fetchPendingServiceRequests(
                                '',
                                regionId,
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
                                  blue3F9D,
                            ),
                          ),
                        );
                      },
                    ),
                    StreamBuilder<int>(
                        stream: provider
                            .getUnreadNotificationsCountForSalesExecutive(
                                regionId, provider.homeSelectedRoute, userId),
                        initialData: 0,
                        builder: (context47, snapshot) {
                          int notViewedCount = snapshot.data ?? 0;
                          return IconButton(
                            onPressed: () {
                              callNext(
                                  NotificationforSalesExecutive(
                                    regionId: regionId,
                                    route: provider.homeSelectedRoute,
                                    userId: userId,
                                    forSalesman: false,
                                  ),
                                  context);
                            },
                            icon: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                const Icon(
                                  Icons.notifications_outlined,
                                  color:
                                      blue3F9D, // Replace with your blue color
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
                                      child: Center(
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
                        }),
                    IconButton(
                      onPressed: () {
                        callNext(Information_Screen(), context);
                      },
                      icon: const Icon(
                        Icons.info_outline,
                        color: blue3F9D,
                        size: 24,
                      ),
                    ),
                  ],
                ),
                mainProvider.selectedIndex == 0 ||
                        mainProvider.selectedIndex == 3
                    ? Container(
                        height: 45,
                        width: MediaQuery.of(context).size.width,
                        color: Colors.white,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child:
                              Consumer2<MainProvider, SalesExecutiveProvider>(
                                  builder: (context56, mainPro, value, child) {
                            return value.newRoutesListForSE.isNotEmpty
                                ? ListView.builder(
                                    padding: EdgeInsets.zero,
                                    itemCount: value.newRoutesListForSE.length,
                                    shrinkWrap: true,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder:
                                        (BuildContext context12, int index) {
                                      bool isSelected =
                                          value.selectedHomeRouteIndex == index;
                                      return GestureDetector(
                                        onTap: () {
                                          value.selectRouteHome(index);
                                          if (mainProvider.selectedIndex == 0) {
                                            provider.datePickerController.text =
                                                DateFormat('dd-MM-yyyy')
                                                    .format(DateTime.now());
                                            mainPro.updateTabHome('Enquiries');
                                            DateTime day = DateTime.now();
                                            DateTime firstDate = DateTime(
                                                day.year, day.month, day.day);
                                            DateTime endDate = firstDate.add(
                                                const Duration(
                                                    hours: 23,
                                                    seconds: 59,
                                                    minutes: 59));
                                            value.fetchEnquiries(
                                                userId,
                                                "SAVED",
                                                regionId,
                                                value.newRoutesListForSE[index],
                                                firstDate,
                                                endDate);
                                          } else {
                                            value.clearCustomerSearch();
                                            mainPro.updateCustomersScreenTab(
                                                'My Referrals');
                                            DateTime day = DateTime.now();
                                            DateTime firstDate = DateTime(
                                                day.year, day.month, day.day);
                                            DateTime endDate = firstDate.add(
                                                const Duration(
                                                    hours: 23,
                                                    seconds: 59,
                                                    minutes: 59));
                                            value.clearCalenderVariables();
                                            value.fetchCustomers(
                                                firstDate,
                                                endDate,
                                                "Referral",
                                                userId,
                                                value.newRoutesListForSE[index],
                                                regionId);
                                          }
                                        },
                                        child: Container(
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 6),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15, vertical: 5),
                                          decoration: BoxDecoration(
                                            boxShadow: const [
                                              BoxShadow(
                                                offset: Offset(0, 0),
                                                color: grey0D0D,
                                                blurRadius: 1,
                                                spreadRadius: 1,
                                              ),
                                            ],
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            color: isSelected
                                                ? blue8ED0
                                                : Colors
                                                    .white, // Change color based on selection
                                          ),
                                          child: Center(
                                            child: Text(
                                              value.newRoutesListForSE[index],
                                              style: TextStyle(
                                                  color: isSelected
                                                      ? whiteFFFF
                                                      : black0000,
                                                  fontSize: 14),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                : const SizedBox.shrink();
                          }),
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
          ),
          body: Consumer<MainProvider>(
            builder: (context, mainProvider, child) {
              return mainProvider.isLoading
                  ? Container(
                      color: whiteF7F7,
                      child: Center(
                          child: Image.asset(
                        'assets/loading.gif',
                        scale: 10,
                      )))
                  : pages[mainProvider.selectedIndex];
            },
          ),
          bottomNavigationBar: SafeArea(
            child: Container(
              width: 410,
              height: 80,
              decoration: BoxDecoration(
                color: blue3F9D,
                boxShadow: [
                  BoxShadow(
                    color: black0000.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: Offset(0, 0.75),
                  ),
                ],
              ),
              child: Consumer4<
                      MainProvider,
                      SalesExecutiveProvider,
                      SalesExecutiveHomeScreenProvider,
                      ServiceAgreementProviderForSalesMan>(
                  builder: (context12, mainPro, saleExPro, saleExHomePro,
                      serviceProvider, child) {
                return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: 450,
                      child: BottomNavigationBar(
                        currentIndex: mainPro.selectedIndex,
                        onTap: (index) => runOnce(() {
                          mainPro.onItemTapped(index);
                          switch (index) {
                            case 0:
                              mainPro.updateTabHome('Enquiries');
                              saleExPro.clearCalenderController();
                              // saleExPro.fetchNotificationForSalesExecutive(
                              //     regionId, saleExPro.homeSelectedRoute);
                              provider.datePickerController.text =
                                  DateFormat('dd-MM-yyyy')
                                      .format(DateTime.now());
                              DateTime day = DateTime.now();
                              DateTime firstDate =
                                  DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(
                                  hours: 23, seconds: 59, minutes: 59));
                              saleExPro.fetchEnquiries(
                                  userId,
                                  "SAVED",
                                  regionId,
                                  saleExPro.newRoutesListForSE[
                                      saleExPro.selectedHomeRouteIndex],
                                  firstDate,
                                  endDate);

                              break;
                            case 1:
                              saleExHomePro.fetchCreditAmount('', '');
                              saleExHomePro.fetchTotalPaidCreditAmount('', '');
                              saleExHomePro.notifyDateCt();
                              saleExHomePro
                                  .toggleDashBoardContainerVisibility(false);
                              mainPro.updateString("Dashboard");
                              DateTime day = DateTime.now();
                              DateTime firstDate =
                                  DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(
                                  hours: 23, seconds: 59, minutes: 59));
                              saleExPro.checkAccountStatus(
                                  userId, firstDate, endDate);
                              saleExPro.fetchDailyClosingStatus(
                                regionID: regionId,
                                id: userId,
                                startOfDay: firstDate,
                                endOfDay: endDate,
                              );
                              salesExHomePro.datePickerDashBoardController
                                  .text = DateFormat('dd-MM-yyyy').format(day);
                              saleExPro.fetchSalesReportForSalesExecutive(
                                  userId, firstDate, endDate);
                              saleExPro.getExcessShortageDataForSalesReport();
                              break;
                            case 2:
                              DateTime day = DateTime.now();
                              DateTime firstDate =
                                  DateTime(day.year, day.month, day.day);
                              DateTime endDate = DateTime(day.year, day.month,
                                  day.day, 23, 59, 59, 999);
                              serviceProvider.fetchServiceAgreementsForSalesMan(
                                  userId, "NEW", firstDate, endDate);
                              serviceProvider.updateSelectDateExtra(day);
                              break;
                            case 3:
                              saleExPro.clearCustomerSearch();
                              saleExPro.selectRouteHome(0);
                              mainPro.currentCustomersScreenTabItem =
                                  'Customers';
                              saleExPro.searchAllCustomersList.clear();
                            // saleExPro.fetchCustomers("Referral",userId,saleExPro.selectedRoute);
                            case 4:
                              mainPro.updateStockTransferTab('Pending');
                              saleExPro.checkTodayClosingData();
                              saleExPro.checkTodayDamageData();
                              saleExPro.fetchStockTransfer();
                              saleExPro.getExecutivePendingCoupons(userId);
                              break;
                            case 5:
                              saleExPro.getDamageExe();
                              saleExPro.getExcessShortageDataForSalesReport();
                              DateTime day = DateTime.now();
                              DateTime firstDate =
                                  DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(
                                  hours: 23, seconds: 59, minutes: 59));
                              saleExPro.fetchDailyClosingStatus(
                                regionID: regionId,
                                id: userId,
                                startOfDay: firstDate,
                                endOfDay: endDate,
                              );
                              saleExPro.fetchVehicleStatus(userId);
                              saleExPro.getStaffCoupons(userId);
                              saleExPro.fetchUnderExecutives();
                              saleExPro.checkTodayDamageData();
                              break;
                            default:
                              break;
                          }
                        }),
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
                                  color: mainPro.selectedIndex == 0
                                      ? blue8ED0
                                      : null,
                                  borderRadius: BorderRadius.circular(9)),
                              child: Image.asset(
                                  scale: 2.5, 'assets/icons/home.png'),
                            ),
                            label: 'Home',
                          ),
                          BottomNavigationBarItem(
                            icon: Container(
                              height: 29,
                              width: 29,
                              decoration: BoxDecoration(
                                  color: mainPro.selectedIndex == 1
                                      ? blue8ED0
                                      : null,
                                  borderRadius: BorderRadius.circular(9)),
                              child: Image.asset(
                                  scale: 2.5,
                                  'assets/icons/salesReport_Icon.png'),
                            ),
                            label: 'Sales Report',
                          ),
                          BottomNavigationBarItem(
                            icon: Container(
                              height: 29,
                              width: 29,
                              decoration: BoxDecoration(
                                  color: mainPro.selectedIndex == 2
                                      ? blue8ED0
                                      : null,
                                  borderRadius: BorderRadius.circular(9)),
                              child: Image.asset(
                                  scale: 4.5,
                                  'assets/icons/serviceAgreementNew.png'),
                            ),
                            label: 'Service Agreement',
                          ),
                          BottomNavigationBarItem(
                            icon: Container(
                              height: 29,
                              width: 29,
                              decoration: BoxDecoration(
                                  color: mainPro.selectedIndex == 3
                                      ? blue8ED0
                                      : null,
                                  borderRadius: BorderRadius.circular(9)),
                              child: Image.asset(
                                  scale: 2.5,
                                  'assets/icons/customers_Icon.png'),
                            ),
                            label: 'Customers',
                          ),
                          BottomNavigationBarItem(
                            icon: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  height: 29,
                                  width: 29,
                                  decoration: BoxDecoration(
                                    color: mainPro.selectedIndex == 4
                                        ? blue8ED0
                                        : null,
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  child: Image.asset(
                                    'assets/icons/stockTransfer_Icon.png',
                                    scale: 2.5,
                                  ),
                                ),
                                if (provider.stockTransferList.length > 0)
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
                                      child: Center(
                                        child: Text(
                                          provider.stockTransferList.length
                                              .toString(),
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
                            label: 'Stock Transfer',
                          ),
                          BottomNavigationBarItem(
                            icon: Container(
                              height: 29,
                              width: 29,
                              decoration: BoxDecoration(
                                  color: mainPro.selectedIndex == 5
                                      ? blue8ED0
                                      : null,
                                  borderRadius: BorderRadius.circular(9)),
                              child: Image.asset(
                                  scale: 2.5,
                                  'assets/icons/vehicleStatus_icon.png'),
                            ),
                            label: 'Current Status',
                          ),
                        ],
                      ),
                    ));
              }),
            ),
          ),
        ),
      );
    });
  }
}
