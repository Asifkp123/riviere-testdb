import 'package:flutter/material.dart';

// import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import 'package:riviere/Modules/Salesman/models/serviceRequestSalesman.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Models/productModel.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/phoneOrder_Screen.dart';
import '../../../../../Service Technician/Widgets/serviceTech_Alertwidget_Screen.dart';
import '../../../serviceAgreementScreen/views/Service Agreement For PhoneOrder.dart';
import '../../../serviceRequestScreen/serviceRequestListScreen.dart';

class ScanQrScreenForProductReplace extends StatefulWidget {
  final ServiceRequestSalesMan request;
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;
  String from;

  ScanQrScreenForProductReplace({super.key,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto,required this.request,required this.from});

  @override
  State<ScanQrScreenForProductReplace> createState() => _ScanQrScreenForProductReplaceState();
}

class _ScanQrScreenForProductReplaceState extends State<ScanQrScreenForProductReplace> {
  String? scannedBarcode;

  @override
  void initState() {
    super.initState();
    _checkPermissions();
  }

  Future<void> _checkPermissions() async {
    var status = await Permission.camera.status;
    if (!status.isGranted) {
      await Permission.camera.request();
    }
  }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        alertStandBy2ScanQr(context, widget.userId, widget.userName, widget.userPhone,widget.userRegion,widget.userRegionId, widget.request.serviceRequestId,widget.request);
      }
    });
    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: Appbar_Widget(
        title: "Scan QR for the standby product",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Column(
        children: [
          Expanded(
            flex: 7,
            child: Consumer<MainProvider>(
              builder: (context, value2, child) {
                return
                  ///ASIF COMMENTED FOR build issue qr

                  ///asif commented for qr code scanner
                //   MobileScanner(
                //     onDetect: (BarcodeCapture barcodeCapture) async {
                //       final barcode = barcodeCapture.barcodes.first;
                //       final String? rawValue = barcode.rawValue;
                //
                //       if (rawValue != null && rawValue != scannedBarcode) {
                //         setState(() {
                //           scannedBarcode = rawValue;
                //         });
                //
                //
                //
                //         // Find the matching ServiceRequestSalesMan object
                //         ServiceRequestSalesMan? request;
                //         try {
                //           request = value2.listServiceRequestSalesMan.firstWhere(
                //                 (item) => item.serviceRequestId == rawValue,
                //           );
                //         } catch (e) {
                //           // Handle case where no matching request is found
                //           ScaffoldMessenger.of(context).showSnackBar(
                //             SnackBar(content: Text('No matching service request found for barcode: $rawValue')),
                //           );
                //           return;
                //         }
                //
                //         // Show the alert dialog with the scanned service request
                //
                //       }
                //     }
                //
                // );
                  ///ASIF COMMENTED FOR build issue qr

                  SizedBox();
              },
            ),
          ),
          Expanded(
            flex: 2,
            child: Center(
              child: Text(
                scannedBarcode != null
                    ? "Scanned Barcode: $scannedBarcode"
                    : "No barcode found.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),);
  }
}
void alertStandBy2ScanQr(BuildContext context,String addedById,String addedByName,String addedByPhone,String region,String regionId,String id,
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
              text: "Customer Product",
              fontSize: 16,
              fontweight: FontWeight.w500,
              color: black0000,
            ),
            sizedBoxHT5,
            Row(
              children: [
                Text_Widget(
                  text: "Product Serial Number  -   ",
                  fontSize: 12,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                ),

                Text_Widget(
                  text: id,
                  fontSize: 13,
                  fontweight: FontWeight.w500,
                  color: black1111,
                ),
              ],
            ),
            sizedBoxHT10,
            Text_Widget(
              text: "Replacement  Product",
              fontSize: 16,
              fontweight: FontWeight.w500,
              color: black0000,
            ),
            Row(
              children: [
                Text_Widget(
                  text: "Product Serial Number  -   ",
                  fontSize: 12,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                ),

                Text_Widget(
                  text: '',
                  fontSize: 13,
                  fontweight: FontWeight.w500,
                  color: black1111,
                ),
              ],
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
                InkWell(
                  onTap: () {
                    callNextReplacement(ServiceAgreementForPhoneOrder(addedByPhone: addedByPhone,addedById: addedById,
                      addedByName: addedByName,requestId:request.serviceRequestId,from:"returnProduct",
                      request: request, region: '', regionId: '', serialNumber: '', products: ServiceProductModel.empty(),), context);

                    // Navigator.of(context).pop();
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
                        text: 'Confirm',
                        fontSize: font14,
                        color: whiteFFFF,
                        fontweight: wt600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
void replaceSuccessAlertDialog(BuildContext context,addedById,addedByName,addedByPhone) {
  showDialog(
    context: context,
    builder: (context) {
      Future.delayed(const Duration(seconds: 3), () {

        Navigator.of(context).pop();
        callNextReplacement(
            PendingTaskScreenForSalesMan(
              addedbyPhone: addedByPhone,
              addedById: addedById,
              addedbyName: addedByName,
              addedRoute: '', region: '', regionId: '', taskId: '', fromWhere: '',routeId: '',
            ),context);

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
              text: "Product Successfully Replaced",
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
