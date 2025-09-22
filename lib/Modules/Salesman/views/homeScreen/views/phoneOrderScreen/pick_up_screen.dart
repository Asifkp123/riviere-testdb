import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/Service%20Agreement%20For%20PhoneOrder.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addProductScreen_AddEnquirySE.dart';
import '../../../../models/serviceRequestSalesman.dart';


class PickUpScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String region;
  String regionId;
  String requestId;
  final ServiceRequestSalesMan request;
   PickUpScreen({super.key,required this.addedById,required this.addedByName,
     required this.addedByPhone,required this.region,required this.regionId,required this.requestId,required this.request});

  @override
  Widget build(BuildContext context) {
    // Future.delayed(const Duration(seconds: 2), () {
    //   alertPickUpScanQr(context,addedById,addedByName,addedByPhone,requestId,request);
    // });

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Pick Up",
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
                  'assets/images/personwithsearch.png',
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
                        fontSize: 15,
                        fontWeight: wt500,
                        color: grey5454,
                      ),
                    ),
                    TextSpan(
                      text: 'on the product Customer holding',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: wt500,
                        color: black0000,
                      ),
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              // Container(
              //   decoration: BoxDecoration(
              //     color: Colors.white,
              //     borderRadius: BorderRadius.circular(10),
              //     boxShadow: [
              //       BoxShadow(
              //         color: Colors.grey.withOpacity(0.2),
              //         spreadRadius: 2,
              //         blurRadius: 4,
              //         offset: const Offset(0, 2),
              //       ),
              //     ],
              //   ),
              //   child: ClipRRect(
              //     borderRadius: BorderRadius.circular(10),
              //     child: Image.asset(
              //       'assets/images/pickupscaner.png',
              //       scale: 4.5,
              //       fit: BoxFit.cover,
              //     ),
              //   ),
              // ),

              SizedBox(
                height: 185,
                width: 185,
                child: QRScannerWidget(
                  onQRScanned: (scannedData) {
                    // serialNumberController.text = scannedData;
                  },
                ),
              ),

              sizedBoxHT15,
              const Text(
                'Serial Number',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              sizedBoxHT8,
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: TextFormField(
                  // controller: serialNumberController,
                  decoration: const InputDecoration(
                    hintText: 'Enter or scan serial number',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
              ),
              sizedBoxHT20,

            ],
          ),
        ),
      ),
    );
  }

  void alertPickUpScanQr(BuildContext context,String addedById,String addedByName,String addedByPhone,String reqID,
      ServiceRequestSalesMan request) {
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
                text: reqID,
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
                    Consumer<Servicerequestcontrollers>(
                    builder: (context,val,child) {
                      return InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          // pickupSuccessAlertDialog(context,addedById,addedByName,addedByPhone);

                          callNextReplacement(ServiceAgreementForPhoneOrder(addedByPhone: addedByPhone,addedById: addedById,
                            addedByName: addedByName,requestId:requestId,from:"pickup",
                          request: request, region: region, regionId: regionId,), context);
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

  void pickupSuccessAlertDialog(BuildContext context,String addedById,String addedByName,String addedByPhone) {
    showDialog(
      context: context,
      builder: (context) {
        Future.delayed(const Duration(seconds: 3), () {

          Navigator.of(context).pop();
          callNextReplacement(PhoneOrderScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userRouteNumber: '', fromWhere: '', userDesignation: '',), context);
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
              Text_Widget(
                text: "Product Successfully Picked Up",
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
  }
}

