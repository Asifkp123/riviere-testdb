import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/buttonWidgets/basicButton_Widget.dart';

class CustomStoreOperatorTabBar extends StatefulWidget {
  final Function(String) onCategorySelected;

  const CustomStoreOperatorTabBar({super.key, required this.onCategorySelected});

  @override
  // ignore: library_private_types_in_public_api
  _CustomStoreOperatorTabBarState createState() => _CustomStoreOperatorTabBarState();
}

class _CustomStoreOperatorTabBarState extends State<CustomStoreOperatorTabBar> {
  String selectedCategory = "Inventory In";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      height: 55,
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            child: BasicButton_Widget(
              text: "Inventory In",
              text1: '',
              fontSize: font12,
              fontweight: FontWeight.w400,
              onPressed: () => selectCategory("Inventory In"),
              backgroundColor: selectedCategory == "Inventory In"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor: selectedCategory == "Inventory In" ? Colors.white : Colors.black,
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: BasicButton_Widget(
              text: "Inventory Out",
              text1: '',
              fontweight: FontWeight.w400,
              fontSize: font12,
              onPressed: () => selectCategory("Inventory Out"),
              backgroundColor: selectedCategory == "Inventory Out"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor: selectedCategory == "Inventory Out" ? Colors.white : Colors.black,
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: BasicButton_Widget(
              text: "Warehouse",
              text1: '',
              fontweight: FontWeight.w400,
              fontSize: font12,
              onPressed: () => selectCategory("Warehouse"),
              backgroundColor: selectedCategory == "Warehouse"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor: selectedCategory == "Warehouse" ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
