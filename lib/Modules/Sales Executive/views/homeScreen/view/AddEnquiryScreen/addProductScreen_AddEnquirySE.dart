import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
///ASIF COMMENTED FOR WEB

// import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';
///ASIF COMMENTED FOR WEB
// import 'package:qr_code_scanner/qr_code_scanner.dart';

import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Models/productModel.dart';
import '../../../../../../Services/PrefsHelper.dart';
import '../../../../models/customerDetailsModel.dart';

///new screen
class AddProductScreen_AddEnquirySE extends StatelessWidget {
  final CustomerDetailsModel? customerData;
  const AddProductScreen_AddEnquirySE({super.key,this.customerData});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<SalesExecutiveProvider>(context, listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return PopScope(
      onPopInvoked: (didPop){
        // homeProvider.clearProductsSelection();
      },
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Add Product',
          backgroundColor: whiteFFFF,
          // onBackPressed: () {
          //   if(customerData == null) {
          //     homeProvider.resetInvalidPricesForContinue();
          //   }
          //   else{
          //     homeProvider.resetInvalidPrices(customerData!);
          //   }
          //   Navigator.pop(context);
          //   homeProvider.clearProductsSelection(customerData!);
          //   homeProvider.calculateOrderTotal(context);
          // },
          onBackPressed: () {
            if(customerData == null) {
              homeProvider.resetInvalidPricesForContinue();
            }
            else{
              homeProvider.resetInvalidPrices(customerData!);
              homeProvider.clearProductsSelection(customerData!);
            }
            Navigator.pop(context);
            homeProvider.calculateOrderTotal(context);
          },
          //height: 50,
        ),

        bottomNavigationBar: SafeArea(
          child: Consumer<SalesExecutiveProvider>(
              builder: (context12, provider, child) {
                return provider.petBottleList.any((product) => product.isSelected) ||
                    provider.accessoriesList.any((product) => product.isSelected)
                    ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
                  child: PrimaryButton_Widget(
                    width: double.maxFinite,
                    text: "Continue",
                    onPressed: () {
                      if(customerData == null) {
                        homeProvider.resetInvalidPricesForContinue();
                      }
                      else{
                        homeProvider.resetInvalidPrices(customerData!);
                      }
                      Navigator.pop(context);
                      provider.salesPaymentType.clear();
                      provider.calculateOrderTotal(context);
                      bool hasQRProducts = provider.checkForQRRequiredProducts(provider.accessoriesList);
                      if (hasQRProducts) {
                        provider.startQRScanningProcess(provider.accessoriesList);
                        Future.delayed(Duration(milliseconds: 100), () {
                          provider.showQRDialog(context,provider.accessoriesList).then((_) {
                          });
                        });
                      } else {
                      }
                    },
                  ),
                )
                    : const SizedBox();
              }
          ),
        ),
        body: SafeArea(
          child: Consumer<SalesExecutiveProvider>(
              builder: (context15, saleValue, child) {
            return Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: whiteF7F7,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Pet Bottles Section
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Pet Bottles',
                          fontSize: font12,
                          color: grey5454,
                        ),
                      ),
                    ),
          
