import 'package:flutter/material.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import 'package:provider/provider.dart';

class CustomStoreOperatorTabBar extends StatelessWidget {
  final Function(String) onCategorySelected;


  const CustomStoreOperatorTabBar({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    return Consumer<MainProvider>(
      builder: (context, provider, child) {
        String selectedCategory = provider.selectedCategory;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(10.91),
              color: Colors.white,
            ),
            child: Row(
              children: [
                _buildTab(
                  title: "Inventory In",
                  isSelected: selectedCategory == "Inventory In",
                  onTap: () {
                    onCategorySelected("Inventory In");
                    provider.setCategory("Inventory In");
                    provider.setPageIndex(0);
                  },
                ),
                const SizedBox(width: 10),
                _buildTab(
                  title: "Inventory Out",
                  isSelected: selectedCategory == "Inventory Out",
                  onTap: () {
                    onCategorySelected("Inventory Out");
                    provider.setCategory("Inventory Out");
                    provider.setPageIndex(1);
                  },
                ),
                const SizedBox(width: 10),
                _buildTab(
                  title: "Warehouse",
                  isSelected: selectedCategory == "Warehouse",
                  onTap: () {
                    onCategorySelected("Warehouse");
                    provider.setCategory("Warehouse");
                    provider.setPageIndex(2);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTab({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? blue3F9D : greyF3F3,
          borderRadius: BorderRadius.circular(5),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
