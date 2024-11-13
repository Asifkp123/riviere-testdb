import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reports_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/stockTransfer_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../customers_Screen.dart';
import '../homeScreen/home_Screen.dart';
import '../vehicleStatusScreen/vehicleStatus_Screen.dart';

class BottomNavigation extends StatefulWidget {
  @override
  _BottomNavigationState createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _selectedIndex = 0;

  // List of pages to display
  final List<Widget> _pages = [
    HomeScreenForSalesExecutive(),
    ReportScreen(),
    CustomersScreen(),
    StockTransferScreen(),
    VehicleStatusScreen(),
  ];

  // Function to update selected index
  void _onItemTapped(int index) {
    MainProvider mainProvider =
        Provider.of<MainProvider>(context, listen: false);
    setState(() {
      _selectedIndex = index;
      if (index == 1) {
        mainProvider.updateString('Dashboard');
        print("hhhhhhhhhhhhh");
      }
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
              offset: Offset(0, 0.75),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex, // Current selected index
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
                child:
                    Image.asset(scale: 2.5, 'assets/icons/customers_Icon.png'),
              ),
              label: 'Customers',
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 29,
                width: 29,
                decoration: BoxDecoration(
                    color: _selectedIndex == 3 ? blue8ED0 : null,
                    borderRadius: BorderRadius.circular(9)),
                child: Image.asset(
                  scale: 2.5,
                  'assets/icons/stockTransfer_Icon.png',
                ),
              ),
              label: 'Stock Transfer',
            ),
            BottomNavigationBarItem(
              icon: Container(
                height: 29,
                width: 29,
                decoration: BoxDecoration(
                    color: _selectedIndex == 4 ? blue8ED0 : null,
                    borderRadius: BorderRadius.circular(9)),
                child: Image.asset(
                    scale: 2.5, 'assets/icons/vehicleStatus_icon.png'),
              ),
              label: 'Vehicle Status',
            ),
          ],
        ),
      ),
    );
  }
}
