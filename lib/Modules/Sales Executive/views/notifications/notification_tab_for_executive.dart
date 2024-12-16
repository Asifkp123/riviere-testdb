import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/basicButton_Widget.dart';
import 'notification_completed_for_executive.dart';
import 'notification_pending_for_executive.dart';

class NotificationTabForExecutive extends StatefulWidget {
  final Function(String) onCategorySelected;
  const NotificationTabForExecutive({super.key,required this.onCategorySelected});

  @override
  State<NotificationTabForExecutive> createState() => _NotificationTabForExecutiveState();
}

class _NotificationTabForExecutiveState extends State<NotificationTabForExecutive> {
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

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return NotificationPendingForExecutive();
      case "Completed":
        return NotificationCompletedForExecutive();
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
  }
