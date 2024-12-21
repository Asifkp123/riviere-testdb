import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';

import '../../Controllers/store_manager_web_controller.dart';

class CustomTabBarForSmWeb extends StatelessWidget {
  final Function(String) onCategorySelected;

  const CustomTabBarForSmWeb({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Consumer<StoreManagerWebController>(
      builder: (context, provider, child) {
        String selectedCategory = provider.selectedCategory;
        return Container(
          width: width,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            border: Border.all(color: whiteE6E6),
            borderRadius: BorderRadius.circular(10.91),
            color: Colors.white,
          ),
          child: Row(
            children: [
              Expanded(
                child: _buildTab(
                  title: "Inventory In",
                  isSelected: selectedCategory == "Inventory In",
                  onTap: () {
                    onCategorySelected("Inventory In");
                    provider.setCategory("Inventory In");
                    provider.setPageIndex(0);
                  },
                ),
              ),
              sizedBoxWT20,
              Expanded(
                child: _buildTab(
                  title: "Inventory Out",
                  isSelected: selectedCategory == "Inventory Out",
                  onTap: () {
                    onCategorySelected("Inventory Out");
                    provider.setCategory("Inventory Out");
                    provider.setPageIndex(1);
                  },
                ),
              ),
              sizedBoxWT20,
              Expanded(
                child: _buildTab(
                  title: "Warehouse",
                  isSelected: selectedCategory == "Warehouse",
                  onTap: () {
                    onCategorySelected("Warehouse");
                    provider.setCategory("Warehouse");
                    provider.setPageIndex(2);
                  },
                ),
              ),
            ],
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
          color: isSelected ? blue8ED0 : greyF3F3,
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