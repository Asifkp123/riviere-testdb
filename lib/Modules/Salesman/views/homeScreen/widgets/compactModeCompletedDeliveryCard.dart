import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';

class CompactModeCompletedDeliveryCardList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   CompactModeCompletedDeliveryCardList({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) =>  DeliveryInfoCardWidgetsComplete(
              showFloorToggleButton: true,
              showDeliveryButton: true,
              bottleCount: '100',
              locationName: '109 A - SHADIYA STC BUILDING',
          addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
            ),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