              Consumer<SalesExecutiveProvider>(
                builder: (context3, provider, child) {
                  return ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.petBottleList.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context59, int index) {
                      var item = provider.petBottleList[index];
                      return InkWell(
                        onTap: () async {
                          if (!provider.validateEditedPrice(item.productId)) {
                            final minAllowed = item.editedPrice - 2;

                            print('BLOCKING SELECTION - Invalid price');
                            provider.resetSingleProductPrice(item.productId);

                            showToast('⚠️ Price must be at least $minAllowed AED');
                            return;
                          }
                          final selectedId = await PrefsHelper.getSelectedId();
                          print("selectedI1111d");
                            // final int stockCount = await provider.getStockCount(staffRouteId!.first, item.productId);
                          final int stockCount = await provider.getStockCount(selectedId, item.productId);
          
                          if (stockCount <= 0) {
                            print("444444444");
          
                            showWarningSnackBar(context, '⚠️ No stock available for this item');
                            return;
                          }
          
                          if (item.isSelected) {
                            provider.unselectPetBottles(item.productName);
                          } else {
                            // provider.selectPetBottles(item.productName);
                            provider.selectPetBottles(
                              item.productName,
                              customerTaxCategory: customerData?.customerTaxCategory,
                            );
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                          width: width / 1.1,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: item.isSelected ? blueF3FF : whiteFFFF,
                            border: item.isSelected
                                ? Border.all(color: blue3F9D, width: 1)
                                : null,
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: height / 19,
                                width: width / 8,
                                margin: const EdgeInsets.only(right: 10),
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: grey0D0D,
                                      blurRadius: 1,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                  color: whiteFFFF,
                                ),
                                child: Image.network(item.productImage,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.grey[200],
                                      child: const Icon(
                                        Icons.broken_image_outlined,
                                        color: Colors.grey,
                                        size: 32,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Text_Widget(
                                text: item.productName,
                                fontSize: font12,
                              ),
                              const Spacer(),
          
                              /// 👇 REPLACED PRICE TEXT WITH TEXTFORMFIELD

                              Consumer<SalesExecutiveProvider>(
                                  builder: (context, sPro, child) {

                                    final controller = item.priceController;

                                    print(controller.text);
                                    return SizedBox(
                                      height: 40,
                                      width: 88,
                                      child: TextField(
                                        controller: controller,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                                        ],
                                        style: GoogleFonts.poppins(fontSize: 12),
                                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                        textAlign: TextAlign.right,
                                        decoration: InputDecoration(
                                          suffixText: 'AED',
                                          contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                                        ),
                                        onChanged: (value) {
                                          if (value.isEmpty) return;

                                          double? newPrice = double.tryParse(value);
                                          if (newPrice != null) {
                                            provider.setEditedPriceWithoutValidation(item.productId, newPrice);
                                          }
                                        },
                                      ),
                                    );
                                  }
                              ),
                              // SizedBox(
                              //   width: 70,
                              //   height: 35,
                              //   child: TextFormField(
                              //     controller: item.priceController,
                              //     keyboardType: TextInputType.number,
                              //     textAlign: TextAlign.center,
                              //     style: TextStyle(fontSize: font12),
                              //     decoration: InputDecoration(
                              //       contentPadding: const EdgeInsets.symmetric(vertical: 5),
                              //       filled: true,
                              //       fillColor: Colors.white,
                              //       hintText: 'Price',
                              //       border: OutlineInputBorder(
                              //         borderRadius: BorderRadius.circular(8),
                              //         borderSide: BorderSide(color: blue3F9D, width: 1),
                              //       ),
                              //     ),
                              //     onChanged: (value) {
                              //       provider.updatePetBottlePrice(item.productId, value);
                              //     },
                              //   ),
                              // ),
                              // const SizedBox(width: 5),
                              // const Text("AED", style: TextStyle(fontSize: 12)),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
          
                    // Accessories Section
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Accessories',
                          fontSize: font12,
                          color: grey5454,
                        ),
                      ),
                    ),
                    Consumer<SalesExecutiveProvider>(
                        builder: (context38,provider,child) {
                        return ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: provider.accessoriesList.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context12, int index) {
                              var item =provider.accessoriesList[index];
                              return InkWell(
                                onTap: () async {
                                  print(item.productId+' FJNFR ');
                                  final prefs = await SharedPreferences.getInstance();
                                  // final staffRouteId = prefs.getStringList('routeId');
                                  final selectedId = await PrefsHelper.getSelectedId();
          print(selectedId);
          print("selectedId");
                                  final int stockCount = await provider.getStockCount(selectedId, item.productId);
          
                                  if (stockCount <= 0) {
                                    print("333333");
          
                                    showWarningSnackBar(context, '⚠️ No stock available for this item');
                                    return;
                                  }
                                  if(item.isSelected){
                                    provider.unselectAccessories(item.productName,provider.accessoriesList);
                                  }else{
                                    // provider.selectAccessories(item.productName,provider.accessoriesList);
                                    provider.selectAccessories(
                                      item.productName,
                                      provider.accessoriesList,
                                      customerTaxCategory: customerData?.customerTaxCategory,
                                    );
                                  }
                                },
                                child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10, horizontal: 10),
                                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                                    width: width / 1.1,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color:  provider.accessoriesList[index].isSelected ? blueF3FF : whiteFFFF,
                                      border: provider.accessoriesList[index].isSelected
                                          ? Border.all(color: blue3F9D, width: 1)
                                          : null,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                            height: height / 19,
                                            width: width / 8,
                                            margin: EdgeInsets.only(right: 10),
                                            padding: EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: grey0D0D,
                                                  blurRadius: 1,
                                                  spreadRadius: 1,
                                                ),
                                              ],
                                              color: whiteFFFF,
                                            ),
                                            child: Image.network( provider.accessoriesList[index].productImage)),
                                        Text_Widget(
                                          text:  provider.accessoriesList[index].productName,
                                          fontSize: font12,
                                        ),
                                        Spacer(),
                                        Text_Widget(
                                          text: '${ provider.accessoriesList[index].price} AED',
                                          fontSize: font12,
                                        )
                                      ],
                                    )),
                              );
                            });
                      }
                    ),
          
                    const SizedBox(
                      height: 35,
                    )
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}



