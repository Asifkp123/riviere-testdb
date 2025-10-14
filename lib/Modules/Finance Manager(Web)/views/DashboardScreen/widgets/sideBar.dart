import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';

import '../../../../Branch Manager (web)/views/Accounts/DashboardScreen/widgets/sideBarItem.dart'
    show SidebarItem;
import '../../../Controllers/financeManagerMainProvider.dart';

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
        // children: [
        //   SidebarItem(
        //     icon: "assets/finantialManager/dashboard.png",
        //     label: 'Dashboard',
        //     selected: sidebarProvider.selectedIndex == 0,
        //     onTap: () => sidebarProvider.setSelectedIndex(0,context),
        //   ),
        //   SidebarItem(
        //     icon: "assets/finantialManager/headcashier.png",
        //     label: 'Head Cashiers',
        //     selected: sidebarProvider.selectedIndex == 1,
        //     onTap: () => sidebarProvider.setSelectedIndex(1,context),
        //   ),
        //   // SidebarItem(
        //   //   icon: "assets/finantialManager/routs.png",
        //   //   label: 'Routs',
        //   //   selected: sidebarProvider.selectedIndex == 2,
        //   //   onTap: () => sidebarProvider.setSelectedIndex(2,context),
        //   // ),
        //   SidebarItem(
        //     icon: "assets/finantialManager/settlementreport.png",
        //     label: 'Settlement Report',
        //     selected: sidebarProvider.selectedIndex == 3,
        //     onTap: () => sidebarProvider.setSelectedIndex(3,context),
        //   ),
        //   SidebarItem(
        //     icon: "assets/finantialManager/creditsettlement.png",
        //     label: 'Credit Settlement',
        //     selected: sidebarProvider.selectedIndex == 4,
        //     onTap: () => sidebarProvider.setSelectedIndex(4,context),
        //   ),
        //   SidebarItem(
        //     icon: "assets/finantialManager/corporatecustomermain.png",
        //     label: 'Corporate Customers',
        //     selected: sidebarProvider.selectedIndex == 5,
        //     onTap: () => sidebarProvider.setSelectedIndex(5,context),
        //   ),
        // ],
        children: [
          SidebarItem(
            icon: "assets/finantialManager/dashboard.png",
            label: 'Dashboard',
            selected: sidebarProvider.selectedIndex == 0,
            onTap: () => _handleSidebarTap(context, 0, sidebarProvider),
          ),
          SidebarItem(
            icon: "assets/finantialManager/headcashier.png",
            label: 'Head Cashiers',
            selected: sidebarProvider.selectedIndex == 1,
            onTap: () => _handleSidebarTap(context, 1, sidebarProvider),
          ),
          SidebarItem(
            icon: "assets/finantialManager/settlementreport.png",
            label: 'Settlement Report',
            selected: sidebarProvider.selectedIndex == 3,
            onTap: () => _handleSidebarTap(context, 3, sidebarProvider),
          ),
          SidebarItem(
            icon: "assets/finantialManager/creditsettlement.png",
            label: 'Credit Settlement',
            selected: sidebarProvider.selectedIndex == 4,
            onTap: () => _handleSidebarTap(context, 4, sidebarProvider),
          ),
          SidebarItem(
            icon: "assets/finantialManager/corporatecustomermain.png",
            label: 'Corporate Customers',
            selected: sidebarProvider.selectedIndex == 5,
            onTap: () => _handleSidebarTap(context, 5, sidebarProvider),
          ),
        ],
      ),
    );
  }
}
void _handleSidebarTap(
    BuildContext context,
    int index,
    DashboardScreenProvider sidebarProvider,
    ) async {
  sidebarProvider.setSelectedIndex(index, context);
  final financeProvider = Provider.of<FinanaceManagerMainProvider>(
      context,
      listen: false
  );
  switch (index) {
    case 0: // Dashboard
      print('🔵 Step 1: Clearing region');
      financeProvider.clearingRegion();
      financeProvider.setSelectedRegion("All", "All");

      print('🔵 Step 2: Before fetch - selectedRegionName: ${financeProvider.selectedRegionName}');

      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = firstDate.add(
          const Duration(hours: 23, seconds: 59, minutes: 59)
      );

      // ✅ Pass "All" explicitly to function
      await financeProvider.fetchAllSalesCountAndAmounts(
        firstDate,
        endDate,
      );

      // ✅ CRITICAL: Reset again AFTER fetch (in case fetch modified it)
      financeProvider.setSelectedRegion("All", "All");
      print('🔵 Step 3: After fetch - selectedRegionName: ${financeProvider.selectedRegionName}');

      break;
    case 1: // Head Cashiers

    // Example:
    // final cashierProvider = Provider.of<HeadCashierProvider>(context, listen: false);
    // await cashierProvider.fetchHeadCashiers();
      debugPrint('Head Cashiers selected - Fetch head cashiers data');
      break;

    case 3: // Settlement Report
    // Example:
    // final settlementProvider = Provider.of<SettlementProvider>(context, listen: false);
    // await settlementProvider.fetchSettlementReport();
      debugPrint('Settlement Report selected - Fetch settlement data');
      break;

    case 4: // Credit Settlement
    // Example:
    // final creditProvider = Provider.of<CreditSettlementProvider>(context, listen: false);
    // await creditProvider.fetchCreditSettlement();
      debugPrint('Credit Settlement selected - Fetch credit settlement data');
      break;

    case 5: // Corporate Customers
    // Example:
    // final corporateProvider = Provider.of<CorporateCustomerProvider>(context, listen: false);
    // await corporateProvider.fetchCorporateCustomers();
      debugPrint('Corporate Customers selected - Fetch corporate customers data');
      break;

    default:
      debugPrint('Unknown index selected');
  }
}
