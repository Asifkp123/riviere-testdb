import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/homeScreen.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/profileScreenForDriver.dart' show ProfileScreenForDriver;
import 'package:riviere/Modules/Salesman/controllers/authProviderForSalesMan.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/DriverAppbar_WidgetNew.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../Salesman/views/customerScreen/customersScreen.dart';
import '../../../Salesman/views/serviceAgreementScreen/serviceAgreementScreen.dart';
import '../inventory/inventoryScreen_ForDriver.dart';
import '../salesmanAssigned/views/salesmanAssigned_Home/salesmanAssigned_Homescreen.dart';
import '../stockTransferScreen/StockTransferScreen_ForDriver.dart';

class NavBarScreen_Driver extends StatelessWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userRouteId;
  NavBarScreen_Driver({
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
  Widget build(BuildContext context) {
    print("userid $userId $userDesignation");

    final List<Widget> _pages = [
      HomeScreen_Driver(
        userName: userName,
        userId: userId,
        userPhone: userPhone, userRoute: userRouteNumber, userRegionId: userRegionId, userRegion: userRegion, userDesignation: userDesignation, userRouteId: userRouteId,
      ),
      stockTransferScreenForDriver(
        addedByPhone: userPhone,
        addedById: userId,
        addedByName: userName,
        userRoute: userRouteNumber, userRegionId: userRegionId, userRegion: userRegion, userRouteId: userRouteId,
      ),
      SalesmanAssignedHomeScreen(
        userId: userId,
        userPhone: userPhone,
        userName: userName, userRouteNumber: userRouteNumber, userRegionId: userRegionId,
      ),
      ServiceAgreementScreenForSalesManDriver(
        userName: userName,route:userRouteNumber,userPhone: userPhone,userId: userId,),
      InventoryReport_driver(staffId: userId,routeId: userRouteId,),
    ];
    final driverProvider = Provider.of<DriverProvider>(context, listen: false);
    final salesManPro = Provider.of<SalesManProvider>(context, listen: false);
    return Consumer<DriverProvider>(builder: (context1, value, child) {
      return WillPopScope(
          onWillPop: () async {
            final smData = await salesManPro.fetchSMSharedPrefs();
            print("C : ${smData['SM_userId']}");
            if(smData['SM_userId']!=null){
              // salesManPro.switchToSalesman();
              print("entered to :");
              return false;
            }else{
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
                    userId: userId,
                    userName: userName,
                    userPhone: userPhone,
                  ),
                  context,
                );
              },
              child: Transform.scale(
                scale: 0.6,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.white,
                  // child: ClipOval(
                  //   child: value.currentStaffDetails != null &&
                  //       value.currentStaffDetails!.staffImage.isNotEmpty
                  //       ? Image.network(
                  //     value.currentStaffDetails!.staffImage,
                  //     fit: BoxFit.cover,
                  //     width: double.infinity,
                  //     height: double.infinity,
                  //     loadingBuilder: (context, child, loadingProgress) {
                  //       if (loadingProgress == null) {
                  //         return child;
                  //       } else {
                  //         return const Center(
                  //           child: SizedBox(
                  //             width: 16,
                  //             height: 16,
                  //             child: CircularProgressIndicator(
                  //               strokeWidth: 2,
                  //               color: Colors.grey,
                  //             ),
                  //           ),
                  //         );
                  //       }
                  //     },
                  //     errorBuilder: (context, error, stackTrace) {
                  //       return Image.asset('assets/person.png', fit: BoxFit.cover);
                  //     },
                  //   )
                  //       : Image.asset('assets/person.png', fit: BoxFit.cover),
                  // ),
                  child: CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.white,
                    child: ClipOval(
                      child: value.currentStaffDetails != null &&
                          value.currentStaffDetails!.staffImage.isNotEmpty
                          ? Image.memory(
                        base64Decode(value.currentStaffDetails!.staffImage),
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset('assets/person.png', fit: BoxFit.cover);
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
                      Text_Widget(
                        text: userName ,
                        fontSize: font14,
                        color: blue3F9D,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: driverProvider.currentStaffDetails!.staffRoute.first,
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
              // Stack(
              //   children: [
              //     Container(
              //       margin: const EdgeInsets.symmetric(horizontal: 10),
              //       height: height,
              //       width: width / 4.8,
              //       child: Icon(
              //         Icons.notifications_none,
              //         color: blue3F9D,
              //         size: 28,
              //       ),
              //     ),
              //     Positioned(
              //       left: 50,
              //       top: 18,
              //       child: CircleAvatar(
              //         radius: 8,
              //         backgroundColor: red3B30,
              //         child: Text_Widget(
              //           text: "3",
              //           fontSize: font12,
              //           fontweight: wt400,
              //           color: whiteFFFF,
              //         ),
              //       ),
              //     )
              //   ],
              // )
              //
              InkWell(
                onTap: (){
                  callNext(CustomersScreen(
                      regionId: userRegionId,
                      region: userRegion,
                      userName: userName,
                      route:userRouteNumber,
                      userId: userId,
                      userPhone: userPhone,
                      fromWhere:'DRIVER'
                  ), context);
                },
                child: Icon(Icons.people,
                  size: 30,
                  color: blue3F9D,),
              ),
              sizedBoxWT10,
              Consumer<DriverProvider>(
                  builder: (context4,value4,child) {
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
                  }
              ),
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
                          await salesManAuthPro.userAuthorizedForSalesMan(phone, context);

                        } catch (e) {
                          print("Error: $e");
                          if (context.mounted) Navigator.of(context).pop();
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
            child: Consumer2<ServiceAgreementProviderForSalesMan,DriverProvider>(
              builder: (context58,serviceProvider,value,child) {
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
                    // onTap: driverProvider.setSelectedIndex,
                    // onTap: (index){
                    //   value.fetchDailyClosingStatus();
                    //   value.fetchDriverStatus(userRouteId);
                    //   value.setSelectedIndex(index);
                    //   switch(index){
                    //     case 1:
                    //       value.setTabIndex(0);
                    //       value.getStockTransferPending();
                    //       break;
                    //     case 2:
                    //       DateTime day = DateTime.now();
                    //       DateTime firstDate = DateTime(day.year, day.month, day.day);
                    //       DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    //       value.fetchSharedToDriverPendingBuilding(firstDate,endDate,userRouteNumber,userRegionId);
                    //       value.clearSharedDataCt();
                    //
                    //       break;
                    //     case 3:
                    //       DateTime day = DateTime.now();
                    //       DateTime firstDate = DateTime(day.year, day.month, day.day);
                    //       DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                    //       serviceProvider.fetchServiceAgreementsForSalesMan(userId,"NEW",firstDate,endDate);
                    //       serviceProvider.updateSelectDateExtra(day);
                    //       break;
                    //     case 4:
                    //     value. resetDates();
                    //       break;
                    //     default:
                    //       break;
                    //   }
                    // },
                    onTap: (index) {
                      value.setSelectedIndex(index);
                      switch (index) {
                        case 0:
                          value.fetchDailyClosingStatus();
                          value.getExcessShortageDataForSalesReport();
                          value.checkTodayClosingData();
                          // value.checkTodayDamageData();
                          value.getDamageDataHome();
                          // value. startNotificationListener();
                          value.fetchDriverStatus(userRouteId);
                          value.setSelectedIndex(index);
                          break;
                        case 1:
                          value.setTabIndex(0);
                          value.getStockTransferPending();
                          break;
                        case 2:
                          print("dfkdnvidnvindiv");
                          final mainPro = Provider.of<MainProvider>(context, listen: false);
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                          value.selectCategoryAssigned("Pending");
                          value.fetchSharedToDriverPendingBuilding(firstDate, endDate, userRouteNumber, userRegionId);
                          value.clearSharedDataCt();
                          break;
                        case 3:
                          DateTime day = DateTime.now();
                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                          DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                          serviceProvider.fetchServiceAgreementsForSalesMan(userId, "EXTRA", firstDate, endDate);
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
                    unselectedLabelStyle: TextStyle(color: whiteFFFF, fontSize: font10),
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
                              color:
                                  driverProvider.selectedIndex == 0 ? blue3F9D : null,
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
                        icon: Consumer<DriverProvider>(builder: (context1, value, child) {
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
                                  color: driverProvider.selectedIndex == 1 ? blue3F9D : null,
                                  borderRadius: BorderRadius.circular(9),
                                ),
                                child: Image.asset(
                                  color: driverProvider.selectedIndex == 1 ? whiteFFFF : black0000,
                                  scale: 2.5,
                                  'assets/icons/stockTransfer_Icon.png',
                                ),
                              ),
                              if (value.loadingList.isNotEmpty)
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
                              color:
                                  driverProvider.selectedIndex == 2 ? blue3F9D : null,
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
                              color:
                                  driverProvider.selectedIndex == 3 ? blue3F9D : null,
                              borderRadius: BorderRadius.circular(9)),
                          child: Image.asset(
                              color: driverProvider.selectedIndex == 3
                                  ? whiteFFFF
                                  : black0000,
                              scale:4,
                              'assets/icons/serviceAgreementNew.png'),
                        ),
                        label: 'Service Agreements',
                      ),
                      BottomNavigationBarItem(
                        icon: Container(
                          height: 29,
                          width: 29,
                          decoration: BoxDecoration(
                              color:
                                  driverProvider.selectedIndex == 4 ? blue3F9D : null,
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
              }
            ),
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