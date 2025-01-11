import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class CustomTabBarForBM extends StatelessWidget {
  final List<String> tabs;
  final Function(String) onTabChanged;
  final String initialTab;

  const CustomTabBarForBM({
    super.key,
    required this.tabs,
    required this.onTabChanged,
    this.initialTab = 'All',
  });

  BoxDecoration _buildContainerDecoration(
      {required BuildContext context, required bool isSelected}) {
    return BoxDecoration(
      color: isSelected ? blue3F9D : whiteFFFF,
      border: Border.all(color: isSelected ? blue3F9D : grey9B9B),
      borderRadius: BorderRadius.circular(30),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          offset: const Offset(0, 1),
          blurRadius: 3,
          spreadRadius: -0.25,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardScreenControllerForGM>(
      builder: (context, tabProvider, child) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: tabs.map((tab) {
              bool isSelected = tabProvider.selectedTab == tab;
              return GestureDetector(
                onTap: () {
                  tabProvider.selectTab(tab);

                  onTabChanged(tab);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: _buildContainerDecoration(
                      context: context, isSelected: isSelected),
                  child: Text_Widget(
                    text: tab,
                    fontSize: font14,
                    fontweight: wt400,
                    color: isSelected ? whiteFFFF : black0000,
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
