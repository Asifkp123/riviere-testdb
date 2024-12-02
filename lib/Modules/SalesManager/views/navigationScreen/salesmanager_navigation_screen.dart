import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/HomeScreen/SalesmanHomeScreen_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/salesmanScreen.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/home_screen.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/menuScreen.dart';
import 'package:riviere/Modules/SalesManager/views/routsScreen/salesManger_routs_screen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/salesExecutive_screen.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/notificationScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class SalesManagerNavBarScreen extends StatefulWidget {
  const SalesManagerNavBarScreen({super.key});

  @override
  _SalesManagerNavBarScreenState createState() =>
      _SalesManagerNavBarScreenState();
}

class _SalesManagerNavBarScreenState extends State<SalesManagerNavBarScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    SalesManagerHomeScreen(),
    const SalesManagerRoutsScreen(),
    const SalesManagerSalesExecutiveScreen(),
    const SalesmanHomeScreen_SalesManager(),
    const MenuScreen(),
  ];

  // Function to update selected index
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
                  text: "Muhammed Naushad Para...",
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
      body: _pages[_selectedIndex], // Display the selected page
      bottomNavigationBar: Container(
        height: 115,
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
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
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
                child: _selectedIndex == 0
                    ? Image.asset(
                        scale: 2.5,
                        'assets/icons/home.png',
                        color: _selectedIndex == 0 ? blue3F9D : grey5454,
                      )
                    : Image.asset(
                        scale: 2.5,
                        'assets/icons/home.png',
                        color: _selectedIndex == 0 ? blue3F9D : grey5454,
                      ),
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 29,
                width: 29,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(9)),
                child: _selectedIndex == 1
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
              label: 'Routs',
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 29,
                width: 29,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(9)),
                child: _selectedIndex == 2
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
                child: _selectedIndex == 3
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
              label: 'Sales Man',
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 29,
                width: 29,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(9)),
                child: _selectedIndex == 4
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
              label: 'Menu',
            ),
          ],
        ),
      ),
    );
  }
}
