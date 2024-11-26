import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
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
    const SalesmanScreen(),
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
                  text: "Name",
                  fontSize: 12.73,
                  fontweight: FontWeight.w600,
                  color: blue3F9D,
                ),
                Row(
                  children: [
                    const Text_Widget(
                        text: "Root No :101 A",
                        fontSize: 12.73,
                        fontweight: FontWeight.w600,
                        color: grey5454),
                    InkWell(
                      onTap: () {},
                      child: const Icon(
                        Icons.keyboard_arrow_down,
                        color: blue3F9D,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => NotificationScreen(),
                  ));
            },
            icon: const Icon(
              Icons.notifications_outlined,
              color: blue3F9D,
            ),
          ),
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
              ))
        ],
      ),
      body: _pages[_selectedIndex], // Display the selected page
      bottomNavigationBar: Container(
        width: 410,
        height: 95,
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
          backgroundColor: blue3F9D,
          selectedLabelStyle: TextStyle(color: whiteFFFF, fontSize: font10),
          unselectedLabelStyle: TextStyle(color: whiteFFFF, fontSize: font10),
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
                    color: _selectedIndex == 0 ? blue8ED0 : null,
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
                    color: _selectedIndex == 1 ? blue8ED0 : null,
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
                    color: _selectedIndex == 2 ? blue8ED0 : null,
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
                    color: _selectedIndex == 3 ? blue8ED0 : null,
                    borderRadius: BorderRadius.circular(9)),
                child: Image.asset(
                    scale: 1.2, 'assets/icons/ServiceAgreementIcon.png'),
              ),
              label: 'Service Agreements',
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 29,
                width: 29,
                decoration: BoxDecoration(
                    color: _selectedIndex == 4 ? blue8ED0 : null,
                    borderRadius: BorderRadius.circular(9)),
                child:
                    Image.asset(scale: 2.5, 'assets/icons/customers_Icon.png'),
              ),
              label: 'Customers',
            ),
          ],
        ),
      ),
    );
  }
}
