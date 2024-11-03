import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';

class CustomTabBar extends StatefulWidget {
  final Function(String) onCategorySelected; // Callback for category selection

  const CustomTabBar({Key? key, required this.onCategorySelected})
      : super(key: key);

  @override
  _CustomTabBarState createState() => _CustomTabBarState();
}

class _CustomTabBarState extends State<CustomTabBar> {
  String selectedCategory = "Pending"; // Default selected category

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category; // Update the selected category
    });
    widget.onCategorySelected(category); // Notify parent about selection
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          BasicButton_Widget(
            height: 27,
            text: "Pending",
            text1: '',
            onPressed: () => selectCategory("Pending"),
            backgroundColor: selectedCategory == "Pending"
                ? blue3F9D // Change to your desired selected background color
                : Color.fromRGBO(243, 243, 243, 1),
            textColor: selectedCategory == "Pending"
                ? Colors.white // Change to your desired selected text color
                : Colors.black, // Default text color
          ),
          BasicButton_Widget(
            text: "Completed",
            text1: '',
            height: 27,
            onPressed: () => selectCategory("Completed"),
            backgroundColor: selectedCategory == "Completed"
                ? blue3F9D // Change to your desired selected background color
                : Color.fromRGBO(243, 243, 243, 1),
            textColor: selectedCategory == "Completed"
                ? Colors.white // Change to your desired selected text color
                : Colors.black, // Default text color
          ),
          BasicButton_Widget(
            height: 27,
            text: "Cancelled",
            text1: '',
            onPressed: () => selectCategory("Cancelled"),
            backgroundColor: selectedCategory == "Cancelled"
                ? blue3F9D // Change to your desired selected background color
                : Color.fromRGBO(243, 243, 243, 1),
            textColor: selectedCategory == "Cancelled"
                ? Colors.white // Change to your desired selected text color
                : Colors.black, // Default text color
          ),
        ],
      ),
    );
  }
}