// class QRScannerWidget extends StatefulWidget {
//   final Function(String) onQRScanned;
//
//   const QRScannerWidget({
//     Key? key,
//     required this.onQRScanned,
//   }) : super(key: key);
//
//   @override
//   State<QRScannerWidget> createState() => _QRScannerWidgetState();
// }
//
// class _QRScannerWidgetState extends State<QRScannerWidget> {
//   final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
//
//   ///ASIF COMMENTED FOR WEB
//
//   // QRViewController? controller;
//   bool hasScanned = false;
//   bool permissionGranted = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _requestCameraPermission();
//   }
//
//   Future<void> _requestCameraPermission() async {
//     final status = await Permission.camera.request();
//     setState(() {
//       permissionGranted = status == PermissionStatus.granted;
//     });
//
//     if (!permissionGranted) {
//       _showPermissionDialog();
//     }
//   }
//
//   void _showPermissionDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Camera Permission Required'),
//         content: Text('To scan the QR code, camera access must be allowed. Go to Settings and enable it.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               openAppSettings();
//             },
//             child: Text('Settings'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   void reassemble() {
//     super.reassemble();
//     if (Platform.isAndroid) {
//       ///ASIF COMMENTED FOR WEB
//
//       // controller?.pauseCamera();
//     }
//     ///ASIF COMMENTED FOR WEB
//
//     // controller?.resumeCamera();
//   }
//
//   ///ASIF COMMENTED FOR WEB
//
//   // void _onQRViewCreated(QRViewController controller) {
//   //   setState(() {
//   //     this.controller = controller;
//   //   });
//   //
//   //   controller.scannedDataStream.listen((scanData) {
//   //     if (!hasScanned && scanData.code != null) {
//   //       setState(() {
//   //         hasScanned = true;
//   //       });
//   //
//   //       controller.pauseCamera();
//   //       if (Platform.isAndroid) {
//   //         // HapticFeedback.vibrate();
//   //       }
//   //       Future.delayed(const Duration(seconds: 2), () {
//   //         if (mounted) {
//   //           setState(() {
//   //             hasScanned = false;
//   //           });
//   //           controller.resumeCamera();
//   //         }
//   //       });
//   //     }
//   //   });
//   // }
//
//   @override
//   void dispose() {
//     ///ASIF COMMENTED FOR WEB
//     // controller?.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (!permissionGranted) {
//       return Container(
//         height: 180,
//         width: 180,
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.red, width: 2),
//           borderRadius: BorderRadius.circular(10),
//           color: Colors.grey.shade100,
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.camera_alt_outlined, size: 40, color: Colors.grey),
//             SizedBox(height: 10),
//             Text(
//               'Camera Permission\nRequired',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 color: Colors.grey.shade600,
//                 fontSize: 12,
//               ),
//             ),
//             SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: _requestCameraPermission,
//               child: Text('Allow', style: TextStyle(fontSize: 12)),
//             ),
//           ],
//         ),
//       );
//     }
//
//     return
//     ///ASIF COMMENTED FOR WEB
//
//     Container();
//     //   Container(
//     //   decoration: BoxDecoration(
//     //     border: Border.all(color: Colors.blue, width: 2),
//     //     borderRadius: BorderRadius.circular(10),
//     //   ),
//     //   child: ClipRRect(
//     //     borderRadius: BorderRadius.circular(8),
//     //     child: QRView(
//     //       key: qrKey,
//     //       onQRViewCreated: _onQRViewCreated,
//     //       overlay: QrScannerOverlayShape(
//     //         borderColor: Colors.blue,
//     //         borderRadius: 10,
//     //         borderLength: 20,
//     //         borderWidth: 3,
//     //         cutOutSize: 140,
//     //       ),
//     //     ),
//     //   ),
//     // );
//   }
// }


/// its  working fine – Test by Yasar

class QRScannerWidget extends StatefulWidget {
  final Function(String) onQRScanned;

  const QRScannerWidget({
    Key? key,
    required this.onQRScanned,
  }) : super(key: key);

  @override
  State<QRScannerWidget> createState() => _QRScannerWidgetState();
}

