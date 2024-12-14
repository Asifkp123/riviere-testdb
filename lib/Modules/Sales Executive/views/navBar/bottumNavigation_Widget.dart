import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reports_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/stockTransfer_Screen.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/notificationScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../customers_Screen.dart';
import '../homeScreen/home_Screen.dart';
import '../notifications/notification_main_screen.dart';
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
    }
    );
  }

  Future<void> _refreshData() async {
    MainProvider mainProvider =
        Provider.of<MainProvider>(context, listen: false);
    mainProvider.setLoading(true); // Set loading state to true


    await Future.delayed(Duration(seconds: 1));

    mainProvider.setLoading(false);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize:
            _selectedIndex == 0 ? Size.fromHeight(100) : Size.fromHeight(50),
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              backgroundColor: whiteFFFF,
              toolbarHeight: 50,
              elevation: 0,
              leading: const CircleAvatar(
                radius: 0.1,
                backgroundColor: whiteFFFF,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: whiteFFFF,
                  backgroundImage: AssetImage('assets/person.png'),
                ),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: 'Muhammed Naushad Para...',
                    fontSize: font14,
                    color: blue3F9D,
                    fontweight: wt600,
                  ),
                  Text_Widget(
                    text: '+971 2-8765432',
                    fontSize: font14,
                    color: grey5454,
                    fontweight: wt600,
                  ),
                ],
              ),
              actions: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NotificationforSalesExecutive(),
                      ),
                    );
                  },
                  icon: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Icon(
                        Icons.notifications_outlined,
                        color:blue3F9D , // Replace with your blue color
                        size: 24,
                      ),
                      Positioned(
                        right: -2,
                        top: -4,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          constraints: BoxConstraints(
                            minWidth: 17,
                            minHeight: 17,
                          ),
                          child: Center(
                            child: const Text(
                              '3',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const Information_Screen()),
                    );
                  },
                  icon: const Icon(
                    Icons.info_outline,
                    color: blue3F9D,
                    size: 24,
                  ),
                ),
              ],
            ),
            _selectedIndex == 0
                ? Container(
                    height: 46,
                    width: width,
                    color: Colors
                        .white, // Replace with your color variable (whiteFFFF)
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Consumer<MainProvider>(
                          builder: (context, value, child) {
                        return ListView.builder(
                          itemCount: 4,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (BuildContext context, int index) {
                            // Check if the current index is the selected index
                            bool isSelected =
                                value.selectedIndexOfExNav == index;

                            return GestureDetector(
                              onTap: () {
                                // Update the selected index when tapped
                                value.selectIndex(index);
                                _refreshData();
                              },
                              child: Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(23),
                                  color: isSelected
                                      ? blue8ED0
                                      : Colors.grey[
                                          200], // Change color based on selection
                                ),
                                child: Text(
                                  (108 + index)
                                      .toString(), // Replace with your Text_Widget
                                  style: TextStyle(
                                      color: isSelected ? whiteFFFF : black0000,
                                      fontSize: 14), // Replace with your font14
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  )
                : SizedBox.shrink(),
          ],
        ),
      ),
      body: Consumer<MainProvider>(
        builder: (context, mainProvider, child) {
          return mainProvider.isLoading
              ? Container(
                  color: whiteF7F7,
                  child: Center(
                      child: Image.asset(
                    'assets/loading.gif',
                    scale: 10,
                  )))
              : _pages[_selectedIndex];
        },
      ), // Display the selected page
      bottomNavigationBar: Container(
        width: 410,
        height: 70,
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
