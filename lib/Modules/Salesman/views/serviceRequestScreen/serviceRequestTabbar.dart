import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';

class Servicerequesttabbar extends StatelessWidget {
  final Function(String) onCategorySelected;

  const Servicerequesttabbar({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    // Access the selected category from the provider
    final selectedCategory = Provider.of<Servicerequestcontrollers>(context).selectedCategory;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: BasicButton_Widget(
            radius: 7,
            height: 40,
            text: "Pending",
            text1: '',
            onPressed: () {
              Provider.of<Servicerequestcontrollers>(context, listen: false).setCategory("Pending");
              onCategorySelected("Pending");
            },
            backgroundColor: selectedCategory == "Pending" ? blue3F9D : whiteFFFF,
            textColor: selectedCategory == "Pending" ? Colors.white : Colors.black,
          ),
        ),
        sizedBoxWT10,
        Expanded(
          child: BasicButton_Widget(
            radius: 7,
            text: "Completed",
            text1: '',
            height: 40,
            onPressed: () {
              Provider.of<Servicerequestcontrollers>(context, listen: false).setCategory("Completed");
              onCategorySelected("Completed");
            },
            backgroundColor: selectedCategory == "Completed" ? blue3F9D : whiteFFFF,
            textColor: selectedCategory == "Completed" ? Colors.white : Colors.black,
          ),
        ),
      ],
    );
  }
}

class ReusableTabBar extends StatelessWidget {
  final String selectedCategory;
  final List<String> categories; // e.g. ["Pending", "Completed"]
  final void Function(String) onCategorySelected;

  const ReusableTabBar({
    super.key,
    required this.selectedCategory,
    required this.categories,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isWeb=width>600;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: categories.map((category) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: BasicButton_Widget(
              fontSize: isWeb?14:12,
              radius: 7,
              height: isWeb?50:40,
              text: category,
              text1: '',
              onPressed: () => onCategorySelected(category), // ✅ Only callback
              backgroundColor: selectedCategory == category
                  ? blue3F9D
                  : whiteFFFF,
              textColor: selectedCategory == category
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        );
      }).toList(),
    );
  }
}

