import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Import your provider
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/compactModeDeliveryCardList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModePendingDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/modeSection.dart';
import 'package:riviere/Widgets/PhoneOrdersHeaderSection_Widgets.dart';
import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Salesmanhomescreencontroller>(context);

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14.55),
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 15),
              decoration: BoxDecoration(
                  color: whiteFFFF, borderRadius: BorderRadius.circular(20)),
              child: const HorizontalCalendar(),
            ),
            sizedBoxHT10,
            Modesection(onModeSelected: provider.selectMode),
            sizedBoxHT10,
            CustomTabBar(onCategorySelected: provider.selectCategory),
            sizedBoxHT10,
            const SearchBar_Widget(),
            const PhoneordersheadersectionWidgets(),
            sizedBoxHT10,
            getContentForSelectedCategory(provider),
          ],
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(Salesmanhomescreencontroller provider) {
    if (provider.selectedMode == "Compact") {
      return const CompactModeDeliveryCardList();
    }

    switch (provider.selectedCategory) {
      case "Pending":
        return const ExpandedModePendingDeliveryList();
      case "Completed":
        return const ExpandedModePendingDeliveryList();
      case "Cancelled":
        return const ExpandedModePendingDeliveryList();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}
