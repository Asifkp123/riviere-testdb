import 'package:flutter/material.dart';

import '../../../../../Constants/myColors.dart';

class CustomCustomerTabBar extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onTabIndexChanged;
  final Color selectedColor;
  final Color unselectedColor;

  const CustomCustomerTabBar({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onTabIndexChanged,
    this.selectedColor = blue3F9D,
    this.unselectedColor = greyF3F3,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 11),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFE6E6E6),
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(10.91),
        color: Colors.white,
      ),
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: categories.asMap().entries.map((entry) {
            int index = entry.key;
            String category = entry.value;

            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 7), // Adds spacing
              child: CategoryTab(
                title: category,
                isSelected: selectedCategory == category,
                selectedColor: selectedColor,
                unselectedColor: unselectedColor,
                onTap: () {
                  onCategorySelected(category);
                  onTabIndexChanged(index);
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class CategoryTab extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final Color selectedColor;
  final Color unselectedColor;

  const CategoryTab({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    required this.selectedColor,
    required this.unselectedColor,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isWeb=width>600;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : unselectedColor,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: isWeb?16:14,
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}

class CustomCustomerTabBarSm extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onTabIndexChanged;
  final Color selectedColor;
  final Color unselectedColor;

  const CustomCustomerTabBarSm({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onTabIndexChanged,
    this.selectedColor = blue3F9D,
    this.unselectedColor = greyF3F3,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 11),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFE6E6E6),
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(10.91),
        color: Colors.white,
      ),
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: categories.asMap().entries.map((entry) {
            int index = entry.key;
            String category = entry.value;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: CategoryTab(
                title: category,
                isSelected: selectedCategory == category,
                selectedColor: selectedColor,
                unselectedColor: unselectedColor,
                onTap: () {
                  onCategorySelected(category);
                  onTabIndexChanged(index);
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
