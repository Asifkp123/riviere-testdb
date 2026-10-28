
///updated
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/Notification/notificationScreen.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/profileScreen.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Provider/StoreOperator_provider.dart';
import '../../Provider/authProviderForStoreOperator.dart';
import '../DashBoard/dashBoardScreen.dart';
import '../Inventory/inventoryStoreOperator.dart';
import '../routeHomeScreen/routeHomeScreen_storeOperator.dart';
import '../stockTransferScreen/stockTranscferWithContinue2_ForStoreOperator.dart';
import '../transferLog/stockTransterScreen.dart';

class NavBar_storeOparator extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String regionId;
  String? regionName;
  NavBar_storeOparator(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone, required this.regionId,this.regionName});

  @override

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [

      routeHomeScreen_storeOperator(
        addedByName: addedByName,
        addedById: addedById,
        addedByPhone: addedByPhone,regionId: regionId,region: regionName,
      ),

      stockTranscferWithContinue2_ForStoreOperator(
        addedByPhone: addedByPhone,
        addedById: addedById,
        addedByName: addedByName,
      ),
      StockTransferScreen_StoreOprator(),
      dashBoardScreen(regionId: regionId,),
      InventoryStoreOperator(),

    ];
    final storePro = Provider.of<StoreOperator_provider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DbProviderForStoreOperator>(
        builder: (context1, value, child) {
      return WillPopScope(
        onWillPop: () async {
          return showExitPopup(context);
        },
        child: Scaffold(
          appBar: AppBar(
            scrolledUnderElevation: 0,
            backgroundColor: Colors.white,
            // toolbarHeight: height,
            elevation: 0,
            titleSpacing: 0,
            leading: InkWell(
              onTap: () {
                if (value.currentStaffDetails == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please wait, loading..."),
                      duration: Duration(seconds: 1),
                    ),
                  );
                  return;
                }
                callNext(
                    ProfileScreenForStoreOperator(
                      userId: addedById,
                      userName: addedByName,
                      userPhone: addedByPhone,
                      userImage: value.currentStaffDetails!.staffImage,
                      userRegion: regionName,
                    ),
                    context);
              },
              child: CircleAvatar(
                radius: 0.5,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.white,
                  backgroundImage: value.currentStaffDetails != null &&
                      value.currentStaffDetails!.staffImage.isNotEmpty
                      ? MemoryImage(base64Decode(value.currentStaffDetails!.staffImage))
                      : const AssetImage('assets/person.png') as ImageProvider,
                ),

              ),
            ),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: value.currentStaffDetails?.staffJobRole ??
                          "Store Operator",
                      fontSize: font14,
                      color: blue3F9D,
                      fontweight: wt600,
                    ),
                    Consumer<AuthProviderForStoreOperator>(
                      builder: (context, authPro, child) {
                        String nameToShow = authPro.operatorFirstName.isNotEmpty
                            ? authPro.operatorFirstName
                            : addedByName;
                        return ConstrainedBox(
                          constraints:
                              BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.32),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text_Widget(
                              text: nameToShow,
                              fontSize: font14,
                              color: grey5454,
                              fontweight: wt600,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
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
              Stack(
                children: [
                  InkWell(
                    onTap: ()  {
                       value.getNotification();
                      callNext(NotificationScreen_StoreOperator(), context);
                      value.markAllNotificationsAsViewed();
                    },
                    child: const Icon(
                      Icons.notifications_outlined,
                      color: blue3F9D,
                      size: 32,
                    ),
                  ),
                  Consumer<DbProviderForStoreOperator>(
                    builder: (context1,value,child) {
                      return Positioned(
                        right: 0,
                        top: 0,
                        child: value.notificationCount >0?CircleAvatar(
                          radius: 7,
                          backgroundColor: red3B30,
                          child: Center(
                            child: Text_Widget(
                              text: value.notificationCount.toString(),
                              fontSize: font10,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ),
                        ):SizedBox(),
                      );
                    }
                  )
                ],
              ),
              // IconButton(
              //     onPressed: () {
              //       Navigator.push(
              //           context,
              //           MaterialPageRoute(
              //             builder: (context) => Information_Screen(),
              //           ));
              //     },
              //     icon: const Icon(
              //       Icons.info_outline,
              //       color: blue3F9D,
              //     ))
              sizedBoxWT8
            ],
          ),
          body: _pages[storePro.selectedIndex],
          bottomNavigationBar: SafeArea(
            child: Container(
              width: width / 1,
              height: 100,
              decoration: BoxDecoration(
                color: blue3F9D,
                boxShadow: [
                  // BoxShadow(
                  //   color: black0000.withOpacity(0.2),
                  //   spreadRadius: 1,
                  //   blurRadius: 10,
                  //   offset: const Offset(0, 0.75),
                  // ),
                ],
              ),
              child: BottomNavigationBar(
                currentIndex: storePro.selectedIndex,
                onTap: (index) {
                  storePro.setSelectedIndex(index);
            
                  final dbProvider = Provider.of<DbProviderForStoreOperator>(
                      context,
                      listen: false);
                  // dbProvider.getPendingData();
            
                  if (index == 3) {
                    dbProvider.fetchDashboardData();
                    dbProvider.fetchCurrentStockStatus();
            
                  }
                },
                backgroundColor: whiteFFFF,
                selectedLabelStyle: TextStyle(color: black0000, fontSize: font10),
                unselectedLabelStyle: TextStyle(color: black0000, fontSize: font10),
                unselectedItemColor: black0000,
                selectedItemColor: black0000,
                showUnselectedLabels: true,
                type: BottomNavigationBarType.fixed,
                items: <BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                    icon: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                          color: storePro.selectedIndex == 0 ? blue3F9D : null,
                          borderRadius: BorderRadius.circular(12)),
                      child: Image.asset(
                        scale: 2,
                        'assets/icons/routeIcon.png',
                        color: storePro.selectedIndex == 0 ? whiteFFFF : black0000,
                      ),
                    ),
                    label: 'Route\n',
                  ),
                  BottomNavigationBarItem(
                    icon: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                          color: storePro.selectedIndex == 1 ? blue3F9D : null,
                          borderRadius: BorderRadius.circular(12)),
                      child: Image.asset(
                        alignment: Alignment.center,
                        scale: 2,
                        'assets/icons/stockTransferSO_Icon.png',
                        color: storePro.selectedIndex == 1 ? whiteFFFF : black0000,
                      ),
                    ),
                    label: '  Stock\nTransfer',
                  ),
                  BottomNavigationBarItem(
                    icon: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                          color: storePro.selectedIndex == 2 ? blue3F9D : null,
                          borderRadius: BorderRadius.circular(12)),
                      child: Image.asset(
                        alignment: Alignment.center,
                        scale: 4.4,
                        'assets/icons/tranferListIcon.png',
                        color: storePro.selectedIndex == 2 ? whiteFFFF : black0000,
                      ),
                    ),
                    label: 'Transfer Log\n',
                  ),
                  BottomNavigationBarItem(
                    icon: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                          color: storePro.selectedIndex == 3 ? blue3F9D : null,
                          borderRadius: BorderRadius.circular(12)),
                      child: Image.asset(
                        alignment: Alignment.center,
                        scale: 4.4,
                        'assets/analyticsImage.png',
                        color: storePro.selectedIndex == 3 ? whiteFFFF : black0000,
                      ),
                    ),
                    label: 'Dashboard',
                  ),
                  BottomNavigationBarItem(
                    icon: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                          color: storePro.selectedIndex == 4 ? blue3F9D : null,
                          borderRadius: BorderRadius.circular(12)),
                      child: Image.asset(
                        alignment: Alignment.center,
                        scale: 4,
                        'assets/icons/inventoryIcon.png',
                        color: storePro.selectedIndex == 4 ? whiteFFFF : black0000,
                      ),
                    ),
                    label: 'Transfer\n  Report',
                  ),
                ],
              ),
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


