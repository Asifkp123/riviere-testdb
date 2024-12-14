import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/serviceTech_Alertwidget_Screen.dart';

class ScanQrScreen extends StatelessWidget {
  const ScanQrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    Future.delayed(const Duration(seconds: 2), () {
      alertScanQr(context);
    });
    return Scaffold(
      backgroundColor: whiteFFFF,
        appBar: Appbar_Widget(
          title: "Service  Details",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(mainAxisAlignment: MainAxisAlignment.start,
            children: [
             Container(
               height: height/2,
               decoration: BoxDecoration(
                 image: DecorationImage(image: AssetImage("assets/images/qrImage.png",),scale: 1),
                 borderRadius: BorderRadius.circular(15)
               ),
             )
            ],
          ),
        ));
  }
}
