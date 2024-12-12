
import '../../../../../Constants/myColors.dart';
import 'package:flutter/material.dart';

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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border:Border.all(
          color: const Color(0xFFE6E6E6),
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(10.91),
        color: Colors.white,
      ),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: categories.asMap().entries.map((entry) {
          int index = entry.key;
          String category = entry.value;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5), // Adds spacing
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
            ),
          );
        }).toList(),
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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : unselectedColor,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}

class CustomCustomerTabBar2 extends StatelessWidget {
  final String firstTabTitle;
  final String secondTabTitle;
  final bool isFirstTabSelected;
  final bool isSecondTabSelected;
  final VoidCallback onFirstTabTap;
  final VoidCallback onSecondTabTap;
  final Color selectedColor;
  final Color unselectedColor;

  const CustomCustomerTabBar2({
    super.key,
    required this.firstTabTitle,
    required this.secondTabTitle,
    required this.isFirstTabSelected,
    required this.isSecondTabSelected,
    required this.onFirstTabTap,
    required this.onSecondTabTap,
    this.selectedColor = blue3F9D,
    this.unselectedColor = greyF3F3,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // First tab container
        Flexible(
          child: GestureDetector(
            onTap: onFirstTabTap,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isFirstTabSelected ? selectedColor : unselectedColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  firstTabTitle,
                  style: TextStyle(
                    color: isFirstTabSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
        // Space between the two containers
        const SizedBox(width: 10), // Adjust width as needed
        // Second tab container
        Flexible(
          child: GestureDetector(
            onTap: onSecondTabTap,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSecondTabSelected ? selectedColor : unselectedColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  secondTabTitle,
                  style: TextStyle(
                    color: isSecondTabSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CategoryTab2 extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final Color selectedColor;
  final Color unselectedColor;

  const CategoryTab2({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    required this.selectedColor,
    required this.unselectedColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : unselectedColor,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

