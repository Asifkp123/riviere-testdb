
import 'package:flutter/material.dart';
import 'package:riviere/Providers/storeManagerProvider.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../Home Screen/route_screen.dart';
import '../Inventory/inventoryHome.dart';
import '../Store Operators/store_operators.dart';
import '../currentStatus/currentStatusScreen.dart';
import '../stockTransferScreen/stockTransferScreen_storeManager.dart';
import 'package:provider/provider.dart';

class NavBarStoreManager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  NavBarStoreManager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});



  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      RouteScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
       StockTransferScreen_StoreManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
       InventoryHome(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
      const CurrentStatusScreenStoreManager(),
       StoreOperators(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
    ];

    final navigationProvider = Provider.of<StoreManagerProvider>(context);

    return Scaffold(
      appBar: const DriverAppBarWidget(
        title: 'Store Manager',
        subtitle: 'Abu Dhabi',
        height: 66,
      ),
      body: _pages[navigationProvider.selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationProvider.selectedIndex,
        onTap: navigationProvider.setSelectedIndex,
        backgroundColor: whiteFFFF,
        selectedLabelStyle: TextStyle(
          color: whiteFFFF,
          fontSize: font10,
          fontWeight: FontWeight.w400,
        ),
        unselectedLabelStyle: TextStyle(color: whiteFFFF, fontSize: font10),
        unselectedItemColor: black0000,
        unselectedFontSize: 10,
        selectedItemColor: black0000,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: navigationProvider.selectedIndex == 0 ? blue3F9D : null,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Image.asset(
                color: navigationProvider.selectedIndex == 0 ? whiteFFFF : black0000,
                scale: 4,
                'assets/icons/navrouteStoreOperator.png',
              ),
            ),
            label: 'Route',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: navigationProvider.selectedIndex == 1 ? blue3F9D : null,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Image.asset(
                color: navigationProvider.selectedIndex == 1 ? whiteFFFF : black0000,
                scale: 5,
                'assets/icons/navStockTransStoreOperator.png',
              ),
            ),
            label: 'Stock Transfer',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: navigationProvider.selectedIndex == 2 ? blue3F9D : null,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Image.asset(
                color: navigationProvider.selectedIndex == 2 ? whiteFFFF : black0000,
                scale: 4,
                'assets/icons/inventoryIcon.png',
              ),
            ),
            label: 'Inventory',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: navigationProvider.selectedIndex == 3 ? blue3F9D : null,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Image.asset(
                color: navigationProvider.selectedIndex == 3 ? whiteFFFF : black0000,
                scale: 4,
                'assets/icons/navCurrentStatusStoreManager.png',
              ),
            ),
            label: 'Current Status',
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: navigationProvider.selectedIndex == 4 ? blue3F9D : null,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Image.asset(
                color: navigationProvider.selectedIndex == 4 ? whiteFFFF : black0000,
                scale: 4,
                'assets/icons/storeOperators.png',
              ),
            ),
            label: 'Store Operators',
          ),
        ],
      ),
    );
  }
}
