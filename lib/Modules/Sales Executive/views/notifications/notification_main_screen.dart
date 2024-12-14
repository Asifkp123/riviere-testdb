import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../Salesman/views/notificationScreen.dart/widgets/notificationTabBar.dart';
import 'notification_completed_for_executive.dart';
import 'notification_pending_for_executive.dart';
import 'notification_tab_for_executive.dart';

class NotificationMainScreen extends StatefulWidget {
  const NotificationMainScreen({super.key});

  @override
  State<NotificationMainScreen> createState() => _NotificationMainScreenState();
}

class _NotificationMainScreenState extends State<NotificationMainScreen> {
  String selectedCategory = "Pending";

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: const Appbar_Widget(title: "Notification", height: 66,),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              NotificationTabForExecutive(onCategorySelected: onCategorySelected),
              sizedBoxHT10,
              getContentForSelectedCategory(selectedCategory),
            ],
          ),
        ),
      ),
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

