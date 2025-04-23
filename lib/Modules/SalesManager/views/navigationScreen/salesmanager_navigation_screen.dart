import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/HomeScreen/SalesmanHomeScreen_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/home_screen.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/menuScreen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/salesExecutive_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../Routes/homeScreen/routes_home_Screen.dart';

class SalesManagerNavBarScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String salesmanRegion;

  SalesManagerNavBarScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.salesmanRegion});


  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      SalesManagerHomeScreen(addedById: addedById,addedByName: addedByName,addedByPhone: addedByPhone,addedRegion:salesmanRegion),
      RoutesHomeScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedRegion:salesmanRegion),
      SalesManagerSalesExecutiveScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:salesmanRegion),
      SalesmanHomeScreen_SalesManager(addedById:addedById, addedByName: addedByName, addedByPhone: addedByPhone,addedRegion:salesmanRegion),
      MenuScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:salesmanRegion),
    ];
    return Consumer<SalesManagerMainProvider>(
      builder: (context2,sale,child) {
        return Consumer<SalesManagerHomeScreenProvider>(
            builder: (context1, value1, child) {
          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              scrolledUnderElevation: 0,
              backgroundColor: whiteFFFF,
              title: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 15,
                    backgroundImage: AssetImage('assets/person.png'),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text_Widget(
                        text: "Muhammed Naushad",
                        fontSize: 14,
                        fontweight: FontWeight.w600,
                        color: blue3F9D,
                      ),
                      Row(
                        children: [
                          const Text_Widget(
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
                Image.asset(
                  "assets/rivier_new.png",
                  scale: 9,
                ),
                sizedBoxWT15,
              ],
            ),
            body: pages[value1.selectedIndexSalesManager],
            bottomNavigationBar: Container(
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
                  if (index == 0) {
                    DateTime day = DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                    // value1.fetchTodayDeliveriesCount("1743744545116000",firstDate,endDate);
                    value1.fetchTodayDeliveriesCount("R1739871714485000",firstDate,endDate);
                    sale.fetchEnquiries(salesmanRegion);
                    sale.fetchFOCData(salesmanRegion);

                  } else if (index == 1) {
                   //
                  } else if (index == 2) {
                    sale.getAllStaffActive(salesmanRegion, "Sales Executive");
                  } else if (index == 3) {
                     sale.getActiveAndVacationCount();
                    sale.getAllStaffActive(salesmanRegion,"Salesman");
                  } else if (index == 4) {
                    //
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
                    label: 'Routs\n',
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
          );
        });
      }
    );
  }
}
