import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/homeScreen.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/DashboardScreen/widgets/amountCard.dart';

class SaleAmountCards extends StatelessWidget {
  const SaleAmountCards({super.key});

  @override
  Widget build(BuildContext context) {
    final filterProvider = Provider.of<DashboardScreenController>(context);
    return filterProvider.selectedCity == 'All'
        ? GridView(
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5, mainAxisExtent: 85, crossAxisSpacing: 16),
            children: [
              AmountCard(title: 'Abu Dhabi', amount: 'AED 20,000'),
              AmountCard(title: 'Dubai', amount: 'AED 20,000'),
              AmountCard(title: 'Sharjah', amount: 'AED 20,000'),
              AmountCard(title: 'Ajman', amount: 'AED 20,000'),
              AmountCard(title: 'Al Ain', amount: 'AED 20,000'),
            ],
          )
        : SizedBox();
  }
}