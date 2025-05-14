import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/serviceRequestTabbar.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/PendingServiceRequestList.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/ApprovedServiceRequestList.dart';

class Servicerequestlistscreen extends StatelessWidget {
  final String addedById;
  final String addedbyName;
  final String addedbyPhone;

  const Servicerequestlistscreen({
    super.key,
    required this.addedById,
    required this.addedbyName,
    required this.addedbyPhone,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: const Appbar_Widget(
        title: "Assigned Task",
        height: 66,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Servicerequesttabbar(
                onCategorySelected: (category) {
                  Provider.of<Servicerequestcontrollers>(context, listen: false)
                      .setCategory(category);
                },
              ),
              sizedBoxHT10,
              Consumer<Servicerequestcontrollers>(
                builder: (context, controller, child) {
                  return getContentForSelectedCategory(controller.selectedCategory);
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
        return Pendingservicerequestlist(
          addedByName: addedbyName,
          addedByPhone: addedbyPhone,
          addedById: addedById,
        );
      case "Completed":
        return Approvedservicerequestlist(
          addedByName: addedbyName,
          addedByPhone: addedbyPhone,
          addedById: addedById,
        );
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}