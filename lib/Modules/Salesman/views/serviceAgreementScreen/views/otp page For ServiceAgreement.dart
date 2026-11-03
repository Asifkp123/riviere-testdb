import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/home_screen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/InvoiceScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Models/productModel.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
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
    print(from + "Fffffffffffff");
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
    )
async {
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
      print("dasdasdddddddddddd");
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
    // }else {
    //   print("dasdasdddddddddddd");
    //   final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
    //   final customerDetailsModel = await salesmanPro.getCustomerDetails(request.customerId);
    //   print("products ${products.serialNumber}");
    //   if (customerDetailsModel != null) {
    //     final billId = DateTime.now().microsecondsSinceEpoch.toString();
    //     final userData = await salesmanPro.getUserData();
    //     salesmanPro.productReturnAgreement(customerDetailsModel,billId,'',"SERVICE_REQUEST","RETURN",products);
    //     salesmanPro.notifyAgreementPdf(true);
    //     callNextReplacement(
    //       ProductServiceReturnAgreementScreen(
    //         customerData: customerDetailsModel,
    //         billId: billId,
    //         userPhone: userData["phoneNumber"]??"", products: products,
    //       ),
    //       context,
    //     );
    //     salesManRequestProvider.pickUpServiceRequest(requestId,serialNumber,products);
    //   }
    //
    //   // callNextReplacement(
    //   //   PendingTaskScreenForSalesMan(
    //   //     addedbyPhone: addedByPhone,
    //   //     addedById: addedById,
    //   //     addedbyName: addedByName,
    //   //     addedRoute:route, region: regionId, regionId: regionId, taskId: '',
    //   //   ),
    //   //   context,
    //   // );
    // }
  }});
}
String getGifForCategory() {
  return 'assets/gif/serviveRight.gif';
}



class StandbyOtpPage extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String region;
  String regionId;
  String requestId;
  String from;
  String fromNew;
  String serialNumber;
  final ServiceRequestSalesMan request;
  ServiceProductModel products;

  StandbyOtpPage({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.requestId,
    required this.from,
    required this.fromNew,
    required this.serialNumber,
    required this.request,
    required this.products,
    required this.region,
    required this.regionId,
  });

  @override
  Widget build(BuildContext context) {
    print(fromNew);
    print("adsasdsdsdssadasdasdsasd");
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(fontSize: 14, color: Colors.black),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        automaticallyImplyLeading: false,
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
                child: const Column(
                  children: [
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
                  ),
                ),
                pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                showCursor: true,
                onChanged: (pin) {
                  if (pin.length == 6) {
                    callNextReplacement(
                      StandbyAddProductPage(
                        addedByPhone: addedByPhone,
                        addedById: addedById,
                        addedByName: addedByName,
                        requestId: requestId,
                        from: from,
                        fromNew: fromNew,
                        request: request,
                        region: region,
                        regionId: regionId,
                        serialNumber: serialNumber,
                        products: products,
                      ),
                      context,
                    );
                  }
                },
              ),
              const SizedBox(height: 25),
              TextButton(
                onPressed: () {},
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
    );
  }
}


class StandbyAddProductPage extends StatefulWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String region;
  String regionId;
  String requestId;
  String from;
  String fromNew;
  String serialNumber;
  final ServiceRequestSalesMan request;
  ServiceProductModel products;

  StandbyAddProductPage({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.requestId,
    required this.from,
    required this.fromNew,
    required this.serialNumber,
    required this.request,
    required this.products,
    required this.region,
    required this.regionId,
  });

  @override
  State<StandbyAddProductPage> createState() => _StandbyAddProductPageState();
}

