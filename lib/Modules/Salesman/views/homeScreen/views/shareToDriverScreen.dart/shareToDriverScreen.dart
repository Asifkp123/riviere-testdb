import 'package:flutter/material.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

class ShareToDriverScreen extends StatelessWidget {
  const ShareToDriverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Appbar_Widget(
          title: "Share Delivery", onBackPressed: () {}, height: 66),
      body: ListView(
        children: [
          DeliveryInfoCardWidgets(
            showFloorToggleButton: true,
            showDeliveryButton: true,
            bottleCount: '100',
            locationName: '109 A - SHADIYA STC BUILDING',
          ),
        ],
      ),
    );
  }
}
