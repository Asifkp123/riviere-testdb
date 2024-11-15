import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';

class CustomTabBar extends StatefulWidget {
  final Function(String) onCategorySelected;

  const CustomTabBar({super.key, required this.onCategorySelected});

  @override
  _CustomTabBarState createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  String selectedCategory = "Pending";
  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
      // height: 45,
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
              // height: 27,
              text: "Pending",
              fontSize: font14,
              fontweight: FontWeight.w400,
              text1: '',
              onPressed: () => selectCategory("Pending"),
              backgroundColor: selectedCategory == "Pending"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Pending" ? Colors.white : Colors.black,
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: BasicButton_Widget(
              text: "Completed",
              text1: '',
              // height: 27,
              onPressed: () => selectCategory("Completed"),
              backgroundColor: selectedCategory == "Completed"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Completed" ? Colors.white : Colors.black,
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: BasicButton_Widget(
              // height: 27,
              text: "Cancelled",
              text1: '',
              onPressed: () => selectCategory("Cancelled"),
              backgroundColor: selectedCategory == "Cancelled"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Cancelled" ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
