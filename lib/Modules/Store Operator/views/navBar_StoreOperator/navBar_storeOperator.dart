import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/DriverAppbar_WidgetNew.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../routeHomeScreen/routeHomeScreen_storeOperator.dart';
import '../stockTransferScreen/stockTransterScreen.dart';

class NavBar_storeOparator extends StatefulWidget {
  const NavBar_storeOparator({super.key});

  @override
  _NavBarScreenState createState() => _NavBarScreenState();
}

class _NavBarScreenState extends State<NavBar_storeOparator> {
  int _selectedIndex = 0;

  // List of pages to display
  final List<Widget> _pages = [
    routeHomeScreen_storeOperator(),
    const StockTransferScreen_StoreOprator(),
  ];

  // Function to update selected index
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: DriverAppbar_WidgetNew(
        title: 'Store Operator',
        subtitle: 'Abu Dhabi',
        height: 66,
      ),
      body: _pages[_selectedIndex], // Display the selected page
      bottomNavigationBar: Container(
        width: width / 1,
        height: height / 8.4,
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
                child: Image.asset(
                  scale: 2.5,
                  'assets/icons/routeIcon.png',
                  color: _selectedIndex == 0 ? whiteFFFF : black0000,
                ),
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
                  alignment: Alignment.center,
                  scale: 2.5,
                  'assets/icons/stockTransferSO_Icon.png',
                  color: _selectedIndex == 0 ? black0000 : whiteFFFF,
                ),
              ),
              label: '  Stock\nTransfer',
            ),
          ],
        ),
      ),
    );
  }
}
