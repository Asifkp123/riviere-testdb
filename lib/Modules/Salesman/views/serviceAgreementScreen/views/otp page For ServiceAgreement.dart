import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/home_screen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/InvoiceScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Models/productModel.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/ServiceRequestControllers.dart';
import '../../../controllers/serviceAgreementController.dart';
import '../../../models/serviceRequestSalesman.dart';
import '../../../pdfGenerate/invoicePdfForSalesMan.dart';
import '../../homeScreen/views/phoneOrderScreen/scanqrforreplace.dart';
import '../../serviceRequestScreen/productServiceReturnAgreement_view.dart';
import '../../serviceRequestScreen/serviceRequestListScreen.dart';
import 'ServiceAgreementInvoiceScreen.dart';
import 'invoiceServiseAgreement.dart';


class OtpPageServiceAgreement extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String region;
  String regionId;
  String requestId;
  String from;String serialNumber;
 final ServiceRequestSalesMan request;
  ServiceProductModel products;
  OtpPageServiceAgreement({super.key,required this.addedById,required this.addedByName,required this.region,required this.regionId,
    required this.addedByPhone,required this.requestId,required this.from,required this.serialNumber,required this.request,
    required this.products});


  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(fontSize: 14, color: Colors.black),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        automaticallyImplyLeading: false,
        // leading: IconButton(
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        //   icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        // ),
        title: const Text(
          "OTP Verification",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              const SizedBox(height: 35),
              Container(
                padding: EdgeInsets.symmetric(horizontal: width / 30),
                child: Column(
                  children:  [
                    Text(
                      "Detecting OTP (29 s)",
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 25),
                    Text(
                      'We have sent a 6-digit password on your mobile number',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    Text(
                      addedByPhone,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12),
                    ),
                    SizedBox(height: 25),
                  ],
                ),
              ),
              Pinput(
                length: 6,
                defaultPinTheme: defaultPinTheme.copyWith(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: whiteFFFF,
                    )),
                pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                showCursor: true,
                onChanged: (pin){
                  if(pin.length==6){
                    _showCustomBottomSheetAndNavigate(context,addedById,addedByName,addedByPhone,region,regionId,requestId,from,serialNumber,request,products);

                  }
                },
              ),
              const SizedBox(height: 25),
              TextButton(
                onPressed: () {

                },
                child: Text(
                  'Resend OTP',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blue,
                      decorationThickness: 2,
                      decorationStyle: TextDecorationStyle.solid,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      // bottomNavigationBar: Padding(
      //   padding: const EdgeInsets.symmetric(vertical: 33,horizontal: 20),
      //   child: SizedBox(
      //     height: 52,
      //     child: ElevatedButton(
      //       onPressed: () {
      //       },
      //       style: ElevatedButton.styleFrom(
      //         elevation: 0,
      //         backgroundColor: Color(0xff2C3F9D),
      //         shape: RoundedRectangleBorder(
      //           borderRadius: BorderRadius.circular(34),
      //         ),
      //       ),
      //       child: const Text(
      //         "Verify",
      //         style: TextStyle(fontSize: 16, color: Colors.white),
      //       ),
      //     ),
      //   ),
      // ),
    );
  }
}
Future<void> _showCustomBottomSheetAndNavigate(BuildContext context,String addedById,String addedByName,String addedByPhone,
    String region,String regionId,String requestId,String from,String serialNumber, ServiceRequestSalesMan request,ServiceProductModel products
    ) async {
  String gifImage = getGifForCategory();
  final salesManRequestProvider = Provider.of<Servicerequestcontrollers>(
      context, listen: false);
  final   serviceProvider =Provider.of<ServiceAgreementProviderForSalesMan>(
      context, listen: false);
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      return Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: from=="returnProduct"?    Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: Image.asset(
                  gifImage,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              Text_Widget(
                text: "Product Successfully Replaced",
                fontSize: 13,
                fontweight: wt500,
                color: black0000,
              ),
            ],
          ),
        ):
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipOval(
                child: Image.asset(
                  gifImage,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              Text_Widget(
                text: "Product Successfully Picked up",
                fontSize: 13,
                fontweight: wt500,
                color: black0000,
              ),
            ],
          ),
        ),
      );
    },
  );

  final prefs = await SharedPreferences.getInstance();
  String route = prefs.getString('route')??"";
  String region = prefs.getString('region')??"";
  String regionId = prefs.getString('regionId')??"";
  Future.delayed(const Duration(seconds: 1), () async {
    print(from + "Fffffffffffff");

    if (from == 'Standby') {
      salesManRequestProvider.standByServiceRequest(requestId);
      salesManRequestProvider.addExtraAgreementFromServiceRequest(context,request.customerId,addedById,addedByName,addedByPhone,request.serviceRequestId);
      callNextReplacement(
        ScanQrScreenForProductReplace(
          userPhone: addedByPhone,
          userId: addedById,
          userName: addedByName,
          request: request,
          userDesignation: '',
          userRegionId: '',
          userPhoto: ' ',
          from: '',
          userRouteNumber: '',
          userRegion: '',
        ),
        context,
      );
    }
    else if(from=="returnProduct"){
      salesManRequestProvider.addReturnAgreementFromServiceRequest(context,request.customerId,addedById,addedByName,addedByPhone,request.serviceRequestId);
      salesManRequestProvider.returnedServiceRequest(requestId);

      salesManRequestProvider.notifyAgreementPdfServiceRequest(true);
      callNextReplacement(Serviceagreementinvoicescreen(customerData: request, billId:'', totalAmount:0,userPhone:addedByPhone, fromWhere: '', userDesignation: 'Salesman',), context);
      // ServiceAgreementsPdfExportInDb.shareServiceAgreementPdfServiceRequest(
      //     agreementType:'Return',
      //     customerData: request,
      //     serviceProvider: serviceProvider,
      //     totalAmount: 0.0,
      //     userPhone: request.customerPhone,
      //     context: context
      // );
    }else {
      final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
      final customerDetailsModel = await salesmanPro.getCustomerDetails(request.customerId);
      print("products ${products.serialNumber}");
      if (customerDetailsModel != null) {
        final billId = DateTime.now().microsecondsSinceEpoch.toString();
        final userData = await salesmanPro.getUserData();
        salesmanPro.productReturnAgreement(customerDetailsModel,billId,'',"SERVICE_REQUEST","RETURN",products);
        salesmanPro.notifyAgreementPdf(true);
        callNextReplacement(
          ProductServiceReturnAgreementScreen(
            customerData: customerDetailsModel,
            billId: billId,
            userPhone: userData["phoneNumber"]??"", products: products,
          ),
          context,
        );
        salesManRequestProvider.pickUpServiceRequest(requestId,serialNumber,products);
      }

      // callNextReplacement(
      //   PendingTaskScreenForSalesMan(
      //     addedbyPhone: addedByPhone,
      //     addedById: addedById,
      //     addedbyName: addedByName,
      //     addedRoute:route, region: regionId, regionId: regionId, taskId: '',
      //   ),
      //   context,
      // );
    }
  });
}


String getGifForCategory() {
  return 'assets/gif/serviveRight.gif';
}
