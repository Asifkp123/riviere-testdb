import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/serviceTech_Alertwidget_Screen.dart';
import 'package:riviere/Modules/Salesman/models/serviceRequestSalesman.dart';

class ScanQrScreen extends StatefulWidget {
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

   ScanQrScreen({super.key,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto,required this.request,required this.from});

  @override
  State<ScanQrScreen> createState() => _ScanQrScreenState();
}

class _ScanQrScreenState extends State<ScanQrScreen> {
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
      alertScanQr(context, widget.userId,
         widget.userName,
         widget.userPhone,
         widget.userRouteNumber,
         widget.userRegionId,
         widget.userRegion,
         widget.userDesignation,widget.userPhoto,widget.request,widget.from);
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
        body: Column(
          children: [
            Expanded(
              flex: 7,
              child: Consumer<MainProvider>(
                builder: (context, value2, child) {
                  return MobileScanner(
                    onDetect: (BarcodeCapture barcodeCapture) async {
                      final barcode = barcodeCapture.barcodes.first;
                      final String? rawValue = barcode.rawValue;

                      if (rawValue != null && rawValue != scannedBarcode) {
                        setState(() {
                          scannedBarcode = rawValue;
                          // value2.productnumberController.text=scannedBarcode;
                        });



                        // Find the matching ServiceRequestSalesMan object
                        ServiceRequestSalesMan? request;
                        try {
                          request = value2.listServiceRequestSalesMan.firstWhere(
                                (item) => item.serviceRequestId == rawValue,
                          );
                        } catch (e) {
                          // Handle case where no matching request is found
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('No matching service request found for barcode: $rawValue')),
                          );
                          return;
                        }

                        // Show the alert dialog with the scanned service request

                        }
                      }

                  );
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
