import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/serviceTech_Provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../models/serviceRequestSalesman.dart';
import '../../../navBarScreen/navBarScreen.dart';

class ServicedForServicedList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String regionId;
  final ServiceRequestSalesMan request;
   ServicedForServicedList({super.key,required this.addedById,required this.addedByName,
     required this.addedByPhone,required this.request,required this.regionId,});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      alertServiceScanQr(context,addedById,addedByName,addedByPhone,request.serviceRequestId,regionId);
    });

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Service",
        fontSize: 16,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              sizedBoxHT20,
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.white,
                child: Image.asset(
                  'assets/icons/serviceIcon.png',
                  scale: 4,
                ),
              ),
              sizedBoxHT10,
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Scan the QR Code\n',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: wt500,
                        color: grey5454,
                      ),
                    ),
                    TextSpan(
                      text: 'of the serviced product',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/images/pickupscaner.png',
                    scale: 4.5,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void alertServiceScanQr(BuildContext context,String addedById,String addedByName,String addedByPhone,String requestId,String regionId,) {
    showDialog(
      context: context,
      builder: (context) {
        var height = MediaQuery.of(context).size.height;
        var width = MediaQuery.of(context).size.width;
        return AlertDialog(
          backgroundColor: greyF3F3,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: "Product Serial Number",
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: grey5454,
              ),
              Text_Widget(
                text: requestId,
                fontSize: 16,
                fontweight: FontWeight.w500,
                color: black1111,
              ),
              sizedBoxHT16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop(); // Close this dialog
                    },
                    child: Container(
                      width: width / 2.55,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: whiteF4F4,
                        border: Border.all(color: blue2C3F, width: 1),
                      ),
                      child: Center(
                        child: Text_Widget(
                          text: 'Cancel',
                          fontSize: font14,
                          color: blue2C3F,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                  sizedBoxWT8,
                  Consumer2<ServiceTechProvider,Servicerequestcontrollers>(builder: (context,serTec, serReq, _) {
                      return InkWell(
                        onTap: () {
                          final dateStr = serTec.selectedDateController.text.trim();
                          final timeStr = serTec.selectedTimeController.text.trim();


                          if (dateStr.isEmpty || timeStr.isEmpty  ) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Please seddddlect date, time, and reason')),
                            );
                            return;
                          }

                          DateTime eta;
                          try {
                            eta = DateFormat('dd/MM/yyyy hh:mm a').parse(
                              "$dateStr $timeStr",
                            );
                          } on FormatException {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Invalid date/time format')),
                            );
                            return;
                          }
                          serReq.returnRequest(requestId,eta);
                          serReq.fetchPendingServiceRequests(requestId,regionId);
                          Navigator.of(context).pop();
                          void servicedSuccessDialogForSm(BuildContext context,String addedById,String addedByName,String addedByPhone) {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) {
                                Future.delayed(const Duration(seconds: 2), () {
                                  Navigator.of(context).pop();
                                  Navigator.of(context).pop();
                                });

                                return AlertDialog(

                                  backgroundColor: greyF3F3,
                                  insetPadding: const EdgeInsets.symmetric(horizontal: 10),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ClipOval(
                                        child: Image.asset(
                                          "assets/images/Right gif.gif",
                                          width: 56,
                                          height: 56,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      sizedBoxHT5,
                                      const Text_Widget(
                                        text: "Product Successfully Returned",
                                        fontSize: 12,
                                        fontweight: FontWeight.w400,
                                        color: grey5454,
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          }(context,addedById,addedByName,addedByPhone);
                        },
                        child: Container(
                          width: width / 2.55,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: blue2C3F,
                          ),
                          child: Center(
                            child: Text_Widget(
                              text: 'Continue',
                              fontSize: font14,
                              color: whiteFFFF,
                              fontweight: wt600,
                            ),
                          ),
                        ),
                      );
                    }
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }


}

Future<void> servicedSuccessDialogForSm(BuildContext context,) async {
  final prefs = await SharedPreferences.getInstance();
  String userId = prefs.getString('userId')??"";
  String userName = prefs.getString('userName')??"";
  String phoneNumber = prefs.getString('phoneNumber')??"";
  String route =  prefs.getString('route')??"";
  List<String> routeId = prefs.getStringList('routeId')??[];
  String region =   prefs.getString('region')??"";
  String regionId = prefs.getString('regionId')??"";
  String jobRole = prefs.getString('job_role')??"";

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      Future.delayed(const Duration(seconds: 2), () {
       pushAndRemoveUntil(NavBarScreenForSaleMan(region: region,regionId: regionId,userId:userId ,route:route,
         routeId:routeId.first ,userDesignation:jobRole ,userName:userName ,userPhone:phoneNumber ,), context);
      });

      return AlertDialog(

        backgroundColor: greyF3F3,
        insetPadding: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipOval(
              child: Image.asset(
                "assets/images/Right gif.gif",
                width: 58,
                height: 58,
                fit: BoxFit.cover,
              ),
            ),
            sizedBoxHT5,
            const Text_Widget(
              text: "Product Successfully Returned from store",
              fontSize: 12,
              fontweight: FontWeight.w500,
              color: grey5454,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    },
  );
}
