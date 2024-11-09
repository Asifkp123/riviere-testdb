import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/reports_Screen.dart';

import 'Constants/fontWeights.dart';
import 'Modules/Driver/HomeScreen.dart';
import 'Modules/Sales Executive/customers_Screen.dart';
import 'Modules/Sales Executive/home_Screen.dart';
import 'Modules/Sales Executive/stockTransfer_Screen.dart';
import 'Modules/Sales Executive/vehicleStatus_Screen.dart';


class BottomNavigationDriver extends StatefulWidget {
  @override
  _BottomNavigationDriverState createState() => _BottomNavigationDriverState();
}

class _BottomNavigationDriverState extends State<BottomNavigationDriver> {
  int _selectedIndex = 0;

  // List of pages to display
  final List<Widget> _pages = [
    Homescreen(),
    Homescreen(),
    Homescreen(),
    Homescreen(),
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
        height:95,
        decoration:  BoxDecoration(
          color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: black0000.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 10,
                offset: Offset(0,0.75),
              ),
            ],
        ),

        child: BottomNavigationBar(
          currentIndex: _selectedIndex, // Current selected index
          onTap: _onItemTapped,
          backgroundColor: whiteFFFF,
          selectedLabelStyle:TextStyle(color: black1111,fontSize: font10,fontWeight: wt400),
          unselectedLabelStyle: TextStyle(color:black1111,fontSize: font10,fontWeight: wt400),
          unselectedItemColor: black1111,
          selectedItemColor:black1111 ,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,

          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: SizedBox(
                  width:20 ,
                  height: 20,
                  child: ImageIcon(AssetImage('assets/icons/vehicleStatus_icon.png'),size: 20.5,)),
              label: 'Current Status',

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

                  child: ImageIcon(AssetImage('assets/icons/salesAssigned.png'),size: 20)),
              label: 'Salesman Assigned',
            ),
            BottomNavigationBarItem(
              icon: SizedBox(
                  width:20 ,
                  height: 20,
                  child: ImageIcon(AssetImage('assets/icons/inventory_Icon.png'),size: 21)),
              label: 'Inventory',
            ),
          ],
        ),
      ),
    );
  }
}
