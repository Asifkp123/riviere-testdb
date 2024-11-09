import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../Home Screen/route_screen.dart';
import '../stockTransferScreen/stockTransferScreen_storeManager.dart';

class NavBarStoreManager extends StatefulWidget {
  const NavBarStoreManager({super.key});

  @override
  _NavBarStoreManagerState createState() => _NavBarStoreManagerState();
}

class  _NavBarStoreManagerState extends State<NavBarStoreManager> {
  int _selectedIndex = 0;

  // List of pages to display
  final List<Widget> _pages = [
    RouteScreen(),
    const StockTransferScreen_StoreManager(),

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
          currentIndex: _selectedIndex, // Current selected index
          onTap: _onItemTapped,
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
                    color: _selectedIndex == 0 ? blue3F9D : null,
                    borderRadius: BorderRadius.circular(12)),
                child: Image.asset(scale: 2.5, 'assets/icons/routeIcon.png'),
              ),
              label: 'Route',
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 32,
                width: 32,
                decoration: BoxDecoration(
                    color: _selectedIndex == 1 ? blue3F9D : null,
                    borderRadius: BorderRadius.circular(12)),
                child: Image.asset(
                    scale: 2.5, 'assets/icons/stockTransferSO_Icon.png'),
              ),
              label: 'Stock Transfer',
            ),
          ],
        ),
      ),
    );
  }
}
