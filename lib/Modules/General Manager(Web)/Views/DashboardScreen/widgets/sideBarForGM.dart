import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class SidebarForGM extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenControllerForGM>(context);
    final provider = Provider.of<SideBarControllerForGM>(context);
    return Container(
      width: 300,
      height: double.infinity,
      //padding: EdgeInsets.symmetric(horizontal: 20),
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
      child: ListView(
        // crossAxisAlignment: CrossAxisAlignment.start,
        // mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 15.0, top: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/rivier_new.png',
                  scale: 5,
                ),
              ],
            ),
          ),
          sizedBoxHT25,
          ExpansionTile(
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            initiallyExpanded: sidebarProvider.selectedIndex == 0
                ? sidebarProvider.isHomeToggleExpanded
                : false,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              width: 250,
              height: 50,
              color:
                  sidebarProvider.isHomeToggleExpanded ? blue3F9D : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/BranchManager/HomeIcon.png',
                    scale: 4,
                    color: sidebarProvider.isHomeToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  SizedBox(width: 8), // Add some spacing
                  Text_Widget(
                    text: 'Home',
                    fontSize: 16,
                    fontweight: wt500,
                    color: sidebarProvider.isHomeToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color: sidebarProvider.isHomeToggleExpanded
                        ? Colors.white
                        : grey5454,
                    sidebarProvider.isHomeToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              sidebarProvider
                  .homeToggleExpansion(); // Toggle the expansion state
            },
            children: [
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 0,
                onTap: () {
                  sidebarProvider.setSelectedIndex(0);
                },
                title: 'Dashboard',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 1,
                onTap: () {
                  sidebarProvider.setSelectedIndex(1);
                },
                title: 'Reports',
              ),
            ],
          ),
          ExpansionTile(
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            //  initiallyExpanded: sidebarProvider.isSalesToggleExpanded,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              width: 250,
              height: 50,
              color:
                  sidebarProvider.isSalesToggleExpanded ? blue3F9D : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/BranchManager/SalesIcon.png',
                    scale: 4,
                    color: sidebarProvider.isSalesToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                  ),
                  SizedBox(width: 8), // Add some spacing
                  Text_Widget(
                    text: 'Sale',
                    fontSize: 16,
                    fontweight: wt500,
                    color: sidebarProvider.isSalesToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color: sidebarProvider.isSalesToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                    sidebarProvider.isSalesToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              sidebarProvider
                  .salesToggleExpansion(); // Toggle the expansion state
            },
            children: [
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 2,
                onTap: () {
                  sidebarProvider.setSelectedIndex(2);
                },
                title: 'Routes',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 3,
                onTap: () {
                  sidebarProvider.setSelectedIndex(3);
                },
                title: 'Sales Executives',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 4,
                onTap: () {
                  sidebarProvider.setSelectedIndex(4);
                },
                title: 'Salesman',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 5,
                onTap: () {
                  sidebarProvider.setSelectedIndex(5);
                },
                title: 'Driver',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 6,
                onTap: () {
                  sidebarProvider.setSelectedIndex(6);
                },
                title: 'Customers',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 7,
                onTap: () {
                  sidebarProvider.setSelectedIndex(7);
                },
                title: 'New Customers',
              ),
            ],
          ),
          ExpansionTile(
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            //  initiallyExpanded: sidebarProvider.isCRMToggleExpanded,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              width: 250,
              height: 50,
              color: sidebarProvider.isCRMToggleExpanded ? blue3F9D : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/BranchManager/CRMIcon.png',
                    scale: 4,
                    color: sidebarProvider.isCRMToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                  ),
                  SizedBox(width: 8), // Add some spacing
                  Text_Widget(
                    text: 'CRM',
                    fontSize: 16,
                    fontweight: wt500,
                    color: sidebarProvider.isCRMToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color: sidebarProvider.isCRMToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                    sidebarProvider.isCRMToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              sidebarProvider
                  .crmToggleExpansion(); // Toggle the expansion state
            },
            children: [
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 8,
                onTap: () {
                  sidebarProvider.setSelectedIndex(8);
                },
                title: 'Dashboard',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 9,
                onTap: () {
                  sidebarProvider.setSelectedIndex(9);
                },
                title: 'Total Raised Tickets',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 10,
                onTap: () {
                  sidebarProvider.setSelectedIndex(10);
                },
                title: 'Phone Orders',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 11,
                onTap: () {
                  sidebarProvider.setSelectedIndex(11);
                },
                title: 'Service Status',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 12,
                onTap: () {
                  sidebarProvider.setSelectedIndex(12);
                },
                title: 'Location Shifted',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 13,
                onTap: () {
                  sidebarProvider.setSelectedIndex(13);
                },
                title: 'New Customer',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 14,
                onTap: () {
                  sidebarProvider.setSelectedIndex(14);
                },
                title: 'On Vacation',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 15,
                onTap: () {
                  sidebarProvider.setSelectedIndex(15);
                },
                title: 'Split Account',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 16,
                onTap: () {
                  sidebarProvider.setSelectedIndex(16);
                },
                title: 'Other Call',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 17,
                onTap: () {
                  sidebarProvider.setSelectedIndex(17);
                },
                title: 'Existing Customer',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 18,
                onTap: () {
                  sidebarProvider.setSelectedIndex(18);
                },
                title: 'Pending Task',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 19,
                onTap: () {
                  sidebarProvider.setSelectedIndex(19);
                },
                title: 'Agents',
              ),
            ],
          ),
          ExpansionTile(
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            // initiallyExpanded: sidebarProvider.isAccountsToggleExpanded,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              width: 250,
              height: 50,
              color: provider.isAccountsToggleExpanded ? blue3F9D : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/BranchManager/AccountsIcon.png',
                    scale: 4,
                    color: provider.isAccountsToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                  ),
                  SizedBox(width: 8), // Add some spacing
                  Text_Widget(
                    text: 'Accounts',
                    fontSize: 16,
                    fontweight: wt500,
                    color: provider.isAccountsToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color: provider.isAccountsToggleExpanded
                        ? whiteFFFF
                        : grey5454,
                    provider.isAccountsToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              provider.accountsToggleExpansion(); // Toggle the expansion state
            },
            children: [
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 20,
                onTap: () {
                  sidebarProvider.setSelectedIndex(20);
                },
                title: 'Dashboard',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 21,
                onTap: () {
                  sidebarProvider.setSelectedIndex(21);
                },
                title: 'Head Cashier',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 22,
                onTap: () {
                  sidebarProvider.setSelectedIndex(22);
                },
                title: 'Settlement Reports',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 23,
                onTap: () {
                  sidebarProvider.setSelectedIndex(23);
                },
                title: 'Credit Settlement',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 24,
                onTap: () {
                  sidebarProvider.setSelectedIndex(24);
                },
                title: 'Corporate Customer',
              ),
            ],
          ),
          ExpansionTile(
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            // initiallyExpanded: sidebarProvider.isStoreToggleExpanded,
            title: Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              width: 250,
              height: 50,
              color: provider.isStoreToggleExpanded ? blue3F9D : whiteFFFF,
              child: Row(
                children: [
                  Image.asset(
                    'assets/BranchManager/StoreIcon.png',
                    scale: 4,
                    color:
                        provider.isStoreToggleExpanded ? whiteFFFF : grey5454,
                  ),
                  SizedBox(width: 8), // Add some spacing
                  Text_Widget(
                    text: 'Store',
                    fontSize: 16,
                    fontweight: wt500,
                    color: provider.isStoreToggleExpanded
                        ? Colors.white
                        : grey5454,
                  ),
                  Spacer(),
                  Icon(
                    color:
                        provider.isStoreToggleExpanded ? whiteFFFF : grey5454,
                    provider.isStoreToggleExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),
            onExpansionChanged: (bool expanded) {
              provider.storeToggleExpansion(); // Toggle the expansion state
            },
            children: [
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 25,
                onTap: () {
                  sidebarProvider.setSelectedIndex(25);
                },
                title: 'Current Status',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 26,
                onTap: () {
                  sidebarProvider.setSelectedIndex(26);
                },
                title: 'Routes',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 27,
                onTap: () {
                  sidebarProvider.setSelectedIndex(27);
                },
                title: 'Inventory Reports',
              ),
              SideBarItemForGM(
                selected: sidebarProvider.selectedIndex == 28,
                onTap: () {
                  sidebarProvider.setSelectedIndex(28);
                },
                title: 'Store Operators',
              ),
            ],
          ),
          ExpansionTile(
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            // initiallyExpanded: sidebarProvider.isStoreToggleExpanded,
            title: InkWell(
              onTap: () {
                sidebarProvider.setSelectedIndex(29);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                width: 250,
                height: 50,
                color:
                    sidebarProvider.selectedIndex == 29 ? blue3F9D : whiteFFFF,
                child: Row(
                  children: [
                    Icon(
                      Icons.add,
                      color: sidebarProvider.selectedIndex == 29
                          ? whiteFFFF
                          : grey5454,
                    ),
                    SizedBox(width: 8), // Add some spacing
                    Text_Widget(
                      text: 'Add Routs',
                      fontSize: 16,
                      fontweight: wt500,
                      color: sidebarProvider.selectedIndex == 29
                          ? Colors.white
                          : grey5454,
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ),
          ),
          ExpansionTile(
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            // initiallyExpanded: sidebarProvider.isStoreToggleExpanded,
            title: InkWell(
              onTap: () {
                sidebarProvider.setSelectedIndex(30);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                width: 250,
                height: 50,
                color:
                    sidebarProvider.selectedIndex == 30 ? blue3F9D : whiteFFFF,
                child: Row(
                  children: [
                    Icon(
                      Icons.add,
                      color: sidebarProvider.selectedIndex == 30
                          ? whiteFFFF
                          : grey5454,
                    ),
                    SizedBox(width: 8), // Add some spacing
                    Text_Widget(
                      text: 'Add Region',
                      fontSize: 16,
                      fontweight: wt500,
                      color: sidebarProvider.selectedIndex == 30
                          ? Colors.white
                          : grey5454,
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ),
          ),
          ExpansionTile(
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            // initiallyExpanded: sidebarProvider.isStoreToggleExpanded,
            title: InkWell(
              onTap: () {
                sidebarProvider.setSelectedIndex(31);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                width: 250,
                height: 50,
                color:
                    sidebarProvider.selectedIndex == 31 ? blue3F9D : whiteFFFF,
                child: Row(
                  children: [
                    Icon(
                      Icons.add,
                      color: sidebarProvider.selectedIndex == 31
                          ? whiteFFFF
                          : grey5454,
                    ),
                    SizedBox(width: 8), // Add some spacing
                    Text_Widget(
                      text: 'Add Building',
                      fontSize: 16,
                      fontweight: wt500,
                      color: sidebarProvider.selectedIndex == 31
                          ? Colors.white
                          : grey5454,
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ),
          ),
          ExpansionTile(
            showTrailingIcon: false,
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.transparent),
            ),
            backgroundColor: Colors.white,
            // initiallyExpanded: sidebarProvider.isStoreToggleExpanded,
            title: InkWell(
              onTap: () {
                sidebarProvider.setSelectedIndex(32);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                width: 250,
                height: 50,
                color:
                    sidebarProvider.selectedIndex == 32 ? blue3F9D : whiteFFFF,
                child: Row(
                  children: [
                    Icon(
                      Icons.add,
                      color: sidebarProvider.selectedIndex == 32
                          ? whiteFFFF
                          : grey5454,
                    ),
                    SizedBox(width: 8), // Add some spacing
                    Text_Widget(
                      text: 'Add Customer Type',
                      fontSize: 16,
                      fontweight: wt500,
                      color: sidebarProvider.selectedIndex == 32
                          ? Colors.white
                          : grey5454,
                    ),
                    Spacer(),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Row(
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
                      text: 'Muhammed Haneen',
                      fontSize: font14,
                      color: blue3F9D,
                      fontweight: wt600,
                    ),
                    Text_Widget(
                      text: 'General Manager',
                      fontSize: font14,
                      color: grey5454,
                      fontweight: wt600,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SideBarItemForGM extends StatelessWidget {
  const SideBarItemForGM(
      {super.key,
      required this.selected,
      required this.onTap,
      required this.title});
  final bool selected;
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        color: selected ? greyF4F5 : whiteFFFF,
        padding: EdgeInsets.symmetric(horizontal: 20),
        width: 250,
        height: 50,
        child: ListTile(
          title: Text_Widget(
            text: title,
            fontSize: 16,
          ),
          onTap: onTap,
        ),
      ),
    );
  }
}
