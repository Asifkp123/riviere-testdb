import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/widgets/sideBarItem.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Controllers/store_manager_web_controller.dart';

class Sidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);

    return Consumer<StoreManagerWebProvider>(
      builder: (context1,value,child) {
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
                  unselectedicon: "assets/storeManager/unselectedrout.png",
                  selectedicon: "assets/storeManager/selectedrout.png",
                  label: 'Route',
                  selected: sidebarProvider.selectedIndex == 0,
                  onTap: () {
                    sidebarProvider.setSelectedIndex(0);
                    sidebarProvider.routeVisible = true;
                  }),
              SidebarItem(
                unselectedicon: "assets/storeManager/unselectedstocktransfer.png",
                selectedicon: "assets/storeManager/selectedstocktransfer.png",
                label: 'Stock Transfer',
                selected: sidebarProvider.selectedIndex == 1,
                onTap: () {
                  value.fetchTransferData();
                  sidebarProvider.setSelectedIndex(1);
                  sidebarProvider.routeVisible = false;
                },
              ),
              SidebarItem(
                unselectedicon:
                    "assets/storeManager/unselectedinventorytransfer.png",
                selectedicon: "assets/storeManager/selectedinventorytransfer.png",
                label: 'Inventory Transfer',
                selected: sidebarProvider.selectedIndex == 2,

                onTap:(){
                 sidebarProvider.setSelectedIndex(2);
                  value. getWarehousePending();
                 }
              ),
              SidebarItem(
                unselectedicon: "assets/storeManager/unselectedinventoryreport.png",
                selectedicon: "assets/storeManager/selectedinventoryreport.png",
                label: 'Transfer Report',
                selected: sidebarProvider.selectedIndex == 3,
                onTap: () => sidebarProvider.setSelectedIndex(3),
              ),
              SidebarItem(
                unselectedicon: "assets/storeManager/unselectedcurrentstatus.png",
                selectedicon: "assets/storeManager/selectedcurrentstatus.png",
                label: 'Current Status',
                selected: sidebarProvider.selectedIndex == 4,

                onTap: (){
        sidebarProvider.setSelectedIndex(4);
            value. loadInventoryData();

        }
              ),
              SidebarItem(
                unselectedicon: "assets/storeManager/unselectedstoreoperator.png",
                selectedicon: "assets/storeManager/selectedstoreoperator.png",
                label: 'Store Operator',
                selected: sidebarProvider.selectedIndex == 5,
                onTap: (){
                  showProfileLogoutDialog(context);
                  sidebarProvider.setSelectedIndex(5);
                }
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
                        text: '+971-8765432',
                        fontSize: font14,
                        color: blue3F9D,
                        fontweight: wt600,
                      ),
                      Text_Widget(
                        text: 'Store Manager',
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
    );
  }
}
class ProfileDialog extends StatelessWidget {
  final String name;
  final String location;
  final VoidCallback onLogout;
  final VoidCallback onClose;

  const ProfileDialog({
    Key? key,
    required this.name,
    required this.location,
    required this.onLogout,
    required this.onClose,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 0,
      backgroundColor: Colors.white,
      child: _buildDialogContent(context),
    );
  }

  Widget _buildDialogContent(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Close button at top right
          Align(
            alignment: Alignment.topRight,
            child: IconButton(
              icon: const Icon(Icons.close),
              onPressed: onClose,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ),

          // Name text
          Text(
            name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 8),

          // Location text
          Text(
            location,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.black54,
            ),
          ),

          const SizedBox(height: 24),

          // Logout button
          SizedBox(
            width: 200,
            child: ElevatedButton(
              onPressed: onLogout,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                  side: const BorderSide(color: Colors.red),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text(
                'Logout',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// Example of how to show the dialog
void showProfileLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return ProfileDialog(
        name: 'Abid Ali',
        location: 'Abu Dhabi',
        onLogout: () {
          // Add your logout logic here
          Navigator.of(context).pop();
        },
        onClose: () {
          Navigator.of(context).pop();
        },
      );
    },
  );
}