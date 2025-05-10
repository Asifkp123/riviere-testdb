import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/salesServiced_ServiceDetails_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';

class SalesPendingServiceDetailsInvoiceScreen extends StatelessWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;
   SalesPendingServiceDetailsInvoiceScreen({super.key,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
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
        child: Column(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              child: Column(
                children: [
                  Container(
                    // height: 70,
                    width: width,
                    padding: EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      image: DecorationImage(image: AssetImage("assets/images/serviceInvoiceBg.png"),fit: BoxFit.cover),
                      borderRadius: BorderRadius.only(topRight:Radius.circular(16),topLeft: Radius.circular(16))
                    ),
                    child: Column(mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text_Widget(
                            text: "Service Invoice",
                            fontSize: 18,
                          fontweight: FontWeight.w700,
                          color: whiteFFFF,
                        ),
                        Text_Widget(
                            text: "Mini water dispenser",
                            fontSize: 10,
                          fontweight: FontWeight.w500,
                          color: whiteFFFF,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 16,horizontal: 17),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          bottomLeft:Radius.circular(16),
                          bottomRight: Radius.circular(16)),
                      color: whiteFFFF,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                       Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           Text_Widget(
                             text: "Change Water Reservoir",
                             fontSize: 12,
                             fontweight: FontWeight.w400,
                             color: black1111,
                           ),

                           Text_Widget(
                             text: "3 AED",
                             fontSize: 13,
                             fontweight: FontWeight.w400,
                             color: black1111,
                           ),
                         ],
                       ),
                        sizedBoxHT16,
                       Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           Text_Widget(
                             text: "Service Charge",
                             fontSize: 12,
                             fontweight: FontWeight.w400,
                             color: black1111,
                           ),

                           Text_Widget(
                             text: "1 AED",
                             fontSize: 13,
                             fontweight: FontWeight.w400,
                             color: black1111,
                           ),
                         ],
                       ),
                        sizedBoxHT16,
                        Divider(
                          height: 0.9,
                          color: greyE8E8,
                        ),
                        sizedBoxHT16,
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: "Total Amount",
                              fontSize: 16,
                              fontweight: FontWeight.w600,
                              color: blue2C3F,
                            ),

                            Text_Widget(
                              text: "4 AED",
                              fontSize: 16,
                              fontweight: FontWeight.w600,
                              color: blue2C3F,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT16,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width/2.4,
                        child: SecondaryButton_Widget(
                          text:"Download",
                          onPressed: () { },),
                      ),

                      SizedBox(
                        width: width/2.4,
                        child: PrimaryButton_Widget(
                          text:"Share",
                          onPressed: () {
                          },),
                      ),
                    ],
                  )
                ],
              ),
            ),
            PrimaryButton_Widget(
                text: "Continue",
                onPressed: (){
                  callNextReplacement(ServiceTechnicianHomeScreen(selectedServiceCategory: 'Serviced',userId: userId,
                    userName: userName,
                    userPhone: userPhone,
                    userRouteNumber: userRouteNumber,
                    userRegionId: userRegionId,
                    userRegion: userRegion,
                    userDesignation: userDesignation,userPhoto: userPhoto), context);
                })
          ],
        ),
      ),
    );
  }
}
