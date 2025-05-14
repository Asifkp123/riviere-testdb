import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';

import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/ApprovedServiceRequestList.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/PendingServiceRequestList.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/serviceRequestTabbar.dart';

import '../../../../Widgets/appbarWidgets/appbar_Widget.dart'; // Assuming this exists


class Servicerequestlistscreen extends StatelessWidget {
  final String addedById;
  final String addedbyName;
  final String addedbyPhone;
  final String addedRoute;

  const Servicerequestlistscreen({
    super.key,
    required this.addedById,
    required this.addedbyName,
    required this.addedbyPhone,
    required this.addedRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: const Appbar_Widget(
        title: "Assigned Task",
        height: 66,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                children: [
                  Servicerequesttabbar(
                    onCategorySelected: (category) {
                      Provider.of<Servicerequestcontrollers>(context, listen: false)
                          .setCategory(category);
                    },
                  ),
                  sizedBoxHT10,
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Consumer<Servicerequestcontrollers>(
              builder: (context, controller, child) {
                return getContentForSelectedCategory(controller.selectedCategory);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return Pendingservicerequestlist(
          addedByName: addedbyName,
          addedByPhone: addedbyPhone,
          addedById: addedById,
          addedRoute: addedRoute,
        );
      case "Completed":
        return Approvedservicerequestlist(
          addedByName: addedbyName,
          addedByPhone: addedbyPhone,
          addedById: addedById,
          addedRoute: addedRoute,
        );
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}