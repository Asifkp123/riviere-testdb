import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';

class Categorysection extends StatefulWidget {
  const Categorysection({super.key});

  @override
  _CategorysectionState createState() => _CategorysectionState();
}

class _CategorysectionState extends State<Categorysection> {
  String selectedCategory = "Pending";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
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
                ? blue3F9D 
                : const Color.fromRGBO(243, 243, 243, 1),
            textColor: selectedCategory == "Pending"
                ? Colors.white 
                : Colors.black, 
          ),
          BasicButton_Widget(
            text: "Completed",
            text1: '',
            height: 27,
            onPressed: () => selectCategory("Completed"),
            backgroundColor: selectedCategory == "Completed"
                ? blue3F9D 
                : const Color.fromRGBO(243, 243, 243, 1),
            textColor: selectedCategory == "Completed"
                ? Colors.white 
                : Colors.black, 
          ),
          BasicButton_Widget(
            height: 27,
            text: "Cancelled",
            text1: '',
            onPressed: () => selectCategory("Cancelled"),
            backgroundColor: selectedCategory == "Cancelled"
                ? blue3F9D 
                : const Color.fromRGBO(243, 243, 243, 1),
            textColor: selectedCategory == "Cancelled"
                ? Colors.white 
                : Colors.black, 
          ),
        ],
      ),
    );
  }
}

