import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/customerScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/homeScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgrimentScreen/serviceAgrimentScreen.dart';
import 'package:riviere/Modules/Salesman/views/vehicleStatusScreen/vehicleStatusScreen.dart';

class NavBarScreen extends StatefulWidget {
  @override
  _NavBarScreenState createState() => _NavBarScreenState();
}

class _NavBarScreenState extends State<NavBarScreen> {
  int _selectedIndex = 0;

  // List of pages to display
  final List<Widget> _pages = [
    HomeScreen(),
    SalesReportScreen(),
    VehicleStatusScreen(),
    ServiceAgrimetScreen(),
    CustomerScreen(),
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

          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: SizedBox(
                  width: 20,
                  height: 20,
                  child: ImageIcon(
                    AssetImage('assets/icons/home.png'),
                    size: 20.5,
                  )),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: SizedBox(
                  width: 20,
                  height: 20,
                  child: ImageIcon(
                      AssetImage('assets/icons/salesReport_Icon.png'),
                      size: 20)),
              label: 'Sales Report',
            ),
            BottomNavigationBarItem(
              icon: SizedBox(
                  width: 20,
                  height: 20,
                  child: ImageIcon(
                      AssetImage('assets/icons/vehicleStatus_icon.png'),
                      size: 21)),
              label: 'Vehicle Status',
            ),
            BottomNavigationBarItem(
              icon: SizedBox(
                  width: 20,
                  height: 20,
                  child: ImageIcon(
                      AssetImage('assets/icons/ServiceAgreementIcon.png'),
                      size: 20.5)),
              label: 'Service Agreements',
            ),
            BottomNavigationBarItem(
              icon: SizedBox(
                  width: 20,
                  height: 20,
                  child: ImageIcon(
                      AssetImage('assets/icons/customers_Icon.png'),
                      size: 20.5)),
              label: 'Customers',
            ),
          ],
        ),
      ),
    );
  }
}
