import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';

class NotificationTabBar extends StatefulWidget {
  final Function(String) onCategorySelected;

  const NotificationTabBar({super.key, required this.onCategorySelected});

  @override
  _NotificationTabBarState createState() => _NotificationTabBarState();
}

class _NotificationTabBarState extends State<NotificationTabBar> {
  String selectedCategory = "Pending";
  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    }
    );
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: BasicButton_Widget(
            radius: 7,
            height: 40,
            text: "Pending",
            text1: '',
            onPressed: () => selectCategory("Pending"),
            backgroundColor:
                selectedCategory == "Pending" ? blue3F9D : whiteFFFF,
            textColor:
                selectedCategory == "Pending" ? Colors.white : Colors.black,
          ),
        ),
        sizedBoxWT10,
        Expanded(
          child: BasicButton_Widget(
            radius: 7,
            text: "Completed",
            text1: '',
            height: 40,
            onPressed: () => selectCategory("Completed"),
            backgroundColor:
                selectedCategory == "Completed" ? blue3F9D : whiteFFFF,
            textColor:
                selectedCategory == "Completed" ? Colors.white : Colors.black,
          ),
        ),
      ],
    );
  }
}
