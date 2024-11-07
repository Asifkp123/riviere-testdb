import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/reports_Screen.dart';

import 'Modules/Sales Executive/customers_Screen.dart';
import 'Modules/Sales Executive/home_Screen.dart';
import 'Modules/Sales Executive/stockTransfer_Screen.dart';
import 'Modules/Sales Executive/vehicleStatus_Screen.dart';


class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  _BottomNavigationState createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _selectedIndex = 0;

  // List of pages to display
  final List<Widget> _pages = [
    const HomeScreen(),
    const ReportScreen(),
    const CustomersScreen(),
    const StockTransfer_Screen(),
    const VehicleStatus_Screen(),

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
      bottomNavigationBar:

      Container(
        width: 410,
        height:95,
        decoration:  BoxDecoration(
          color: blue3F9D,

            boxShadow: [
              BoxShadow(
                color: black0000.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 10,
                offset: const Offset(0,0.75),
              ),
            ],
        ),

        child: BottomNavigationBar(
          currentIndex: _selectedIndex, // Current selected index
          onTap: _onItemTapped,
          backgroundColor: blue3F9D,
          selectedLabelStyle:TextStyle(color: whiteFFFF,fontSize: font10),
          unselectedLabelStyle: TextStyle(color:whiteFFFF,fontSize: font10),
          unselectedItemColor: whiteFFFF,
         selectedItemColor:whiteFFFF ,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,

          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: SizedBox(
                  width:20 ,
                  height: 20,
                  child: ImageIcon(AssetImage('assets/icons/home.png'),size: 20.5,)),
              label: 'Home',

            ),
            BottomNavigationBarItem(
              icon: SizedBox(
                  width:20 ,
                  height: 20,

                  child: ImageIcon(AssetImage('assets/icons/salesReport_Icon.png'),size: 20)),
              label: 'Sales Report',
            ),

            BottomNavigationBarItem(
              icon: SizedBox(
                  width:20 ,
                  height: 20,
                  child: ImageIcon(AssetImage('assets/icons/customers_Icon.png'),size: 20.5)),
              label: 'Customers',
            ),
            BottomNavigationBarItem(
              icon: SizedBox(
                  width:20 ,
                  height: 20,
                  child: ImageIcon(AssetImage('assets/icons/stockTransfer_Icon.png'),size: 20.5)),
              label: 'Stock Transfer',
            ),
            BottomNavigationBarItem(
              icon: SizedBox(
                  width:20 ,
                  height: 20,
                  child: ImageIcon(AssetImage('assets/icons/vehicleStatus_icon.png'),size: 21)),
              label: 'Vehicle Status',


            ),
          ],
        ),
      ),

    );
  }
}
