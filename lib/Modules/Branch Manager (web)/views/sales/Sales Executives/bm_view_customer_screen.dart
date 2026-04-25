import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/allCustomers_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reportSalesReport_Screen.dart';

import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../Sales Executive/customerNotReachable_Screen.dart';
import '../../../../Sales Executive/customerRefused_Screen.dart';


class BmViewCustomerScreen extends StatelessWidget {
  final String userId, userName, userPhone, region, regionId;

  const BmViewCustomerScreen({
    super.key,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    final isTablet = size.width > 600 && size.width <= 1024;
    final isDesktop = size.width > 1024;

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Sticky Header with Tabs
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabHeaderDelegate(
                minHeight: isWeb ? 80 : 70,
                maxHeight: isWeb ? 80 : 70,
                child: _buildTabBar(context, size, isWeb, isTablet, isDesktop),
              ),
            ),

            // Content
            SliverToBoxAdapter(
              child: _buildContent(context, isWeb, isTablet, isDesktop),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar(BuildContext context, Size size, bool isWeb, bool isTablet, bool isDesktop) {
    return Consumer3<MainProvider, SalesExecutiveProvider, SalesExecutiveHomeScreenProvider>(
      builder: (context, mainPro, salesExPro, salesExHomePro, child) {
        final tabs = _getTabs();

        return Container(
          color: whiteF7F7,
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 32 : (isTablet ? 24 : 16),
            vertical: 12,
          ),
          child: Center(
            child: Container(
              constraints: BoxConstraints(maxWidth: isDesktop ? 1200 : double.infinity),
              child: Row(
                children: [
                  // 👈 Back Arrow
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black87),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  const SizedBox(width: 12),

                  // 👇 Tabs area (use Expanded so tabs take remaining width)
                  Expanded(
                    child: isWeb
                        ? _buildWebTabs(context, mainPro, salesExPro, tabs, isDesktop, isTablet)
                        : _buildMobileTabs(context, mainPro, salesExPro, tabs, size),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildWebTabs(
      BuildContext context,
      MainProvider mainPro,
      SalesExecutiveProvider salesExPro,
      List<Map<String, dynamic>> tabs,
      bool isDesktop,
      bool isTablet,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: tabs.map((tab) {
          final isSelected = mainPro.currentCustomersScreenTabItem == tab['key'];
          return Flexible(
            child: _buildTabButton(
              context: context,
              tab: tab,
              isSelected: isSelected,
              mainPro: mainPro,
              salesExPro: salesExPro,
              isWeb: true,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMobileTabs(
      BuildContext context,
      MainProvider mainPro,
      SalesExecutiveProvider salesExPro,
      List<Map<String, dynamic>> tabs,
      Size size,
      ) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(8),
        itemCount: tabs.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final tab = tabs[index];
          final isSelected = mainPro.currentCustomersScreenTabItem == tab['key'];
          return _buildTabButton(
            context: context,
            tab: tab,
            isSelected: isSelected,
            mainPro: mainPro,
            salesExPro: salesExPro,
            isWeb: false,
          );
        },
      ),
    );
  }

  Widget _buildTabButton({
    required BuildContext context,
    required Map<String, dynamic> tab,
    required bool isSelected,
    required MainProvider mainPro,
    required SalesExecutiveProvider salesExPro,
    required bool isWeb,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: EdgeInsets.symmetric(horizontal: isWeb ? 4 : 0),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _onTabPressed(context, tab, mainPro, salesExPro),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: isWeb ? 24 : 16,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: isSelected ? blue3F9D : greyF4F5,
              borderRadius: BorderRadius.circular(12),
              boxShadow: isSelected
                  ? [
                BoxShadow(
                  color: blue3F9D.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
                  : [],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  tab['icon'],
                  width: 20,
                  height: 20,
                  color: isSelected ? whiteFFFF : blue3F9D,
                ),
                const SizedBox(width: 8),
                Text(
                  tab['label'],
                  style: TextStyle(
                    fontSize: isWeb ? 14 : 12,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? whiteFFFF : blue3F9D,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, bool isWeb, bool isTablet, bool isDesktop) {
    return Consumer<MainProvider>(
      builder: (context, mainPro, child) {
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 32 : (isTablet ? 24 : 0),
          ),
          child: Center(
            child: Container(
              constraints: BoxConstraints(maxWidth: isDesktop ? 1200 : double.infinity),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeInOut,
                switchOutCurve: Curves.easeInOut,
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.02, 0),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: _getSelectedScreen(mainPro.currentCustomersScreenTabItem),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _getSelectedScreen(String currentTab) {
    switch (currentTab) {
      case 'Customers':
        return AllCustomersScreen(
          key: const ValueKey('customers'),
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          region: region,
          regionId: regionId,fromWhere: 'BRANCH_MANAGER',
        );
      case 'My Referrals':
        return CustomerReferral_Screen(
          key: const ValueKey('referrals'),
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          region: region,
          regionId: regionId,fromWhere: 'BRANCH_MANAGER',
        );
      case 'Inactive':
        return CustomerInactive_Screen(
          key: const ValueKey('inactive'),
          userId: userId,
          region: region,
          regionId: regionId,
        );
      default:
        return SizedBox();
    }
  }

  List<Map<String, dynamic>> _getTabs() {
    return [
      {
        'key': 'Customers',
        'label': 'All Customers',
        'icon': 'assets/icons/customers_Icon.png',
      },
      {
        'key': 'My Referrals',
        'label': 'My Referrals',
        'icon': 'assets/refferal.png',
      },
      {
        'key': 'Inactive',
        'label': 'Inactive',
        'icon': 'assets/icons/inactive.png',
      },
    ];
  }

  void _onTabPressed(
      BuildContext context,
      Map<String, dynamic> tab,
      MainProvider mainPro,
      SalesExecutiveProvider salesExPro,
      ) {
    salesExPro.clearCustomerSearch();
    mainPro.updateCustomersScreenTab(tab['key']);

    if (tab['key'] != 'Customers') {
      final day = DateTime.now();
      final firstDate = DateTime(day.year, day.month, day.day);
      final endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

      salesExPro.clearCalenderVariables();

      final type = tab['key'] == 'My Referrals' ? 'Referral' : 'INACTIVE';
      salesExPro.fetchCustomers(
        firstDate,
        endDate,
        type,
        userId,
        salesExPro.homeSelectedRoute,
        regionId,
      );
    }
  }
}

// Custom Delegate for Sticky Header
class _TabHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double minHeight;
  final double maxHeight;
  final Widget child;

  _TabHeaderDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => maxHeight;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_TabHeaderDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
