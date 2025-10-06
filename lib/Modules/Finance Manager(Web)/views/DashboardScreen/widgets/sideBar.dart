import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';

import '../../../../Branch Manager (web)/views/Accounts/DashboardScreen/widgets/sideBarItem.dart'
    show SidebarItem;

class Sidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenProvider>(context);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          SidebarItem(
            icon: "assets/finantialManager/dashboard.png",
            label: 'Dashboard',
            selected: sidebarProvider.selectedIndex == 0,
            onTap: () => sidebarProvider.setSelectedIndex(0,context),
          ),
          SidebarItem(
            icon: "assets/finantialManager/headcashier.png",
            label: 'Head Cashiers',
            selected: sidebarProvider.selectedIndex == 1,
            onTap: () => sidebarProvider.setSelectedIndex(1,context),
          ),
          // SidebarItem(
          //   icon: "assets/finantialManager/routs.png",
          //   label: 'Routs',
          //   selected: sidebarProvider.selectedIndex == 2,
          //   onTap: () => sidebarProvider.setSelectedIndex(2,context),
          // ),
          SidebarItem(
            icon: "assets/finantialManager/settlementreport.png",
            label: 'Settlement Report',
            selected: sidebarProvider.selectedIndex == 3,
            onTap: () => sidebarProvider.setSelectedIndex(3,context),
          ),
          SidebarItem(
            icon: "assets/finantialManager/creditsettlement.png",
            label: 'Credit Settlement',
            selected: sidebarProvider.selectedIndex == 4,
            onTap: () => sidebarProvider.setSelectedIndex(4,context),
          ),
          SidebarItem(
            icon: "assets/finantialManager/corporatecustomermain.png",
            label: 'Corporate Customers',
            selected: sidebarProvider.selectedIndex == 5,
            onTap: () => sidebarProvider.setSelectedIndex(5,context),
          ),
        ],
      ),
    );
  }
}
