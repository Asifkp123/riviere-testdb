import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTaskProviderNew.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pendingTasksProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activities_custom_tab_care_web.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/activityLogs/activities_new_structure/activities_new_structure_dashboard.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/PendingTasksForCustomerCare/pendingTasksHomeFor_CustomerCare.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/pendingTaskNewSctructure/pending_tasks_new_dashboard.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/active_customers_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/callLoggs/call_loggs.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/service_agremen_screen.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/showDialogs/addNewCustomer.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Providers/ServiceAgrementProvider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/add_customer.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';

class NavigationItem {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool showBadge;
  final int? badgeCount;
  final String? badgeText;

  NavigationItem({
    required this.label,
    required this.icon,
    required this.onTap,
    this.showBadge = false,
    this.badgeCount,
    this.badgeText,
  });
}

class ReusableNavigationBar extends StatelessWidget {
  final Color backgroundColor;
  final Color selectedItemColor;
  final Color unselectedItemColor;
  final Color textColor;
  final String? brandName;
  final TextStyle? brandTextStyle;
  final String? selectedPage;
  final List<NavigationItem> navigationItems;
  final EdgeInsetsGeometry? padding;
  final double? height;
  final DecorationImage? backgroundImage;

  const ReusableNavigationBar({
    super.key,
    required this.backgroundColor,
    this.selectedItemColor = Colors.white,
    this.unselectedItemColor = Colors.white70,
    this.textColor = Colors.white,
    this.brandName = "Rivière",
    this.brandTextStyle,
    this.selectedPage,
    required this.navigationItems,
    this.padding,
    this.height,
    this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      width: width,
      height: this.height ?? height / 12,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        image: backgroundImage,
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Row(
          children: [
            // Brand Section
            if (brandName != null)
              Text(
                brandName!,
                style: brandTextStyle ?? TextStyle(
                  color: textColor,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'serif',
                ),
              ),
            if (brandName != null) SizedBox(width: 40),
            
            // Navigation Items
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: navigationItems.map((item) {
                  final isSelected = selectedPage == item.label;
                  final itemColor = isSelected ? selectedItemColor : unselectedItemColor;
                  
                  return InkWell(
                    onTap: item.onTap,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          item.icon,
                          color: itemColor,
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Text(
                          item.label,
                          style: TextStyle(
                            color: itemColor,
                            fontSize: 16,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                          ),
                        ),
                        if (item.showBadge && (item.badgeCount != null || item.badgeText != null))
                          Container(
                            margin: EdgeInsets.only(left: 8),
                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              item.badgeText ?? '${item.badgeCount}',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Predefined navigation items factory for Customer Care
class CustomerCareNavigationItems {
  static List<NavigationItem> getDefaultItems(BuildContext context) {
    return [
      NavigationItem(
        label: "Activities",
        icon: Icons.description_outlined,
        onTap: () async {
          final carePro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
          carePro.fetchActivityRegions();
          carePro.fetchInitalActivities("PHONEORDER");
          carePro.fetchTicketCounts();
          carePro.fetchAllActivitiesTicketRaisedCount();
          carePro.fetchAgentsData("", context);
          carePro.selectedTabIndex = 0;
          carePro.isActivityFilterActive = false;
          callNext(const ActivitiesCustomTabCareWeb(), context);
        },
      ),
      NavigationItem(
        label: "Pending Task",
        icon: Icons.assignment_outlined,
        onTap: () async {
          final mainPro = Provider.of<MainProvider>(context, listen: false);
          final pendingTaskPro = Provider.of<PendingTasksProvider>(context, listen: false);
          mainPro.setSelectedCategory('Call Back');
          await pendingTaskPro.getPendingTasksHeaderCount();
          pendingTaskPro.fetchInitalPendingTasks("CALL_BACK", context);
          mainPro.setSecondFilter("Tickets Raised", 0);
          pendingTaskPro.setCallBackAsselectedCallTypeNotifier();
          mainPro.selectFirstIndex(0, "Call Back");
          pendingTaskPro.isPendingTskFilterActive = false;
          callNext(const PendingTasksHomeForCustomerCare(), context);
        },
        showBadge: true,
        badgeCount: Provider.of<PendingTasksProvider>(context, listen: true).totalallCount,
      ),
      NavigationItem(
        label: "Chats",
        icon: Icons.chat_bubble_outline,
        onTap: () {
          // Add chat navigation logic here
        },
      ),
      NavigationItem(
        label: "Customers",
        icon: Icons.people_outline,
        onTap: () {
          final val = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
          val.resetFilters();
          val.clearDateFilters();
          val.resetActiveCusFilter();
          val.refreshCustomers();
          val.isActiveCustomerFilterBool = false;
          callNext(ActiveCustomersScreen(), context);
        },
      ),
      NavigationItem(
        label: "Add Customer",
        icon: Icons.person_add_outlined,
        onTap: () async {
          final carePro = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
          final salesProvider = Provider.of<SalesExecutiveProvider>(context, listen: false);
          await carePro.getRegionsForAddNewCustomer();
          if (carePro.regionList.isNotEmpty) {
            salesProvider.fetchPetBottlesAndAccessories(carePro.regionList[0].regionName);
            carePro.getCoupenProducts(carePro.regionList[0].regionName);
          }
          final mobPro = Provider.of<MobileNumberProvider>(context, listen: false);
          final adminPro = Provider.of<AdminProvider>(context, listen: false);
          mobPro.clearAll();
          carePro.fetchAllProducts();
          carePro.fetchCoupons();
          carePro.changeTab(0);
          carePro.cleardata();
          carePro.jobrollSelectionFalse();
          carePro.fetchRoutes(context, carePro.regionList.first.regionName);
          carePro.fetchFiveGallonBottlePrice(carePro.regionList.first.regionName);
          carePro.fetchBottlePriceCalculation("0");
          carePro.fetchJobRolesForNewConnection();
          adminPro.getSuppliers();
          mobPro.setIsPrimaryWhatsapp(false);
          carePro.getCoupenProducts(carePro.regionList.first.regionName);
          callNext(const AddNewCustomerScreen(), context);
        },
      ),
      NavigationItem(
        label: "Agreements",
        icon: Icons.description_outlined,
        onTap: () async {
          final servicePro = Provider.of<ServiceAgreementProvider>(context, listen: false);
          servicePro.resetPendingFilters();
          servicePro.fetchActivityRegions();
          servicePro.initializeTabOptions(context, 'home');
          servicePro.fetchCountOfTotalAgreements("NEW", 'home', context);
          servicePro.fetchInitalPendingTasks("NEW", 'home', context);
          servicePro.isAgreementFilterBool = false;
          callNext(const ServiceAgremenScreen(fromWhere: 'home'), context);
        },
      ),
      NavigationItem(
        label: "Call Logs",
        icon: Icons.phone_outlined,
        onTap: () {
          callNext(CallLoggs(fromWhere: 'home'), context);
        },
      ),
    ];
  }
}
