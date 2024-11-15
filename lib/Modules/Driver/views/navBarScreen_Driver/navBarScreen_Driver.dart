import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/homeScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/customersScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/homeScreen.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/notificationScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgrimentScreen/serviceAgrimentScreen.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/driverAppbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../salesmanAssigned/views/salesmanAssigned_Home/salesmanAssigned_Homescreen.dart';

class NavBarScreen_Driver extends StatefulWidget {
  const NavBarScreen_Driver({super.key});

  @override
  _NavBarScreen_DriverState createState() => _NavBarScreen_DriverState();
}

class _NavBarScreen_DriverState extends State<NavBarScreen_Driver> {
  int _selectedIndex = 0;

  // List of pages to display
  final List<Widget> _pages = [
    HomeScreen_Driver(),
    Container(
      child: Center(
        child: Text('StockTransfer'),
      ),
    ),
    SalesmanAssignedHomeScreen(),
    Container(
      child: Center(
        child: Text('Inventory'),
      ),
    ),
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
      appBar: DriverAppBarWidget(
        title: 'Driver Name',
        subtitle: '+971 0-0000000',
        height: 66,
      ),
      body: _pages[_selectedIndex], // Display the selected page
      bottomNavigationBar: Container(
        //width: 410,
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
          currentIndex: _selectedIndex, // Current selected index
          onTap: _onItemTapped,
          backgroundColor: whiteFFFF,
          selectedLabelStyle: TextStyle(
              color: whiteFFFF, fontSize: font10, fontWeight: FontWeight.w400),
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
                    color: _selectedIndex == 0 ? blue3F9D : null,
                    borderRadius: BorderRadius.circular(9)),
                child: Image.asset(
                    color: _selectedIndex == 0 ? whiteFFFF : black0000,
                    scale: 2.5,
                    'assets/icons/vehicleStatus_icon.png'),
              ),
              label: 'Current Status',
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 29,
                width: 29,
                decoration: BoxDecoration(
                    color: _selectedIndex == 1 ? blue3F9D : null,
                    borderRadius: BorderRadius.circular(9)),
                child: Image.asset(
                    color: _selectedIndex == 1 ? whiteFFFF : black0000,
                    scale: 2.5,
                    'assets/icons/stockTransfer_Icon.png'),
              ),
              label: 'Stock Transfer',
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 29,
                width: 29,
                decoration: BoxDecoration(
                    color: _selectedIndex == 2 ? blue3F9D : null,
                    borderRadius: BorderRadius.circular(9)),
                child: Image.asset(
                    color: _selectedIndex == 2 ? whiteFFFF : black0000,
                    scale: 1.2,
                    'assets/icons/salesAssigned_Icon.png'),
              ),
              label: 'Sales Assigned',
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 29,
                width: 29,
                decoration: BoxDecoration(
                    color: _selectedIndex == 3 ? blue3F9D : null,
                    borderRadius: BorderRadius.circular(9)),
                child: Image.asset(
                    color: _selectedIndex == 3 ? whiteFFFF : black0000,
                    scale: 2.2,
                    'assets/icons/inventory_Icon.png'),
              ),
              label: 'Inventory',
            ),
          ],
        ),
      ),
    );
  }
}
