import 'package:flutter/material.dart';

///ASIF COMMENTED FOR build issue qr

// import 'package:mobile_scanner/mobile_scanner.dart';
///ASIF COMMENTED FOR build issue qr

import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addProductScreen_AddEnquirySE.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/models/serviceRequestSalesman.dart';
import '../../controllers/serviceTech_Provider.dart';
import 'facilityPickedUpServiceDetails_Screen.dart';

class Barcodescanning extends StatefulWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;

  Barcodescanning({
    super.key,
    required this.userName,
    required this.userId,
    required this.userRouteNumber,
    required this.userRegion,
    required this.userPhone,
    required this.userDesignation,
    required this.userRegionId,
    required this.userPhoto,
  });

  @override
  State<Barcodescanning> createState() => _BarcodescanningState();
}

class _BarcodescanningState extends State<Barcodescanning> {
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
      body: Consumer<Servicerequestcontrollers>(
          builder: (context33, serviceReqPro, child) {
        return SingleChildScrollView(
          child: Column(
            children: [
              // Expanded(
              //   flex: 7,
              //   child: Consumer<MainProvider>(
              //     builder: (context, value2, child) {
              //       return MobileScanner(
              //         onDetect: (BarcodeCapture barcodeCapture) async {
              //           final barcode = barcodeCapture.barcodes.first;
              //           final String? rawValue = barcode.rawValue;
              //
              //           if (rawValue != null && rawValue != scannedBarcode) {
              //             setState(() {
              //               scannedBarcode = rawValue;
              //             });
              //
              //             // Call the provider method to process the barcode
              //              value2.onBarcodeScanned(
              //               rawValue,
              //               context,
              //               widget.userId,
              //               widget.userRouteNumber,
              //             );
              //
              //             // Find the matching ServiceRequestSalesMan object
              //             ServiceRequestSalesMan? request;
              //             try {
              //               request = value2.listServiceRequestSalesMan.firstWhere(
              //                     (item) => item.serviceRequestId == rawValue,
              //               );
              //             } catch (e) {
              //               // Handle case where no matching request is found
              //               ScaffoldMessenger.of(context).showSnackBar(
              //                 SnackBar(content: Text('No matching service request found for barcode: $rawValue')),
              //               );
              //               return;
              //             }
              //
              //             // Show the alert dialog with the scanned service request
              //             if (request != null) {
              //               alertScaneer(
              //                 context,
              //                 widget.userName,
              //                 widget.userId,
              //                 widget.userPhone,
              //                 widget.userRouteNumber,
              //                 widget.userRegionId,
              //                 widget.userRegion,
              //                 widget.userDesignation,
              //                 widget.userPhoto,
              //                 request,
              //               );
              //             }
              //           }
              //         },
              //       );
              //     },
              //   ),
              // ),
              // Expanded(
              //   flex: 2,
              //   child: Center(
              //     child: Text(
              //       scannedBarcode != null
              //           ? "Scanned Barcode: $scannedBarcode"
              //           : "No barcode found.",
              //       textAlign: TextAlign.center,
              //       style: TextStyle(fontSize: 16),
              //     ),
              //   ),
              // ),

              sizedBoxHT29,
              SizedBox(
                height: 185,
                width: 185,
                child: QRScannerWidget(
                  onQRScanned: (scannedData) {
                    setState(() {
                      // scannedBarcode = scannedData;
                      serviceReqPro.pickedUpProductSerialCt.text = scannedData;
                    });
                  },
                ),
              ),

              sizedBoxHT29,
              const Text(
                'Serial Number',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              sizedBoxHT15,
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: TextFormField(
                  controller: serviceReqPro.pickedUpProductSerialCt,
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

              sizedBoxHT35,
              Consumer<Servicerequestcontrollers>(
                  builder: (context33, serviceReqPro, child) {
                return Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: PrimaryButton_Widget(
                      text: 'Submit',
                      backgroundColor: blue3F9D,
                      textColor: Colors.white,
                      height: 47,
                      width: width / 1.1,
                      fontweight: wt400,
                      onPressed: () async {
                        final serviceTechPro = Provider.of<ServiceTechProvider>(
                            context,
                            listen: false);
                        final serviceReqPro =
                            // ✅ Fix
                            Provider.of<Servicerequestcontrollers>(context,
                                listen: false);
                        serviceTechPro.clearEstimateDateTime();
                        ServiceRequestSalesMan? productData =
                            await serviceReqPro.scanGetProductData(
                                serviceReqPro.pickedUpProductSerialCt.text);
                        print("productData ");
                        if (productData != null) {
                          serviceReqPro.checkSparePartsStatus(
                              productData.serviceRequestId);
                          // serviceTechPro.resetSparePartsState();
                          serviceTechPro
                              .fetchSaleDate(productData.serialNumber);
                          callNextReplacement(
                              ServiceDetailsScreen2(
                                  userId: widget.userId,
                                  userName: widget.userName,
                                  userPhone: widget.userPhone,
                                  userRouteNumber: widget.userRouteNumber,
                                  userRegionId: widget.userRegionId,
                                  userRegion: widget.userRegion,
                                  userDesignation: widget.userDesignation,
                                  userPhoto: widget.userPhoto,
                                  request: productData,
                                  from: 'Facility'),
                              context);
                        } else {
                          if (serviceReqPro
                              .pickedUpProductSerialCt.text.isEmpty) {
                            showSnackbar(
                                context, 'Please enter or scan serial number');
                          } else {
                            print("Serial number does not match");
                            showSnackbar(
                                context, 'Serial number does not match');
                          }
                        }
                      }),
                );
              }),
            ],
          ),
        );
      }),
    );
  }
}

void alertScaneer(
    BuildContext context,
    String userName,
    String userId,
    String userPhone,
    String userRouteNumber,
    String userRegionId,
    String userRegion,
    String userDesignation,
    String userPhoto,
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
          content: Container(
            child: Column(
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
                  text: request.serviceRequestId, // Display scannedBarcode
                  fontSize: 16,
                  fontweight: FontWeight.w500,
                  color: black1111,
                ),
                sizedBoxHT16,
                Container(
                  height: 37,
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          callNextReplacement(
                            ServiceTechnicianHomeScreen(
                              userId: userId,
                              userName: userName,
                              userPhone: userPhone,
                              userRouteNumber: userRouteNumber,
                              userRegionId: userRegionId,
                              userRegion: userRegion,
                              userDesignation: userDesignation,
                              userPhoto: userPhoto,
                            ),
                            context,
                          );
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
                          final serviceTechPro =
                              Provider.of<ServiceTechProvider>(context,
                                  listen: false);
                          final serviceReqPro =
                              Provider.of<Servicerequestcontrollers>(context);
                          serviceTechPro.resetSparePartsState();
                          serviceTechPro.fetchSaleDate(request.serialNumber);
                          serviceReqPro
                              .checkSparePartsStatus(request.serviceRequestId);

                          Navigator.of(context).pop();
                          callNextReplacement(
                            ServiceDetailsScreen2(
                                userId: userId,
                                userName: userName,
                                userPhone: userPhone,
                                userRouteNumber: userRouteNumber,
                                userRegionId: userRegionId,
                                userRegion: userRegion,
                                userDesignation: userDesignation,
                                userPhoto: userPhoto,
                                request: request,
                                from: '' // Pass scannedBarcode as request
                                ),
                            context,
                          );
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
                )
              ],
            ),
          ),
        );
      });
}
