import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'package:riviere/Widgets/containerWidgets/homeContainer_Widget.dart';

import '../../../../Admin(web)/views/addRegionScreen/addRegionScreen.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';

class OrderCardList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  OrderCardList({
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
        return  InkWell(
            onTap: () {
              // callNext(AddRegionScreen(),context);
            },
            child:  PendingOrderDetailCard(isFromSalesmanRoute: true, items: EnquiryModel.dummy(),addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,from: '',));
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
        return   CancelOrderDetailCard(isFromSalesmanRoute: true,addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,);
      },
    );
  }
}
