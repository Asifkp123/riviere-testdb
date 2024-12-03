import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/customersScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/homeScreen.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/notificationScreen.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/currentStatusScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../serviceAgreementScreen/serviceAgreementScreen.dart';

class NavBarScreen extends StatefulWidget {
  const NavBarScreen({super.key});

  @override
  _NavBarScreenState createState() => _NavBarScreenState();
}

class _NavBarScreenState extends State<NavBarScreen> {
  int _selectedIndex = 0;
  final List<String> options = ["Option 1", "Option 2", "Option 3"];
  final List<Widget> _pages = [
    HomeScreen(),
    const SalesReportScreen(),
    CurrentStatusScreen(),
    const ServiceAgrimetScreen(),
    const CustomersScreen(),
  ];

  // Function to update selected index
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<Salesmanhomescreencontroller>(context);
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
                  text: "SalesMan Name",
                  fontSize: 12.73,
                  fontweight: FontWeight.w600,
                  color: blue3F9D,
                ),
                InkWell(
                  onTap: () {
                    _showDropdownMenu(context, homeProvider);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(4)),
                    child: Row(
                      children: [
                        Text(
                          homeProvider.selectedValue,
                          style: const TextStyle(
                            fontSize: 12.73,
                            fontWeight: FontWeight.w600,
                            color: blue3F9D,
                          ),
                        ),
                        const Icon(Icons.keyboard_arrow_down,
                            size: 18, color: blue3F9D),
                      ],
                    ),
                  ),
                )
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
        height: 65,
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

  void _showDropdownMenu(BuildContext context, homeProvider) {
    showMenu(
      color: whiteFFFF,
      context: context,
      position:
          const RelativeRect.fromLTRB(45, 75, 100, 100), // Adjust as needed
      items: [
        PopupMenuItem(
          value: "Root No :101 A",
          child: const Text("Root No :101 A"),
        ),
        PopupMenuItem(
          value: "Root No :102 B",
          child: const Text("Root No :102 B"),
        ),
      ],
    ).then((value) {
      if (value != null) {
        homeProvider.setSelectedValue(value); // Update via Provider
      }
    });
  }
}
