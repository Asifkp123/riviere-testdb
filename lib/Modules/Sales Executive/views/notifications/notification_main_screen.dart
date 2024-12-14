import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/widgets/notificationCompletedOrderList.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/widgets/notificationPendingOrderList.dart';
import 'package:riviere/Modules/Salesman/views/notificationScreen.dart/widgets/notificationTabBar.dart';

import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../SalesManager/controllers/notificationScreenController.dart';
import 'notification_completed_for_executive.dart';
import 'notification_pending_for_executive.dart';

class NotificationforSalesExecutive extends StatelessWidget {
  const NotificationforSalesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: const Appbar_Widget(
        title: "Notification",
        height: 66,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<NotificationScreenController>(
                builder: (context, controller, child) {
                  return NotificationTabBar(
                    onCategorySelected: (category) {
                      controller.setCategory(category);
                    },
                  );
                },
              ),
              sizedBoxHT10,
              Consumer<NotificationScreenController>(
                builder: (context, controller, child) {
                  return getContentForSelectedCategory(
                      controller.selectedCategory);
                },
              ),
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
