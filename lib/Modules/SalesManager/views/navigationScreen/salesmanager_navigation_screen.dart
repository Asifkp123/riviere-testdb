import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/routes_home_screen.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/HomeScreen/SalesmanHomeScreen_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/home_screen.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/menuScreen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/salesExecutive_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:universal_html/js.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../Driver/views/homeScreen.dart/homeScreen.dart';
import '../../../Driver/views/navBarScreen_Driver/profileScreenForDriver.dart';
import '../../Widgets/notificationSalesManager.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../controllers/authProviderForSalesManager.dart';
import '../../profileScreenForSalesManager.dart';

class SalesManagerNavBarScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String salesmanRegion;
  String sMRegionId;

  SalesManagerNavBarScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.salesmanRegion,required this.sMRegionId});
  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      SalesManagerHomeScreen(addedById: addedById,addedByName: addedByName,addedByPhone: addedByPhone,addedRegion:salesmanRegion, regionId: sMRegionId,),
      RoutesHomeScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedRegion:salesmanRegion,addedRegionId: sMRegionId,),
      SalesManagerSalesExecutiveScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:salesmanRegion),
      SalesmanHomeScreen_SalesManager(addedById:addedById, addedByName: addedByName, addedByPhone: addedByPhone,addedRegion:salesmanRegion),
      MenuScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:salesmanRegion,),
    ];
    return Consumer<SalesManagerMainProvider>(
      builder: (context2,sale,child) {
        return Consumer<SalesManagerHomeScreenProvider>(
            builder: (context1, value1, child) {
          return WillPopScope(
          onWillPop: () async {
            return showExitPopup(context);
          },
            child: Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
                scrolledUnderElevation: 0,
                backgroundColor: whiteFFFF,
                title:  Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        callNext(ProfileScreenForSalesManager(userId: addedById,userName: addedByName,userPhone: addedByPhone, userRegion: salesmanRegion,), context);
                      },
                      child: CircleAvatar(
                        radius: 15,
                        backgroundImage: AssetImage('assets/person.png'),
                      ),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: context.width * 0.45),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Consumer<AuthProviderForSalesManager>(
                              builder: (context, authPro, child) {
                                String nameToShow = authPro.salesManagerFirstName.isNotEmpty
                                    ? authPro.salesManagerFirstName
                                    : addedByName;
                                return Text_Widget(
                                  text: nameToShow,
                                  fontSize: 14,
                                  fontweight: FontWeight.w600,
                                  color: blue3F9D,
                                );
                              },
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            Text_Widget(
                                text: "Sales Manager",
                                fontSize: 14,
                                fontweight: FontWeight.w600,
                                color: grey5454),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 18),
                    child: Consumer<SalesManagerMainProvider>(
                        builder: (context4,value4,child) {
                          return Stack(
                            children: [
                              InkWell(
                                onTap: () async{
                                  await  value4.fetchNotificationsForSalesManager();
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => NotificationScreen_SalesManager(),
                                      ));
                                },
                                child: const Icon(
                                  Icons.notifications_outlined,
                                  size: 32,
                                  color: blue3F9D,
                                ),
                              ),
                              Consumer<SalesManagerMainProvider>(
                                  builder: (context1,value,child) {
                                    return Positioned(
                                      right: 0,
                                      top: 0,
                                      child: CircleAvatar(
                                        radius: 7,
                                        backgroundColor: red3B30,
                                        child: Center(
                                          child: Text_Widget(
                                            text: value.salesNotifications.length.toString(),
                                            fontSize: font10,
                                            fontweight: wt400,
                                            color: whiteFFFF,
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                              )
                            ],
                          );
                        }
                    ),
                  ),
                ],
              ),
              body: pages[value1.selectedIndexSalesManager],
              bottomNavigationBar: SafeArea(
                child: Container(
                  height: 91,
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
                  child: BottomNavigationBar(
                    currentIndex: value1.selectedIndexSalesManager,
                    onTap: (index) {
                      DateTime day = DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                      switch (index) {
                        case 0:
                          SalesManagerHomeScreenProvider smHomePro=Provider.of<SalesManagerHomeScreenProvider>(context,listen: false);
                          smHomePro.updateSelectedDate(day);
                          smHomePro.fetchTodayDeliveriesCount(sMRegionId, firstDate, endDate);
                          break;
                        case 1:
                          sale.getSalesManagerRoutes(sMRegionId);
                          break;
                        case 2:
                          if (!sale.isLoading) {
                            sale.getActiveAndVacationCount(salesmanRegion, "Sales Executive");
                          }
                          // sale.getAllStaffActive(salesmanRegion, "Sales Executive");
                          // sale.getAllStaffVacation(salesmanRegion, "Sales Executive");
                
                          break;
                        case 3:
                
                          if (!sale.isLoading) {
                            sale.getActiveAndVacationCount(salesmanRegion, "Salesman");
                          }
                          // sale.getAllStaffActive(salesmanRegion, "Salesman");
                          // sale.getAllStaffVacation(salesmanRegion, "Salesman");
                
                
                          break;
                        case 4:
                          break;
                      }
                
                      value1.onItemTapped(index);
                    },
                
                    backgroundColor: whiteFFFF,
                    selectedLabelStyle: TextStyle(color: whiteFFFF, fontSize: font10),
                    unselectedLabelStyle: TextStyle(color: whiteFFFF, fontSize: font10),
                    unselectedItemColor: black0000,
                    selectedItemColor: blue3F9D,
                    showUnselectedLabels: true,
                    type: BottomNavigationBarType.fixed,
                    items: <BottomNavigationBarItem>[
                      BottomNavigationBarItem(
                        icon: Container(
                          height: 29,
                          width: 29,
                          decoration:
                              BoxDecoration(borderRadius: BorderRadius.circular(9)),
                          child: value1.selectedIndexSalesManager == 0
                              ? Image.asset(
                                  scale: 4.5,
                                  'assets/icons/SalesManagerHomeIcon.png',
                                  //color: _selectedIndex == 0 ? null : grey5454,
                                )
                              : Image.asset(
                                  scale: 4.5,
                                  'assets/icons/SalesManagerHomeIcon2.png',
                                  //color: _selectedIndex == 0 ? blue3F9D : grey5454,
                                ),
                        ),
                        label: 'Home\n',
                      ),
                      BottomNavigationBarItem(
                        icon: Container(
                          height: 29,
                          width: 29,
                          decoration:
                              BoxDecoration(borderRadius: BorderRadius.circular(9)),
                          child: value1.selectedIndexSalesManager == 1
                              ? Image.asset(
                                  scale: 2.5,
                                  'assets/route-03.png',
                                  color: blue3F9D,
                                )
                              : Image.asset(
                                  scale: 2.5,
                                  'assets/icons/routeIcon.png',
                                  color: grey5454,
                                ),
                        ),
                        label: 'Routes\n',
                      ),
                      BottomNavigationBarItem(
                        icon: Container(
                          height: 29,
                          width: 29,
                          decoration:
                              BoxDecoration(borderRadius: BorderRadius.circular(9)),
                          child: value1.selectedIndexSalesManager == 2
                              ? Image.asset(
                                  scale: 2.5,
                                  'assets/manager.png',
                                  color: blue3F9D,
                                )
                              : Image.asset(
                                  scale: 2.6,
                                  'assets/manager (1).png',
                                  color: grey5454,
                                ),
                        ),
                        label: '   Sales\nExecutive',
                      ),
                      BottomNavigationBarItem(
                        icon: Container(
                          height: 29,
                          width: 29,
                          decoration:
                              BoxDecoration(borderRadius: BorderRadius.circular(9)),
                          child: value1.selectedIndexSalesManager == 3
                              ? Image.asset(
                                  'assets/user (1).png',
                                  color: blue3F9D,
                                  scale: 2.5,
                                )
                              : Image.asset(
                                  'assets/user.png',
                                  color: grey5454,
                                  scale: 2.5,
                                ),
                        ),
                        label: 'Salesmen\n',
                      ),
                      BottomNavigationBarItem(
                        icon: Container(
                          height: 29,
                          width: 29,
                          decoration:
                              BoxDecoration(borderRadius: BorderRadius.circular(9)),
                          child: value1.selectedIndexSalesManager == 4
                              ? Image.asset(
                                  scale: 2.5,
                                  'assets/squareMenuIcon2.png',
                                  color: blue3F9D
                                  // color: _selectedIndex == 4 ? blue8ED0 : null,
                                  )
                              : Image.asset(
                                  scale: 2.5,
                                  'assets/icons/squareMenuIcon.png',
                                  color: grey5454
                                  // color: _selectedIndex == 4 ? blue8ED0 : null,
                                  ),
                        ),
                        label: 'Menu\n',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        });
      }
    );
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
