import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../../Constants/fontWeights.dart';

class AlertBoxOrderCancellationForDriver extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   AlertBoxOrderCancellationForDriver({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    Future.delayed(const Duration(seconds: 3), () async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? driverRouteId = prefs.getString('driverrouteId') ?? '';
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => NavBarScreen_Driver(userName: addedByName,userId: addedById,userPhone: addedByPhone, userRouteNumber: '', userRegionId: '', userRegion: '', userDesignation: '', userRouteId:driverRouteId,),
          ));
    });

    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Container(
        width: width * 0.88,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: Image.asset(
                "assets/images/Right gif.gif",
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
            ),
            sizedBoxHT10,
            Text_Widget(
              text: 'Order Cancellation Successful',
              fontSize: 13,
              fontweight: wt500,
              color: black0000,
            ),
            sizedBoxHT10,
            const FittedBox(
              fit: BoxFit.fill,
              child: Text(
                'Your Order Cancellation Has Been Processed Successfully',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                ),
                overflow: TextOverflow.visible,
                softWrap: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
