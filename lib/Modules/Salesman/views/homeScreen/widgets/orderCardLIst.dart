import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'package:riviere/Widgets/containerWidgets/homeContainer_Widget.dart';

import '../../../../Admin(web)/views/addRegionScreen/addRegionScreen.dart';
import '../../../../Branch Manager (web)/views/sales/Sales Men/bmPendingOrderDetailCard.dart' hide CompleteOrderDetailCard, CancelOrderDetailCard;
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../SalesManager/modelsScreen/percentage_Model.dart';

class OrderCardList extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final List<CustomerModel> orders; // Add orders parameter

  const OrderCardList({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.orders,
  });

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return const Center(child: Text("No orders found"));
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => sizedBoxHT10,
      itemCount: orders.length, // Use dynamic length
      itemBuilder: (context, index) {
        final order = orders[index];
        return InkWell(
          onTap: () {
            // Navigate to a details screen if needed
            // callNext(AddRegionScreen(order: order), context);
          },
          child: PendingOrderDetailCardAdmin(
            isFromSalesmanRoute: true,
            items: order, // Pass the actual order
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName,
            from: '', userJobRole: '',

          ),
        );
      },
    );
  }
}

// For Complete
class OrderCardList_Complete extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  OrderCardList_Complete({
    super.key,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });
  var lenght = 2;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => sizedBoxHT10,
      itemCount: lenght,
      itemBuilder: (context, index) {
        return   CompleteOrderDetailCard(isFromSalesmanRoute: true,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,);
      },
    );
  }
}

// For cancel
class OrderCardList_Cancel extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  OrderCardList_Cancel({
    super.key,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });
  var lenght = 2;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => sizedBoxHT10,
      itemCount: lenght,
      itemBuilder: (context, index) {
        return   CancelOrderDetailCard(isFromSalesmanRoute: true,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,

        );
      },
    );
  }
}

class OrderCardListAdmin extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final List<CustomerModel> orders; // Add orders parameter

  OrderCardListAdmin({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.orders,
  });

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return const Center(child: Text("No orders found"));
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => sizedBoxHT10,
      itemCount: orders.length, // Use dynamic length
      itemBuilder: (context, index) {
        final order = orders[index];
        return InkWell(
          onTap: () {
            // Navigate to a details screen if needed
            // callNext(AddRegionScreen(order: order), context);
          },
          child: PendingOrderDetailCardAdmin(
            isFromSalesmanRoute: true,
            items: order, // Pass the actual order
            addedByPhone: addedByPhone,
            addedById: addedById,
            addedByName: addedByName,
            from: '', userJobRole: '',
          ),
        );
      },
    );
  }
}
