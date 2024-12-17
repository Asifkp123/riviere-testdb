import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class DashboardScreen extends StatelessWidget {
  final List<Widget> sections = [
    Center(child: Text('Dashboard', style: TextStyle(fontSize: 24))),
    Center(
        child: Text('Head Cashiers Section', style: TextStyle(fontSize: 24))),
    Center(child: Text('Routs Section', style: TextStyle(fontSize: 24))),
    Center(
        child:
            Text('Settlement Report Section', style: TextStyle(fontSize: 24))),
    Center(
        child:
            Text('Credit Settlement Section', style: TextStyle(fontSize: 24))),
    Center(
        child: Text('Corporate Customers Section',
            style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenController>(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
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
            Spacer(),
            Container(
              width: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(30.0),
                ),
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: Offset(0, 1), // changes position of shadow
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: grey5454),
                    borderRadius: BorderRadius.all(
                      Radius.circular(30.0),
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: grey5454),
                    borderRadius: BorderRadius.all(
                      Radius.circular(30.0),
                    ),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: grey5454),
                    borderRadius: BorderRadius.all(
                      Radius.circular(30.0),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(30.0)),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      body: Column(
        children: [
          Row(
            children: [
              // Sidebar
              Sidebar(),

              // Main Content
              Expanded(
                child: sections[sidebarProvider.selectedIndex],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Sidebar Widget
class Sidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final sidebarProvider = Provider.of<DashboardScreenController>(context);

    return Container(
      width: 250,
      color: Colors.white,
      child: Column(
        children: [
          SidebarItem(
            icon: Icons.dashboard,
            label: 'Dashboard',
            selected: sidebarProvider.selectedIndex == 0,
            onTap: () => sidebarProvider.setSelectedIndex(0),
          ),
          SidebarItem(
            icon: Icons.person,
            label: 'Head Cashiers',
            selected: sidebarProvider.selectedIndex == 1,
            onTap: () => sidebarProvider.setSelectedIndex(1),
          ),
          SidebarItem(
            icon: Icons.trending_up,
            label: 'Routs',
            selected: sidebarProvider.selectedIndex == 2,
            onTap: () => sidebarProvider.setSelectedIndex(2),
          ),
          SidebarItem(
            icon: Icons.receipt,
            label: 'Settlement Report',
            selected: sidebarProvider.selectedIndex == 3,
            onTap: () => sidebarProvider.setSelectedIndex(3),
          ),
          SidebarItem(
            icon: Icons.credit_card,
            label: 'Credit Settlement',
            selected: sidebarProvider.selectedIndex == 4,
            onTap: () => sidebarProvider.setSelectedIndex(4),
          ),
          SidebarItem(
            icon: Icons.business,
            label: 'Corporate Customers',
            selected: sidebarProvider.selectedIndex == 5,
            onTap: () => sidebarProvider.setSelectedIndex(5),
          ),
        ],
      ),
    );
  }
}

// Sidebar Item Widget
class SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  SidebarItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 200, padding: EdgeInsets.symmetric(vertical: 5),
        margin: EdgeInsets.symmetric(
            vertical: 10, horizontal: 20), // Add spacing between items
        decoration: BoxDecoration(
          color: selected
              ? Color(0xFF2C4BA6)
              : Colors.transparent, // Background color
          borderRadius: selected
              ? BorderRadius.only(
                  topRight: Radius.circular(30),
                  bottomRight: Radius.circular(30))
              : BorderRadius.zero,
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: selected ? Colors.white : Colors.black87, // Icon color
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                color: selected ? Colors.white : Colors.black87, // Text color
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Filter Buttons Widget
class FilterButtons extends StatelessWidget {
  final List<String> cities = [
    'All',
    'Abu Dhabi',
    'Dubai',
    'Sharjah',
    'Ajman',
    'Al Ain'
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: cities.map((city) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: ChoiceChip(
            label: Text(city),
            selected: city == 'All',
            onSelected: (bool selected) {},
            selectedColor: Colors.blue.shade100,
          ),
        );
      }).toList(),
    );
  }
}

// Sale Amount Cards Widget
class SaleAmountCards extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 3,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 3,
      children: [
        AmountCard(title: 'Abu Dhabi', amount: 'AED 20,000'),
        AmountCard(title: 'Dubai', amount: 'AED 20,000'),
        AmountCard(title: 'Sharjah', amount: 'AED 20,000'),
        AmountCard(title: 'Ajman', amount: 'AED 20,000'),
        AmountCard(title: 'Al Ain', amount: 'AED 20,000'),
      ],
    );
  }
}

// Amount Card Widget
class AmountCard extends StatelessWidget {
  final String title;
  final String amount;

  AmountCard({required this.title, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [BoxShadow(blurRadius: 3, color: Colors.black12)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 14, color: Colors.grey)),
          Spacer(),
          Text(amount,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// Stats Grid Widget
class StatsGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 3,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 2,
      children: [
        StatCard(
            title: 'Total Sales Amount',
            value: '13,360 AED',
            color: Colors.blue),
        StatCard(
            title: 'Total Received Amount',
            value: '10,460 AED',
            color: Colors.green),
        StatCard(title: 'Sales By Cash', count: '562', amount: '4513 AED'),
        StatCard(
            title: 'Sales By Offline Coupon', count: '265', amount: '4526 AED'),
        StatCard(
            title: 'Sales By Online Coupon', count: '659', amount: '48512 AED'),
        StatCard(title: 'Sales By Card', count: '236', amount: '2562 AED'),
        StatCard(
            title: 'Penalty',
            count: '452',
            amount: '45253 AED',
            color: Colors.red),
        StatCard(title: 'Company Adjustment', count: '325', amount: '170 AED'),
        StatCard(title: 'Sales By Credit', count: '362', amount: '12354 AED'),
        StatCard(
            title: 'Corporate Customers', count: '20', amount: '280 Bottles'),
        StatCard(title: 'Maintenance Charge', count: '10', amount: '170 AED'),
        StatCard(title: 'Coupon Book Sale', count: '60', amount: '1875 AED'),
      ],
    );
  }
}

// Stat Card Widget
class StatCard extends StatelessWidget {
  final String title;
  final String? count;
  final String? amount;
  final String value;
  final Color? color;

  StatCard({
    required this.title,
    this.count,
    this.amount,
    this.value = '',
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color?.withOpacity(0.1) ?? Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          Spacer(),
          if (value.isNotEmpty)
            Text(value,
                style: TextStyle(fontSize: 16, color: color ?? Colors.black)),
          if (count != null && amount != null)
            Row(
              children: [
                Text('$count Count',
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
                Spacer(),
                Text(amount!,
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              ],
            ),
        ],
      ),
    );
  }
}
