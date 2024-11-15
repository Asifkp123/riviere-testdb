import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/buttonWidgets/basicButton_Widget.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class CustomStoreOperatorTabBar extends StatelessWidget {
  final Function(String) onCategorySelected;

  const CustomStoreOperatorTabBar({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    return Consumer<MainProvider>(
      builder: (context, provider, child) {
        String selectedCategory = provider.selectedCategory;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(10.91),
            color: Colors.white,
          ),
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    onCategorySelected("Inventory In");
                    provider.setCategory("Inventory In");
                    provider.setPageIndex(0);
                    // Navigator.pushNamed(context, '/inventoryIn');
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: selectedCategory == "Inventory In"
                          ? blue3F9D
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      "Inventory In",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: selectedCategory == "Inventory In"
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    onCategorySelected("Inventory Out");
                    provider.setCategory("Inventory Out");
                    provider.setPageIndex(1);
                    // Navigator.pushNamed(context, '/inventoryOut');
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: selectedCategory == "Inventory Out"
                          ? blue3F9D
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      "Inventory Out",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: selectedCategory == "Inventory Out"
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    onCategorySelected("Warehouse");
                    provider.setCategory("Warehouse");
                    provider.setPageIndex(2);
                    // Navigator.pushNamed(context, '/warehouse');
                  },
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: selectedCategory == "Warehouse"
                          ? blue3F9D
                          : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      "Warehouse",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: selectedCategory == "Warehouse"
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}


