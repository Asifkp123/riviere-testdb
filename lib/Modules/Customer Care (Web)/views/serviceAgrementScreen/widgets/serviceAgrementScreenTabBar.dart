import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Import Provider package

import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ServiceAgreementScreenTabBar extends StatelessWidget {
  final Function(String) onCategorySelected;
  final List<String> tabNames;

  // ["New", "Extra", "Return", "Lost", "Cancel"];

  ServiceAgreementScreenTabBar(
      {super.key, required this.onCategorySelected, required this.tabNames});

  @override
  Widget build(BuildContext context) {
    final categoryModel = Provider.of<HomeScreenProvider>(context);

    return Row(
      children: tabNames.map((tabName) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: InkWell(
              onTap: () {
                categoryModel.selectCategory(tabName);
                onCategorySelected(tabName);
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: Offset(0, 1),
                      ),
                    ],
                    color: categoryModel.selectedCategory == tabName
                        ? blue8ED0
                        : whiteFFFF,
                    borderRadius: BorderRadius.circular(16)),
                child: Center(
                  child: Text_Widget(
                    text: tabName,
                    fontSize: 14,
                    fontweight: wt600,
                    color: categoryModel.selectedCategory == tabName
                        ? Colors.white
                        : grey5454,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
