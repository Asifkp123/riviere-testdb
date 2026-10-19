import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/sideBarItem.dart';

import '../../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../../Cashier(Web)/Views/credit_settlement_screen.dart';
import '../../../Controllers/HeadCashierMainProvider.dart';


  class SidebarForHeadCashier extends StatelessWidget {
final String regionId;
  SidebarForHeadCashier({ super.key, required this.regionId});

  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final cash = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final provider = Provider.of<HeadCashierMainProvider>(context);
    final headCashierProvider = Provider.of<HeadCashierProvider>(context);
    final adminProvider = Provider.of<AdminProvider>(context);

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
          if (adminProvider.canView('dashboard'))
            SidebarItem(
              icon: "assets/finantialManager/dashboard.png",
              label: 'Dashboard',
              selected: sidebarProvider.selectedIndex == 0,
              onTap: () {
                sidebarProvider.setSelectedIndex(0);
                sidebarProvider.clearDate();
              },
            ),
          // SidebarItem(
          //   icon: "assets/finantialManager/headcashier.png",
          //   label: 'Cashiers',
          //   selected: sidebarProvider.selectedIndex == 1,
          //   onTap: (){
          //     sidebarProvider.clearDate();
          //     sidebarProvider.setSelectedIndex(1);
          //   }
          // ),
          // SidebarItem(
          //   icon: "assets/finantialManager/routs.png",
          //   label: 'Routes',
          //   selected: sidebarProvider.selectedIndex == 2,
          //   onTap: () {
          //     sidebarProvider.clearDate();
          //     sidebarProvider.fetchHeadCashierRoutesByRegion(
          //     );
          //     sidebarProvider.setSelectedIndex(2);
          //   },
          // ),

          if (adminProvider.canView('settlement_report'))
            SidebarItem(
              icon: "assets/finantialManager/settlementreport.png",
              label: 'Settlement Report',
              selected: sidebarProvider.selectedIndex == 2,
              onTap: () {
                sidebarProvider.setSelectedIndex(2);
                sidebarProvider.clearDate();
              },
            ),
          if (adminProvider.canView('credit_settlement_report'))
            SidebarItem(
              icon: "assets/finantialManager/creditsettlement.png",
              label: 'Credit Settlement',
              selected: sidebarProvider.selectedIndex == 3,
              onTap: () {
                sidebarProvider.setSelectedIndex(3);
                print("regionIasdasdasdd....................." + regionId);
                sidebarProvider.clearDate();
                headCashierProvider.refreshSettlements(regionId);
                headCashierProvider.fetchRoutes(regionId);
              },
            ),
          if (adminProvider.canView('corporate_customers'))
            SidebarItem(
              icon: "assets/finantialManager/corporatecustomermain.png",
              label: 'Corporate Customers',
              selected: sidebarProvider.selectedIndex == 4,
              onTap: () {
                print("heeee");
                sidebarProvider.clearDate();
                DateTime day = DateTime.now();
                DateTime firstDate = DateTime(day.year, day.month, day.day);
                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

                provider.fetchInitialCorporateCustomerHead(startDate: firstDate,endDate: endDate);
                provider.clearFiltersForPaymentStatus();
                provider.clearSearchForCop();

                sidebarProvider.setSelectedIndex(4);
              },
            ),
          if (adminProvider.canView('credit_sheet'))
            SidebarItem(
              icon: "assets/finantialManager/creditsettlement.png", // Use any icon you want
              label: 'Credit Sheet',
              selected: sidebarProvider.selectedIndex == 5,
              onTap: () {
                sidebarProvider.setSelectedIndex(5);
                sidebarProvider.clearDate();

                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) => CreditSheet(regionId: regionId),
                //   ),
                // );
              },
            ),
          if (adminProvider.canView('bank_transfer'))
            SidebarItem(
              icon: "assets/finantialManager/creditsettlement.png", // Replace with bank transfer icon if available
              label: 'Bank Transfer',
              selected: sidebarProvider.selectedIndex == 6,
              onTap: () {
                sidebarProvider.setSelectedIndex(6);
                sidebarProvider.clearDate();
              },
            ),
          if (adminProvider.canView('payment_link'))
            SidebarItem(
              icon: "assets/finantialManager/creditsettlement.png",
              label: 'Payment Link',
              selected: sidebarProvider.selectedIndex == 7,
              onTap: () {
                sidebarProvider.setSelectedIndex(7);
                sidebarProvider.clearDate();
              },
            ),
        ],
      ),
    );
  }
}
