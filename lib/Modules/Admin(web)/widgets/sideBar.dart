import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/widgets/sideBarItem.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class SidebarForAdmin extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenControllerForAdmin>(context);

    return Container(
      height: double.infinity,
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
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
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
                      text: 'Muhammed Haneen',
                      fontSize: font14,
                      color: blue3F9D,
                      fontweight: wt600,
                    ),
                    Text_Widget(
                      text: 'Admin',
                      fontSize: font14,
                      color: grey5454,
                      fontweight: wt600,
                    ),
                  ],
                ),
              ],
            ),
            sizedBoxHT25,
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedrout.png",
              selectedicon: "assets/storeManager/selectedrout.png",
              label: 'New Enquiry',
              selected: sidebarProvider.selectedIndex == 0,
              onTap: () => sidebarProvider.setSelectedIndex(0),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstocktransfer.png",
              selectedicon: "assets/storeManager/selectedstocktransfer.png",
              label: 'Phone Order',
              selected: sidebarProvider.selectedIndex == 1,
              onTap: () => sidebarProvider.setSelectedIndex(1),
            ),
            SidebarItemForAdmin(
              unselectedicon:
                  "assets/storeManager/unselectedinventorytransfer.png",
              selectedicon: "assets/storeManager/selectedinventorytransfer.png",
              label: 'Routs',
              selected: sidebarProvider.selectedIndex == 2,
              onTap: () => sidebarProvider.setSelectedIndex(2),
            ),
            SidebarItemForAdmin(
              unselectedicon:
                  "assets/storeManager/unselectedinventoryreport.png",
              selectedicon: "assets/storeManager/selectedinventoryreport.png",
              label: 'Staffs',
              selected: sidebarProvider.selectedIndex == 3,
              onTap: () => sidebarProvider.setSelectedIndex(3),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedcurrentstatus.png",
              selectedicon: "assets/storeManager/selectedcurrentstatus.png",
              label: 'Coupons',
              selected: sidebarProvider.selectedIndex == 4,
              onTap: () => sidebarProvider.setSelectedIndex(4),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Products',
              selected: sidebarProvider.selectedIndex == 5,
              onTap: () => sidebarProvider.setSelectedIndex(5),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedrout.png",
              selectedicon: "assets/storeManager/selectedrout.png",
              label: 'Company Adjustments',
              selected: sidebarProvider.selectedIndex == 6,
              onTap: () => sidebarProvider.setSelectedIndex(6),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstocktransfer.png",
              selectedicon: "assets/storeManager/selectedstocktransfer.png",
              label: 'FOC Request',
              selected: sidebarProvider.selectedIndex == 7,
              onTap: () => sidebarProvider.setSelectedIndex(7),
            ),
            SidebarItemForAdmin(
              unselectedicon:
                  "assets/storeManager/unselectedinventorytransfer.png",
              selectedicon: "assets/storeManager/selectedinventorytransfer.png",
              label: 'Manage Notifications',
              selected: sidebarProvider.selectedIndex == 8,
              onTap: () => sidebarProvider.setSelectedIndex(8),
            ),
            SidebarItemForAdmin(
              unselectedicon:
                  "assets/storeManager/unselectedinventoryreport.png",
              selectedicon: "assets/storeManager/selectedinventoryreport.png",
              label: 'Offers',
              selected: sidebarProvider.selectedIndex == 9,
              onTap: () => sidebarProvider.setSelectedIndex(9),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedcurrentstatus.png",
              selectedicon: "assets/storeManager/selectedcurrentstatus.png",
              label: 'Reports',
              selected: sidebarProvider.selectedIndex == 10,
              onTap: () => sidebarProvider.setSelectedIndex(10),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Customers',
              selected: sidebarProvider.selectedIndex == 11,
              onTap: () => sidebarProvider.setSelectedIndex(11),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Subscription Prize',
              selected: sidebarProvider.selectedIndex == 12,
              onTap: () => sidebarProvider.setSelectedIndex(12),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Complaints Category',
              selected: sidebarProvider.selectedIndex == 13,
              onTap: () => sidebarProvider.setSelectedIndex(13),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Refferals',
              selected: sidebarProvider.selectedIndex == 14,
              onTap: () => sidebarProvider.setSelectedIndex(14),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Dispenser QR Code',
              selected: sidebarProvider.selectedIndex == 15,
              onTap: () => sidebarProvider.setSelectedIndex(15),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Add Routs',
              selected: sidebarProvider.selectedIndex == 16,
              onTap: () => sidebarProvider.setSelectedIndex(16),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Add Region',
              selected: sidebarProvider.selectedIndex == 17,
              onTap: () => sidebarProvider.setSelectedIndex(17),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Add Building',
              selected: sidebarProvider.selectedIndex == 18,
              onTap: () => sidebarProvider.setSelectedIndex(18),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Add Customer Type',
              selected: sidebarProvider.selectedIndex == 19,
              onTap: () => sidebarProvider.setSelectedIndex(19),
            ),
            SidebarItemForAdmin(
              unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
              selectedicon: "assets/storeManager/selectedstoreoperator.png",
              label: 'Add Supplier ',
              selected: sidebarProvider.selectedIndex == 21,
              onTap: () => sidebarProvider.setSelectedIndex(21),
            ),
          ],
        ),
      ),
    );
  }
}
