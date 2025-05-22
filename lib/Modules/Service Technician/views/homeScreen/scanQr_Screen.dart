import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/serviceTech_Alertwidget_Screen.dart';
import 'package:riviere/Modules/Salesman/models/serviceRequestSalesman.dart';

class ScanQrScreen extends StatelessWidget {
 final ServiceRequestSalesMan request;
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;

   ScanQrScreen({super.key,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto,required this.request});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    Future.delayed(const Duration(seconds: 2), () {
      alertScanQr(context, userId,
         userName,
         userPhone,
         userRouteNumber,
         userRegionId,
         userRegion,
         userDesignation,userPhoto,request);
    });
    return Scaffold(
      backgroundColor: whiteFFFF,
        appBar: Appbar_Widget(
          title: "Scan QR",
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
                 image: DecorationImage(image: AssetImage("assets/gif/scan_qr.gif",),scale: 1),
                 borderRadius: BorderRadius.circular(15)
               ),
             )
            ],
          ),
        ));
  }
}
