import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/Service%20Agreement%20For%20PhoneOrder.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Models/productModel.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addProductScreen_AddEnquirySE.dart';
import '../../../../controllers/salesManProvider.dart';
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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar:  Appbar_Widget(
        title: "Pick Up",
        fontSize: 16,
        showBackButton: true,
        onBackPressed:() =>  finish(context),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [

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

                  Consumer<SalesManProvider>(
                      builder: (context3,salesmanPro,child) {
                      return SizedBox(
                        height: 185,
                        width: 185,
                        child: QRScannerWidget(
                          onQRScanned: (scannedData) {
                          salesmanPro.setPickupProductData(scannedData);
                          },
                        ),
                      );
                    }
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
                  Consumer<SalesManProvider>(
                    builder: (context3,salesmanPro,child) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: TextFormField(
                          controller:salesmanPro.pickUpProductSerialCt,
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
                      );
                    }
                  ),
                  sizedBoxHT29,
                  Consumer<SalesManProvider>(
                      builder: (context33,salesmanPro,child) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 16, right: 16),
                        child: PrimaryButton_Widget(
                            text: 'Submit',
                            backgroundColor: blue3F9D,
                            textColor: Colors.white,
                            height: 47,
                            width: width / 1.1,
                            fontweight: wt400,
                            onPressed:salesmanPro.servicePickUpLoader?null: () async {
                              if(salesmanPro.pickUpProductSerialCt.text.isNotEmpty){
                                salesmanPro.isLoadingPickUp(true);

                                final product = await salesmanPro.getServiceProductIfExists(salesmanPro.pickUpProductSerialCt.text);
                                if (product != null) {
                                  print("✅ Found product: ${product.productName}, price: ${product.price} returnid ${product.returnProductId}");
                                  alertPickUpScanQr(context,addedById,addedByName,addedByPhone,requestId,request,salesmanPro.pickUpProductSerialCt.text,product);
                                  salesmanPro.isLoadingPickUp(false);
                                } else {
                                  print("❌ Product not found or not active");
                                  showSnackbar(context, 'Product not found or not active');
                                  salesmanPro.isLoadingPickUp(false);
                                }
                              }

                            }),
                      );
                    }
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void alertPickUpScanQr(BuildContext context,String addedById,String addedByName,String addedByPhone,String reqID,
      ServiceRequestSalesMan request,String serialNo,ServiceProductModel products) {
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
              const Text_Widget(
                text: "Product Serial Number",
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: grey5454,
              ),
              Text_Widget(
                text: serialNo,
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
                          print("Continue pressed with serialNo: $serialNo, product: ${products.productName}");
                          Navigator.of(context).pop();
                          // pickupSuccessAlertDialog(context,addedById,addedByName,addedByPhone);

                          callNextReplacement(ServiceAgreementForPhoneOrder(addedByPhone: addedByPhone,addedById: addedById,
                            addedByName: addedByName,requestId:requestId,from:"pickup",
                          request: request, region: region, regionId: regionId, serialNumber: serialNo, products:products,), context);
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
class PickUpScreenStandBy extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String region;
  String regionId;
  String requestId;
  final ServiceRequestSalesMan request;
  PickUpScreenStandBy({super.key,required this.addedById,required this.addedByName,
     required this.addedByPhone,required this.region,required this.regionId,required this.requestId,required this.request});

  @override
  Widget build(BuildContext context) {
    // Future.delayed(const Duration(seconds: 2), () {
    //   alertPickUpScanQr(context,addedById,addedByName,addedByPhone,requestId,request);
    // });
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar:  Appbar_Widget(
        title: "Stand By",
        fontSize: 16,
        showBackButton: true,
        onBackPressed:() =>  finish(context),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [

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

                  Consumer<SalesManProvider>(
                      builder: (context3,salesmanPro,child) {
                      return SizedBox(
                        height: 185,
                        width: 185,
                        child: QRScannerWidget(
                          onQRScanned: (scannedData) {
                          salesmanPro.setPickupProductData(scannedData);
                          },
                        ),
                      );
                    }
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
                  Consumer<SalesManProvider>(
                    builder: (context3,salesmanPro,child) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: TextFormField(
                          controller:salesmanPro.pickUpProductSerialCt,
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
                      );
                    }
                  ),
                  sizedBoxHT29,
                  Consumer<SalesManProvider>(
                      builder: (context33,salesmanPro,child) {
                      return Padding(
                        padding: const EdgeInsets.only(left: 16, right: 16),
                        child: PrimaryButton_Widget(
                            text: 'Submit',
                            backgroundColor: blue3F9D,
                            textColor: Colors.white,
                            height: 47,
                            width: width / 1.1,
                            fontweight: wt400,
                            onPressed:salesmanPro.servicePickUpLoader?null: () async {
                              if(salesmanPro.pickUpProductSerialCt.text.isNotEmpty){
                                salesmanPro.isLoadingPickUp(true);

                                final product = await salesmanPro.getServiceProductIfExists(salesmanPro.pickUpProductSerialCt.text);
                                if (product != null) {
                                  print("✅ Found product: ${product.productName}, price: ${product.price} returnid ${product.returnProductId}");
                                  alertPickUpScanQr(context,addedById,addedByName,addedByPhone,requestId,request,salesmanPro.pickUpProductSerialCt.text,product);
                                  salesmanPro.isLoadingPickUp(false);
                                } else {
                                  print("❌ Product not found or not active");
                                  showSnackbar(context, 'Product not found or not active');
                                  salesmanPro.isLoadingPickUp(false);
                                }
                              }

                            }),
                      );
                    }
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void alertPickUpScanQr(BuildContext context,String addedById,String addedByName,String addedByPhone,String reqID,
      ServiceRequestSalesMan request,String serialNo,ServiceProductModel products) {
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
              const Text_Widget(
                text: "Product Serial Number",
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: grey5454,
              ),
              Text_Widget(
                text: serialNo,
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
                            addedByName: addedByName,requestId:requestId,from:"pickup",fromNew: 'Standby',
                          request: request, region: region, regionId: regionId, serialNumber: serialNo, products:products,), context);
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

