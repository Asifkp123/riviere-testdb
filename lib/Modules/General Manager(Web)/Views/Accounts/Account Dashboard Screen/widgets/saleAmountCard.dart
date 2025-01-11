import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/Accounts/DashboardScreen/widgets/amountCard.dart';


class SaleAmountCardsGM extends StatelessWidget {
  const SaleAmountCardsGM({super.key});

  @override
  Widget build(BuildContext context) {
    final filterProvider = Provider.of<DashboardScreenControllerForBM>(context);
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