class _StandbyAddProductPageState extends State<StandbyAddProductPage> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Add Product",
        fontSize: 16,
        showBackButton: true,
          onBackPressed: () {
            back(context);
          },
      ),
      body: Consumer<SalesManProvider>(
        builder: (context, salesManPro, child) {
          final selectedItems = salesManPro.getSelectedExtraAgreementItems();

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      PrimaryButton_Widget(
                        text: 'Add Products +',
                        backgroundColor: blueF3FF,
                        textColor: blue3F9D,
                        width: width / 1.1,
                        fontweight: wt400,
                        onPressed: () {

                          salesManPro.clearExtraAgreementControllers();
                          showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (BuildContext context58) {
                              return Dialog(
                                insetPadding: const EdgeInsets.symmetric(
                                    horizontal: 15, vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20.0),
                                ),
                                child: const ShowStandbyProductDialoge(),
                              );
                            },
                          );
                        },
                      ),
                      sizedBoxHT15,
                      if (selectedItems.isNotEmpty) ...[
                        Consumer<SalesManProvider>(
                            builder: (context33,salesManPro,child) {
                              return ListView.builder(
                                  itemCount:salesManPro.getSelectedExtraAgreementItems().length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context5,int index){
                                    var item=salesManPro.getSelectedExtraAgreementItems()[index];
                                    String saleType="";
                                    int  quantity=0;
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 16.0),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 13),
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(24),
                                        ),
                                        child: Column(
                                          children: [
                                            sizedBoxHT10,
                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Text_Widget(
                                                    text: item.productName,
                                                    fontSize: font15,
                                                    fontweight: wt500,
                                                    color: blue3F9D,
                                                    textOverflow: TextOverflow.ellipsis,
                                                  ),
                                                ),

                                                Row(
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        final salesExPro = Provider.of<SalesExecutiveProvider>(
                                                          context,
                                                          listen: false,
                                                        );


                                                        salesExPro.unselectAccessories(
                                                          item.productName,
                                                          salesExPro.extraAgreementAccessoriesList,
                                                        );
                                                      },
                                                      child: const Icon(
                                                        Icons.close,
                                                        size: 25,
                                                        color: Colors.red,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT20,
                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                              children: [
                                                SizedBox(
                                                  width: width / 3.5,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    children: [
                                                      const Icon(
                                                        CupertinoIcons.tag,
                                                        size: 24,
                                                        color: black0000,
                                                      ),
                                                      sizedBoxWT12,
                                                      Text_Widget(
                                                        text: item.plans,
                                                        fontSize: font16,
                                                        fontweight: wt600,
                                                      ),
                                                    ],
                                                  ),
                                                ),

                                              ],
                                            ),
                                            sizedBoxHT5,
                                            Divider(
                                              color: Colors.grey.shade400,
                                              thickness: 0.8,
                                            ),
                                            Consumer2<SalesExecutiveProvider,SalesManProvider>(
                                                builder: (context58, value1,salesmanPro, child) {
                                                  return Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: <Widget>[
                                                      Transform.scale(
                                                        scale: 1.3,
                                                        child: Radio<String>(
                                                          value: 'Sale',
                                                          activeColor: blue3F9D,
                                                          groupValue: item.plans,
                                                          onChanged:(String? value){
                                                            salesmanPro.setExtraAccessoriesPaymentPlans(item.productName,value!);
                                                          },
                                                        ),
                                                      ),
                                                      Text_Widget(
                                                        text: 'Sale',
                                                        fontSize: font14,
                                                        fontweight: wt600,
                                                      ),
                                                      Transform.scale(
                                                        scale: 1.3,
                                                        child: Radio<String>(
                                                          value: 'Facility',
                                                          activeColor: blue3F9D,
                                                          groupValue: item.plans,
                                                          onChanged:(String? value){
                                                            salesmanPro.setExtraAccessoriesPaymentPlans(item.productName,value!);
                                                          },
                                                        ),
                                                      ),
                                                      Text_Widget(
                                                        text: 'Facility',
                                                        fontSize: font14,
                                                        fontweight: wt600,
                                                      ),


                                                    ],
                                                  );
                                                }),

                                          ],
                                        ),
                                      ),
                                    );

                                  });
                            }
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // ✅ Bottom Buttons
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 10),
                child: SafeArea(
                  child: Row(
                    children: [
                      // Cancel - always visible
                      Expanded(
                        child: SecondaryButton_Widget(
                          text: "Cancel",
                          onPressed: () {
                            // Clear all selections
                            final salesExPro =
                            Provider.of<SalesExecutiveProvider>(
                                context,
                                listen: false);
                            for (var item in salesExPro
                                .extraAgreementAccessoriesList) {
                              item.isSelected = false;
                              item.salesCount = 0;
                            }
                            salesExPro.notifyListeners();
                            finish(context);
                          },
                        ),
                      ),

                      // ✅ Get OTP - only visible when product selected
                      if (selectedItems.isNotEmpty) ...[
                        sizedBoxWT10,
                        Expanded(
                          child: PrimaryButton_Widget(
                            text: "Get OTP",
                            backgroundColor: blue3F9D,
                            textColor: Colors.white,
                            onPressed: () {
                              print("Selected Product for Standby: ${selectedItems.map((e) => e.productName).join(', ')}");
                              callNextReplacement(
                                StandbyVerifyOtpPage(
                                  addedByPhone: widget.addedByPhone,
                                  addedById: widget.addedById,
                                  addedByName: widget.addedByName,
                                  requestId: widget.requestId,
                                  from: widget.from,
                                  fromNew: widget.fromNew,
                                  request: widget.request,
                                  region: widget.region,
                                  regionId: widget.regionId,
                                  serialNumber: widget.serialNumber,
                                  products: widget.products,selectedProductName: ""
                                ),
                                context,
                              );
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
class ShowStandbyProductDialoge extends StatelessWidget {
  const ShowStandbyProductDialoge({super.key});

  // Filter only these 2 products
  final List<String> _allowedProducts = const [
    "Used Hot & Cool Dispenser",
    "Fresh Hot & Cool Dispenser",
    "RT-16C HOT&COOL DISPENSER",
    "RT-16E HOT&COOL DISPENSER",
    "RT-225B HOT&COOL DISPENSER"
  ];

  @override
  Widget build(BuildContext context) {
    print("asdasdasdasdasasd");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async {
        final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
        salesmanPro.resetInvalidPrices();
        return true;
      },
      child: Stack(
        children: [
      Consumer2<SalesExecutiveProvider,SalesManProvider>(
    builder: (context33,salesExPro,saleValue,child) {
      print(salesExPro.multiQRSerialData);
      print("salesExPro.multiQRSerialData");
              return Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: whiteF7F7,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      sizedBoxHT8,
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text_Widget(
                            text: 'Select Product',
                            fontSize: font12,
                            color: grey5454,
                          ),
                        ),
                      ),
                      Consumer2<SalesExecutiveProvider, SalesManProvider>(
                        builder: (context33, salesExPro, salesmanPro, child) {

                          final filteredList = salesExPro
                              .extraAgreementAccessoriesList
                              .where((item) =>
                              _allowedProducts.contains(item.productName))
                              .toList();

                          return ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filteredList.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context25, int index) {
                              var item = filteredList[index];
                              return InkWell(
                                onTap: () async {
                                  print('${item.productId} StandbyProduct');

                                  final stockId = await salesmanPro
                                      .getUnifiedRouteId(context);
                                  if (stockId == null) return;

                                  final int stockCount =
                                  await salesmanPro.getStockCount(
                                    stockId,
                                    item.productId,
                                  );

                                  if (stockCount <= 0) {
                                    showToast('⚠️ No stock available for this item');
                                    return;
                                  }

                                  if (item.isSelected) {
                                    salesExPro.unselectAccessories(
                                      item.productName,
                                      salesExPro.extraAgreementAccessoriesList,
                                    );
                                  } else {
                                    for (var i in salesExPro.extraAgreementAccessoriesList) {
                                    i.isSelected = false;
                                  }
                                    salesExPro.selectAccessories(
                                      item.productName,
                                      salesExPro.extraAgreementAccessoriesList,
                                      isStandby: true,
                                    );

                                    bool hasQRProducts =
                                    salesExPro.checkForQRRequiredProducts(
                                      salesExPro.extraAgreementAccessoriesList,
                                    );

                                    if (hasQRProducts) {
                                      salesExPro.startQRScanningProcess(
                                        salesExPro.extraAgreementAccessoriesList,
                                      );

                                      Future.delayed(
                                          const Duration(milliseconds: 80), () {
                                        salesExPro.showQRDialog(
                                          context,
                                          salesExPro.extraAgreementAccessoriesList,
                                        );
                                      });

                                      Navigator.pop(context); // close dialog
                                    } else {
                                      Navigator.pop(context); // close dialog
                                    }
                                  }

                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 10),
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 5),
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
                                        child: Image.network(item.productImage,errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            color: Colors.grey[200],
                                            child: const Icon(
                                              Icons.broken_image_outlined,
                                              color: Colors.grey,
                                              size: 32,
                                            ),
                                          );
                                        },),
                                      ),
                                      Expanded(
                                        child: Text_Widget(
                                          text: item.productName,
                                          fontSize: font12,
                                        ),
                                      ),
                                      // ✅ No price shown
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                      sizedBoxHT15,
                    ],
                  ),
                ),
              );
            },
          ),
          // Close button
          Positioned(
            top: 0,
            right: 0,
            child: Consumer<SalesExecutiveProvider>(
              builder: (context33, salesExPro, child) {
                return IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.close),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class StandbyVerifyOtpPage extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String region;
  String regionId;
  String requestId;
  String from;
  String fromNew;
  String serialNumber;
  String selectedProductName;
  final ServiceRequestSalesMan request;
  ServiceProductModel products;

  StandbyVerifyOtpPage({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.requestId,
    required this.from,
    required this.fromNew,
    required this.serialNumber,
    required this.request,
    required this.products,
    required this.region,
    required this.regionId,
    required this.selectedProductName,
  });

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

    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        automaticallyImplyLeading: false,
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
                  children: [
                    const Text(
                      "Detecting OTP (29 s)",
                      style: TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 25),
                    const Text(
                      'We have sent a 6-digit password on your mobile number',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      addedByPhone,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 25),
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
                  ),
                ),
                pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                showCursor: true,
                onChanged: (pin) {
                  if (pin.length == 6) {
                    _processStandbyAgreement(context);
                  }
                },
              ),
              const SizedBox(height: 25),
              // TextButton(
              //   onPressed: () {},
              //   child: Text(
              //     'Resend OTP',
              //     style: GoogleFonts.poppins(
              //       textStyle: const TextStyle(
              //         fontSize: 14,
              //         fontWeight: FontWeight.w500,
              //         color: Colors.blue,
              //         decoration: TextDecoration.underline,
              //         decorationColor: Colors.blue,
              //         decorationThickness: 2,
              //         decorationStyle: TextDecorationStyle.solid,
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _processStandbyAgreement(BuildContext context) async {
    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(color: blue3F9D),
                const SizedBox(height: 16),
                const Text_Widget(
                  text: "Processing...",
                  fontSize: 13,
                  fontweight: FontWeight.w500,
                ),
              ],
            ),
          ),
        );
      },
    );

    final salesManRequestProvider =
    Provider.of<Servicerequestcontrollers>(context, listen: false);
    final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
    final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);

    final customerDetailsModel =
    await salesmanPro.getCustomerDetails(request.customerId);

    if (customerDetailsModel != null) {
      final billIdEx = DateTime.now().microsecondsSinceEpoch.toString();
      await Future.delayed(const Duration(milliseconds: 5));
      final billIdRt = DateTime.now().microsecondsSinceEpoch.toString();
      final userData = await salesmanPro.getUserData();

      final selectedExtraItems = salesmanPro.getSelectedExtraAgreementItems();
print("Selected Extra Items for Standby Agreement: ${selectedExtraItems.map((e) => e.productName).join(', ')}");


        await salesExPro.allSerialNumbersAdd(
          customerId: customerDetailsModel.customerId,
          customerName: customerDetailsModel.customerName,
          customerPhone: customerDetailsModel.customerPhone,
          route: customerDetailsModel.route,
          routeId: customerDetailsModel.routeId,
          region: customerDetailsModel.region,
          regionId: customerDetailsModel.regionId,
          saleDate: DateTime.now().toString(),
          saleDateMilli: DateTime.now().millisecondsSinceEpoch,
        );

      if (selectedExtraItems.isNotEmpty) {
        final extraItem = selectedExtraItems.first;

        await salesmanPro.processExtraAgreementForStandby(
          customerData: customerDetailsModel,
          billId: billIdEx,
          userData: userData,
          extraProduct: extraItem,
          fromNew: "Standby",
        );
      }
      print("rertunrcccccc");
      await salesmanPro.productReturnAgreement(
        customerDetailsModel,
        billIdRt,
        '',
        "SERVICE_REQUEST",
        "RETURN",
        products,
      );

      salesmanPro.notifyAgreementPdf(true);
      salesManRequestProvider.pickUpServiceRequest(
          requestId, serialNumber, products);
      Navigator.of(context).pop();


      callNextReplacement(
        ProductServiceReturnAgreementScreen(
          customerData: customerDetailsModel,
          billId: billIdRt,
          billIdExtra: billIdEx,
          userPhone: userData["phoneNumber"] ?? "",
          products: products,
          fromNew: "Standby",
        ),
        context,
      );
    }
  }
}