class _QRScannerWidgetState extends State<QRScannerWidget> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  // Updated controller type for new package
  QRViewController? controller;
  bool hasScanned = false;
  bool permissionGranted = false;

  @override
  void initState() {
    super.initState();
    _requestCameraPermission();
  }

  Future<void> _requestCameraPermission() async {
    final status = await Permission.camera.request();
    setState(() {
      permissionGranted = status == PermissionStatus.granted;
    });

    if (!permissionGranted) {
      _showPermissionDialog();
    }
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Camera Permission Required'),
        content: Text('To scan the QR code, camera access must be allowed. Go to Settings and enable it.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: Text('Settings'),
          ),
        ],
      ),
    );
  }

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller?.pauseCamera();
    } else if (Platform.isIOS) {
      controller?.resumeCamera();
    }
  }

  // Updated method for new package
  void _onQRViewCreated(QRViewController controller) {
    setState(() {
      this.controller = controller;
    });

    controller.scannedDataStream.listen((scanData) {
      if (!hasScanned && scanData.code != null) {
        setState(() {
          hasScanned = true;
        });

        // Call the callback with scanned data
        widget.onQRScanned(scanData.code!);

        controller.pauseCamera();

        // Optional: Add haptic feedback
        // if (Platform.isAndroid) {
        //   HapticFeedback.vibrate();
        // }

        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            setState(() {
              hasScanned = false;
            });
            controller.resumeCamera();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!permissionGranted) {
      return Container(
        height: 185,
        width: 185,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.red, width: 2),
          borderRadius: BorderRadius.circular(10),
          color: Colors.grey.shade100,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt_outlined, size: 40, color: Colors.grey),
            SizedBox(height: 10),
            Text(
              'Camera Permission\nRequired',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _requestCameraPermission,
              child: Text('Allow', style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
      );
    }

    // Updated QRView implementation with new package
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blue, width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: QRView(
          key: qrKey,
          onQRViewCreated: _onQRViewCreated,
          overlay: QrScannerOverlayShape(
            borderColor: Colors.blue,
            borderRadius: 10,
            borderLength: 20,
            borderWidth: 3,
            cutOutSize: 140,
          ),
        ),
      ),
    );
  }
}

/// Mobile Scanner – Test by Yasar

// class QRScannerWidget extends StatefulWidget {
//   final Function(String) onQRScanned;
//
//   const QRScannerWidget({
//     Key? key,
//     required this.onQRScanned,
//   }) : super(key: key);
//
//   @override
//   State<QRScannerWidget> createState() => _QRScannerWidgetState();
// }
//
// class _QRScannerWidgetState extends State<QRScannerWidget> {
//   final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
//
//   // Mobile scanner controller
//   MobileScannerController cameraController = MobileScannerController();
//   bool hasScanned = false;
//   bool permissionGranted = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _requestCameraPermission();
//   }
//
//   Future<void> _requestCameraPermission() async {
//     final status = await Permission.camera.request();
//     setState(() {
//       permissionGranted = status == PermissionStatus.granted;
//     });
//
//     if (!permissionGranted) {
//       _showPermissionDialog();
//     }
//   }
//
//   void _showPermissionDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Camera Permission Required'),
//         content: Text('To scan the QR code, camera access must be allowed. Go to Settings and enable it.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               Navigator.pop(context);
//               openAppSettings();
//             },
//             child: Text('Settings'),
//           ),
//         ],
//       ),
//     );
//   }
//
//   @override
//   void reassemble() {
//     super.reassemble();
//     // Mobile scanner handles this automatically
//   }
//
//   // Handle QR detection with mobile scanner
//   void _onDetect(BarcodeCapture capture) {
//     if (!hasScanned && capture.barcodes.isNotEmpty) {
//       final barcode = capture.barcodes.first;
//       if (barcode.rawValue != null) {
//         setState(() {
//           hasScanned = true;
//         });
//
//         // Call the callback with scanned data
//         widget.onQRScanned(barcode.rawValue!);
//
//         // Optional: Add haptic feedback
//         // if (Platform.isAndroid) {
//         //   HapticFeedback.vibrate();
//         // }
//
//         Future.delayed(const Duration(seconds: 2), () {
//           if (mounted) {
//             setState(() {
//               hasScanned = false;
//             });
//           }
//         });
//       }
//     }
//   }
//
//   @override
//   void dispose() {
//     cameraController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (!permissionGranted) {
//       return Container(
//         height: 180,
//         width: 180,
//         decoration: BoxDecoration(
//           border: Border.all(color: Colors.red, width: 2),
//           borderRadius: BorderRadius.circular(10),
//           color: Colors.grey.shade100,
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.camera_alt_outlined, size: 40, color: Colors.grey),
//             SizedBox(height: 10),
//             Text(
//               'Camera Permission\nRequired',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 color: Colors.grey.shade600,
//                 fontSize: 12,
//               ),
//             ),
//             SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: _requestCameraPermission,
//               child: Text('Allow', style: TextStyle(fontSize: 12)),
//             ),
//           ],
//         ),
//       );
//     }
//
//     // Updated MobileScanner implementation
//     return Container(
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.blue, width: 2),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(8),
//         child: MobileScanner(
//           controller: cameraController,
//           onDetect: _onDetect,
//           // overlay: Container(
//           //   decoration: BoxDecoration(
//           //     border: Border.all(
//           //       color: hasScanned ? Colors.green : Colors.blue,
//           //       width: 3,
//           //     ),
//           //     borderRadius: BorderRadius.circular(10),
//           //   ),
//           // ),
//         ),
//       ),
//     );
//   }
// }



