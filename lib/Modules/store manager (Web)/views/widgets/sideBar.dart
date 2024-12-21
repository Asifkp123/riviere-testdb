import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/widgets/sideBarItem.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class Sidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          Image.asset(
            'assets/rivier_new.png',
            scale: 4,
          ),
          sizedBoxHT25,
          SidebarItem(
            icon: "assets/finantialManager/dashboard.png",
            label: 'Rout',
            selected: sidebarProvider.selectedIndex == 0,
            onTap: () => sidebarProvider.setSelectedIndex(0),
          ),
          SidebarItem(
            icon: "assets/finantialManager/headcashier.png",
            label: 'Stock Transfer',
            selected: sidebarProvider.selectedIndex == 1,
            onTap: () => sidebarProvider.setSelectedIndex(1),
          ),
          SidebarItem(
            icon: "assets/finantialManager/routs.png",
            label: 'Inventory Transfer',
            selected: sidebarProvider.selectedIndex == 2,
            onTap: () => sidebarProvider.setSelectedIndex(2),
          ),
          SidebarItem(
            icon: "assets/finantialManager/settlementreport.png",
            label: 'Inventory Report',
            selected: sidebarProvider.selectedIndex == 3,
            onTap: () => sidebarProvider.setSelectedIndex(3),
          ),
          SidebarItem(
            icon: "assets/finantialManager/creditsettlement.png",
            label: 'Current Status',
            selected: sidebarProvider.selectedIndex == 4,
            onTap: () => sidebarProvider.setSelectedIndex(4),
          ),
          SidebarItem(
            icon: "assets/finantialManager/corporatecustomermain.png",
            label: 'Store Operator',
            selected: sidebarProvider.selectedIndex == 5,
            onTap: () => sidebarProvider.setSelectedIndex(5),
          ),
          sizedBoxHT25,
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                backgroundImage: AssetImage('assets/person.png'),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: 'Muhammed Ameen',
                    fontSize: font14,
                    color: blue3F9D,
                    fontweight: wt600,
                  ),
                  Text_Widget(
                    text: 'Finance Manager',
                    fontSize: font14,
                    color: grey5454,
                    fontweight: wt600,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
