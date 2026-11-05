import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';

import '../../../../Branch Manager (web)/views/Accounts/DashboardScreen/widgets/sideBarItem.dart'
    show SidebarItem;
import '../../../Controllers/financeManagerMainProvider.dart';
import '../../../Controllers/finance_manager_controllers.dart';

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
          // SidebarItem(
          //   icon: "assets/finantialManager/headcashier.png",
          //   label: 'Head Cashiers',
          //   selected: sidebarProvider.selectedIndex == 1,
          //   onTap: () => _handleSidebarTap(context, 1, sidebarProvider),
          // ),
          SidebarItem(
            icon: "assets/finantialManager/settlementreport.png",
            label: 'Settlement Report',
            selected: sidebarProvider.selectedIndex == 2,
            onTap: () => _handleSidebarTap(context, 2, sidebarProvider),
          ),
          SidebarItem(
            icon: "assets/finantialManager/creditsettlement.png",
            label: 'Credit Settlement',
            selected: sidebarProvider.selectedIndex == 3,
            onTap: () => _handleSidebarTap(context, 3, sidebarProvider),
          ),
          SidebarItem(
            icon: "assets/finantialManager/corporatecustomermain.png",
            label: 'Corporate Customers',
            selected: sidebarProvider.selectedIndex == 4,
            onTap: () => _handleSidebarTap(context, 4, sidebarProvider),
          ),
          SidebarItem(
            icon: "assets/finantialManager/creditsettlement.png",
            label: 'Credit Sheet',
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
  print("Sidebar clicked → INDEX = $index");
  sidebarProvider.setSelectedIndex(index, context);
  final financeProvider =
      Provider.of<FinanaceManagerMainProvider>(context, listen: false);
  final financeProviderM =
      Provider.of<FinanceManagerProvider>(context, listen: false);
  switch (index) {
    case 0:
      financeProvider.resetRegionToAll();
      financeProviderM.resetTabToAll();
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate =
          firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
      await Future.wait([
        financeProvider.fetchAllSalesCountAndAmounts(
          firstDate,
          endDate,
        ),
        financeProvider.fetchAllRegionsTotalAmounts(
          firstDate,
          endDate: endDate,
        ),
      ]);

      break;
    case 1: // Head Cashiers

      financeProvider.resetRegionToAll();
      financeProviderM.resetTabToAll();
      debugPrint('Head Cashiers selected - Fetch head cashiers data');
      break;

    case 2:
      financeProvider.getRouteDetails();
      financeProvider.fetchCashiersByJobRole();
      financeProvider.fetchJobRoles();
      financeProvider.resetRegionToAll();
      financeProvider.refreshSettlement();
      financeProviderM.resetTabToAll();
      financeProvider.setDefaultTodaySettlementDate();
      financeProvider.fetchCashierSettlementReportFirestore(
          singleDate: financeProvider.selectedToDate,
          regionId: "All",
          routeNo: '',
          staffJobRole: '',
          staffId: '',
          cashierId: '');
      break;

    case 3:
      financeProvider.getRouteDetails();
      financeProvider.fetchCashiersByJobRole();
      financeProvider.getRoutesByRegion(context, "All");
      financeProvider.fetchJobRoles();
      financeProvider.resetRegionToAll();
      financeProviderM.resetTabToAll();
      financeProvider.refreshSettlement();
      financeProvider.fetchCreditSettlementReportFirestore(
          singleDate: null,
          regionId: "All",
          routeNo: '',
          staffJobRole: '',
          staffId: '',
          cashierId: '');
      break;

    case 4:
      financeProvider.resetRegionToAll();
      financeProviderM.resetTabToAll();
      financeProvider.clearCreditCustomerDateFilter(context);
      // financeProvider.fetchCorporateCustomer();
      break;

    case 5:
      financeProvider.resetRegionToAll();
      financeProviderM.resetTabToAll();
      financeProviderM.clearCreditSheetData();
      break;

    default:
      debugPrint('Unknown index selected');
  }
}
