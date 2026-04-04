import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

///ASIF COMMENTED FOR build issue qr

// import 'package:mobile_scanner/mobile_scanner.dart';
///ASIF COMMENTED FOR build issue qr

import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Models/productModel.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addProductScreen_AddEnquirySE.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/views/homeScreen/views/phoneOrderScreen/serviced_for_servicedList.dart';
import '../../Widgets/serviceTech_Alertwidget_Screen.dart';
import 'package:riviere/Modules/Salesman/models/serviceRequestSalesman.dart';

import '../../controllers/serviceTech_Provider.dart';
import 'facilityPickedUpServiceDetails_Screen.dart';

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
  String fromWhere;
  String routeId;

  ScanQrScreen(
      {super.key,
      required this.userName,
      required this.userId,
      required this.userRouteNumber,
      required this.userRegion,
      required this.userPhone,
      required this.userDesignation,
      required this.userRegionId,
      required this.userPhoto,
      required this.request,
      required this.from,
      required this.fromWhere,
      required this.routeId});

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
    print(widget.fromWhere);
    print("ffffffffffffffffff");
    print("Route Numberrrrrrrrrrrr: ${widget.userRouteNumber}");
    print("regionIdd: ${widget.userRegionId}");
    print("Route IDddddddddddddddddd: ${widget.routeId}");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    // Future.delayed(const Duration(seconds: 2), () {
    //   alertScanQr(context, widget.userId,
    //      widget.userName,
    //      widget.userPhone,
    //      widget.userRouteNumber,
    //      widget.userRegionId,
    //      widget.userRegion,
    //      widget.userDesignation,widget.userPhoto,widget.request,widget.from);
    // });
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
      body: SafeArea(
        child: Consumer<Servicerequestcontrollers>(
            builder: (context33, serviceReqPro, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                // SizedBox(
                //   width: 185,
                //   height: 185,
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
                //               // value2.productnumberController.text=scannedBarcode;
                //             });
                //
                //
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
                //
                //             }
                //           }
                //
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
                        scannedBarcode = scannedData;
                        serviceReqPro.pickedUpProductSerialCt.text =
                            scannedData;
                        // value2.productnumberController.text=scannedBarcode;
                      });

                      // Find the matching ServiceRequestSalesMan object
                      // ServiceRequestSalesMan? request;
                      // try {

                      // request = value2.listServiceRequestSalesMan.firstWhere(
                      //       (item) => item.serviceRequestId == rawValue,
                      // );
                      // } catch (e) {
                      // Handle case where no matching request is found
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   SnackBar(content: Text('No matching service request found for barcode: $rawValue')),
                      // );
                      // return;
                      // }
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
                        // onPressed:() async {
                        // if(widget.fromWhere=="SERVICED"){
                        //   bool serialNumber =serviceReqPro.isProductSerialNumberEqual(widget.request.serialNumber,serviceReqPro.pickedUpProductSerialCt.text);
                        //   if(serialNumber){
                        //     servicedSuccessDialogForSm(context);
                        //     serviceReqPro.returnedFromStore(widget.request.serviceRequestId,serviceReqPro.pickedUpProductSerialCt.text);
                        //   }
                        //   else {
                        //     if(serviceReqPro.pickedUpProductSerialCt.text.isEmpty){
                        //       showSnackbar(context, 'Please enter or scan serial number');
                        //     }else{
                        //       print("Serial number does not match");
                        //       showSnackbar(context, 'Serial number does not match');
                        //     }
                        //
                        //   }
                        //
                        // }
                        onPressed: () async {
                          if (widget.fromWhere == "SERVICED") {
                            bool serialNumber =
                                serviceReqPro.isProductSerialNumberEqual(
                                    widget.request.serialNumber,
                                    serviceReqPro.pickedUpProductSerialCt.text);

                            if (serialNumber) {
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (BuildContext context) {
                                  return Center(
                                    child: Center(
                                        child: Image.asset('assets/loading.gif',
                                            scale: 5)),
                                  );
                                },
                              );

                              await serviceReqPro.returnedFromStore(
                                  widget.request.serviceRequestId,
                                  serviceReqPro.pickedUpProductSerialCt.text);

                              final salesmanPro = Provider.of<SalesManProvider>(
                                  context,
                                  listen: false);
                              await salesmanPro.decrementInStocks(
                                  widget.routeId,
                                  widget.userRegionId,
                                  widget.userRouteNumber,
                                  '',
                                  widget.userId,
                                  null);

                              Navigator.pop(context);

                              servicedSuccessDialogForSm(context);
                            } else {
                              if (serviceReqPro
                                  .pickedUpProductSerialCt.text.isEmpty) {
                                showSnackbar(context,
                                    'Please enter or scan serial number');
                              } else {
                                print("Serial number does not match");
                                showSnackbar(
                                    context, 'Serial number does not match');
                              }
                            }
                          } else {
                            final serviceTechPro =
                                Provider.of<ServiceTechProvider>(context,
                                    listen: false);
                            final serviceReqPro =
                                Provider.of<Servicerequestcontrollers>(context,
                                    listen: false);

                            serviceTechPro.clearEstimateDateTime();

                            // ❌ WAS: serviceReqPro.checkSparePartsStatus(...) - This was running in background
                            // ✅ FIX: Added await to ensure flags are set before we move to the next screen
                            await serviceReqPro.checkSparePartsStatus(
                                widget.request.serviceRequestId);

                            // ❌ WAS: serviceTechPro.fetchSaleDate(...)
                            // ✅ FIX: Added await
                            await serviceTechPro
                                .fetchSaleDate(widget.request.serialNumber);

                            // ✅ 1. Fetch spare parts and loaded quantities
                            await serviceTechPro.fetchSpareParts(context);
                            await serviceTechPro.loadSavedSpareParts(
                                widget.request.serviceRequestId);

                            print(
                                "📦 selectedSparePartsQty: ${serviceTechPro.selectedSparePartsQty}");

                            // ✅ 2. Fetch the latest SPARE_STATUS from Firestore
                            final spareStatus = await FirebaseFirestore.instance
                                .collection('SERVICE_REQUEST')
                                .doc(widget.request.serviceRequestId)
                                .get()
                                .then(
                                    (doc) => doc.data()?['SPARE_STATUS'] ?? '');

                            print("🔖 SPARE_STATUS: $spareStatus");

                            // ✅ 3. Update Provider flags
                            if (spareStatus == 'Approved' ||
                                spareStatus == 'Pending' ||
                                spareStatus == 'Rejected') {
                              serviceReqPro.setIsSparePartsRequested(true);
                            } else {
                              serviceReqPro.setIsSparePartsRequested(false);
                            }

                            serviceReqPro.setSparePartsApproved(
                                spareStatus == 'Approved');
                            serviceReqPro.setSparePartsRejected(
                                spareStatus == 'Rejected');

                            // ⏱️ Small delay to ensure provider state update propagates
                            await Future.delayed(Duration(milliseconds: 100));

                            // ✅ 4. Handle Pending status
                            if (spareStatus == 'Pending') {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  backgroundColor: Colors.orange,
                                  content: Text(
                                      'Spare parts request is pending approval.'),
                                ),
                              );
                              return;
                            }

                            // ✅ 5. Serial Number Validation & Navigation
                            bool isSerialValid =
                                serviceReqPro.isProductSerialNumberEqual(
                                    widget.request.serialNumber,
                                    serviceReqPro.pickedUpProductSerialCt.text);

                            if (isSerialValid) {
                              if (!mounted)
                                return; // Always check mounted after awaits
                              callNextReplacement(
                                ServiceDetailsScreen2(
                                    userName: widget.userName,
                                    userId: widget.userId,
                                    userPhone: widget.userPhone,
                                    userRouteNumber: widget.userRouteNumber,
                                    userRegionId: widget.userRegionId,
                                    userRegion: widget.userRegion,
                                    userDesignation: widget.userDesignation,
                                    userPhoto: widget.userPhoto,
                                    request: widget.request,
                                    from: widget.from),
                                context,
                              );
                            } else {
                              String errorMsg = serviceReqPro
                                      .pickedUpProductSerialCt.text.isEmpty
                                  ? 'Please enter or scan serial number'
                                  : 'Serial number does not match';
                              showSnackbar(context, errorMsg);
                            }
                          }
                        }),
                  );
                }),
              ],
            ),
          );
        }),
      ),
    );
  }
}
