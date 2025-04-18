import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../Constants/pdfGenerate.dart';
import '../../../../Widgets/AlertBoxes/alertBox_Approved.dart';
import '../../../Salesman/views/homeScreen/widgets/invoiceScreen.dart';
import '../../controller/salesExecutiveProvider.dart';
import '../../models/customerDetailsModel.dart';

class Salesdetailsscreenforhomescreentabsalescustomers extends StatelessWidget {
  final CustomerDetailsModel customerData;
  const Salesdetailsscreenforhomescreentabsalescustomers({super.key,required this.customerData});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        backgroundColor: whiteFFFF,
        title: 'Sales Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<MainProvider>(builder: (context, value, child) {
                return InkWell(
                  onTap: () {
                    value.toggle(); // Toggle function from provider
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
                          spreadRadius: 0.5,
                          blurRadius: 1,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sizedBoxHT10,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                sizedBoxHT10,
                                const CircleAvatar(
                                  radius: 22,
                                  backgroundColor: whiteFFFF,
                                  backgroundImage: AssetImage(
                                      'assets/icons/person2_Icon.png'),
                                ),
                              ],
                            ),
                            sizedBoxWT5,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: customerData.customerName,
                                  fontSize: font14,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text: customerData.customerPhone,
                                  fontSize: font14,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.person_2_outlined,
                                        color: blue3F9D,
                                        size: 12,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 2),
                                        child: Text_Widget(
                                          text: customerData.classification,
                                          fontSize: font10,
                                          color: blue3F9D,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(top: 16),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 11, horizontal: 28),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: greyF4F5,
                              ),
                              child: Column(
                                children: [
                                  Text_Widget(
                                      text: 'Customer Status',
                                      fontSize: font10),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: 'Active',
                                    fontSize: font16,
                                    fontweight: wt700,
                                    color: greenCB00,
                                  )
                                ],
                              ),
                            ),
                            sizedBoxWT5,
                            Expanded(
                              child: Container(
                                margin: const EdgeInsets.only(top: 16),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 11, horizontal: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: greyF4F5,
                                ),
                                child: Column(
                                  children: [
                                    Text_Widget(
                                        text: 'Weekly Average Consumption',
                                        fontSize: font10),
                                    sizedBoxHT3,
                                    Text_Widget(
                                      text: customerData.weeklyConsumption.toString(),
                                      fontSize: font16,
                                      fontweight: wt700,
                                      color: blue8ED0,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                    text: "DSR Bottles",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(text: customerData.dsrBottles.toString(), fontSize: font14),
                              ],
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      print('map Button clicked');
                                      launchMaps(customerData.latitude,customerData.longitude);

                                    },
                                    child: Image.asset(
                                      'assets/mapButton.png',
                                      scale: 2.5,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () {
                                      whatsappLaunch(number: customerData.customerPhone, message: '');
                                    },
                                    child: Image.asset(
                                      'assets/whatsAppButton.png',
                                      scale: 2.5,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () {
                                      launchUrl(Uri.parse("tel://${customerData.customerPhone}"));
                                    },
                                    child: Image.asset(
                                      'assets/callButton.png',
                                      scale: 2.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Text_Widget(
                            text: "Building Name",
                            color: grey9B9B,
                            fontSize: font12),
                        sizedBoxHT5,

                        Text_Widget(
                            text:customerData.buildingName, fontSize: font14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Region",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: customerData.region, fontSize: font14),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Route",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: customerData.route, fontSize: font14),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Floor",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: customerData.floor, fontSize: font14),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sizedBoxHT10,
                                  Text_Widget(
                                      text: "Room Number",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: customerData.roomNumber.isNotEmpty?customerData.roomNumber:'Nil', fontSize: font14),
                                ],
                              ),
                            )
                          ],
                        ),
                        sizedBoxHT10,
                        // Expanded content
                        if (value.isExpanded)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Bottle Price",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: "${customerData.customerPrice} AED",
                                              fontSize: font14),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: SizedBox(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Customer ID",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: customerData.customerId, fontSize: font14),
                                        ],
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        Text_Widget(
                                            text: "Service Day",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: customerData.serviceDay, fontSize: font14),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        Text_Widget(
                                            text: "Next Service Date",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text:customerData.lastServiceDate!=null?outputDateFormat1.format(customerData.lastServiceDate!.add(const Duration(days:7))):"-",
                                            fontSize: font14),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "WhatsApp Number",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: customerData.whatsappNumber, fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Email ID",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: customerData.email.isNotEmpty?customerData.email:'Nil', fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Location",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: customerData.location, fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Street Name",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: customerData.streetName, fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Main Road",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(text: customerData.mainRoad, fontSize: font14),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  // Expanded(
                                  //   child: Column(
                                  //     crossAxisAlignment:
                                  //         CrossAxisAlignment.start,
                                  //     children: [
                                  //       sizedBoxHT10,
                                  //       Text_Widget(
                                  //           text: "Salesman",
                                  //           color: grey9B9B,
                                  //           fontSize: font12),
                                  //       sizedBoxHT5,
                                  //       Text_Widget(
                                  //           text: "Salesman Name",
                                  //           fontSize: font14),
                                  //     ],
                                  //   ),
                                  // ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        sizedBoxHT10,
                                        Text_Widget(
                                            text: "Sales Executive",
                                            color: grey9B9B,
                                            fontSize: font12),
                                        sizedBoxHT5,
                                        Text_Widget(
                                            text: customerData.addedByName,
                                            fontSize: font14),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Previous Supplier",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: customerData.previousSupplier.isNotEmpty?customerData.previousSupplier:'Nil', fontSize: font14),
                              sizedBoxHT10,
                              Text_Widget(
                                  text: "Remarks",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: customerData.remarks.isNotEmpty?customerData.remarks:"Nil",
                                  fontSize: font14),
                            ],
                          ),

                        InkWell(
                            onTap: () {
                              value.toggle(); // Toggle function from provider
                            },
                         child:  Container(
                              margin: const EdgeInsets.only(top: 8,bottom: 8),
                              padding: const EdgeInsets.all(4),
                              // width: width / 1.1,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: blueF3FF,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Column(
                                    children: [
                                      Icon(
                                        Icons.keyboard_arrow_up_outlined,
                                        color: blue3F9D,
                                        size: 10,
                                      ),
                                      Icon(
                                        Icons.keyboard_arrow_down_outlined,
                                        color: blue3F9D,
                                        size: 10,
                                      ),
                                    ],
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: value.isExpanded? 'View Less' : 'View More',
                                    fontSize: font11,
                                    color: blue3F9D,
                                    fontweight: wt500,
                                  ),
                                ],
                              )),
                        ),
                      ],
                    ),
                  ),
                );
              }),
              sizedBoxHT15,
              customerData.isExistingCustomer!="YES"?
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 15),
                    decoration: BoxDecoration(
                        color: whiteFFFF, borderRadius: BorderRadius.circular(24)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "New Agreement",
                              fontSize: 15,
                              color: blue3F9D,
                              fontweight: wt500,
                            ),
                            const SizedBox(height: 10,),
                            Consumer<SalesExecutiveProvider>(
                                builder: (context32,provider,child) {
                                  return provider.isDownloading? Container(
                                    height: 50,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(

                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const SizedBox(
                                      height: 24,
                                      width: 24,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    ),
                                  ):
                                  InkWell(
                                    onTap: () async {
                                      if (provider.isDownloading) {
                                        showCustomSnackBar(context);
                                        return; // Exit if already processing
                                      }
                                      provider.downloadLoaderOn();
                                      List<Map<String, dynamic>> items = [];
                                      final bottle = customerData.fiveGallonBottle;
                                      if (bottle.deposit != 0) {
                                        final depositAmount = bottle.deposit *(provider.fiveGallonBottlePrice);
                                        items.add({
                                          'name': 'Five Gallon Bottle',
                                          'type': 'Deposit',
                                          'quantity':customerData.fiveGallonBottle!.deposit,
                                          'rate': (provider.fiveGallonBottlePrice+provider.waterPrice).toString(),
                                          'amount': depositAmount.toString(),
                                        });
                                      }

                                      if (bottle.facility != 0) {
                                        const facilityAmount = 0.0;
                                        items.add({
                                          'name': 'Five Gallon Bottle',
                                          'type': 'Facility',
                                          'quantity':customerData.fiveGallonBottle.facility,
                                          'rate': '0.0',
                                          'amount': facilityAmount.toString(),
                                        });
                                      }
                                      if(customerData.products.isNotEmpty){
                                        customerData.products.forEach((key, value) {
                                          final planType = (value.plans == 'Sale' || value.plans == 'Facility') ? value.plans ?? '' : 'Sale';
                                          final amount = value.plans == 'Facility'?'0.0':value.price * value.quantity;
                                          final rate =value.plans == 'Facility'?'0.0' : value.price?.toString() ;
                                          if(value.productCategory=="Accessories"){
                                            items.add({
                                              'name': value.productName,
                                              'type': planType,
                                              'quantity': value.quantity,
                                              'rate': rate,
                                              'amount': amount.toString(),
                                            });
                                          }
                                        });
                                      }

                                      double totalAmount = items.fold(0.0, (price, element) => (price + double.parse(element['amount'])));
                                      final pdfBytes = await AgreementPDFGenerator.generateAgreementPDF(
                                          customerName: customerData.customerName,
                                          address: '${customerData.region},Route ${customerData.route}, ${customerData.buildingName},${customerData.buildingNumber},',
                                          buildingName: ' ${customerData.buildingName}',
                                          buildingNumber: ' ${customerData.buildingNumber}',
                                          floorNumber: ' ${customerData.floor}',
                                          roomNumber: ' ${customerData.roomNumber}',
                                          phone: customerData.customerPhone,
                                          email: customerData.email,
                                          refNo:customerData.customerId.substring(customerData.customerId.length - 3),
                                          date: provider.outputDateFormat.format(customerData.createdAt!),
                                          serviceDay:customerData.serviceDay,
                                          salesExecutive:customerData.serviceDay ,
                                          paymentType:customerData.paymentType.join(','),
                                          items: items,
                                          totalAmount:totalAmount,
                                          route: customerData.route,billid:DateTime.now().millisecond.toString(),region: customerData.region,context: context
                                      );

                                      // await Printing.layoutPdf(onLayout: (_) => pdfBytes);
                                      var random = Random();
                                      int randomNumber = random.nextInt(99);
                                      await Printing.sharePdf(bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
                                      // provider.downloadLoaderOff();


                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                                      decoration: BoxDecoration(
                                          border: Border.all(color: blue3F9D, width: 0.5),
                                          borderRadius: BorderRadius.circular(11)),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/pdf_Img.png",
                                            scale: 2.3,
                                          ),
                                          sizedBoxWT3,
                                          Text_Widget(
                                            text: "Share Agreement",
                                            fontSize: 13,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }
                            )
                          ],
                        ),
                        sizedBoxHT10,

                      ],
                    ),
                  ),
                  sizedBoxHT15,
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 15),
                    decoration: BoxDecoration(
                        color: whiteFFFF, borderRadius: BorderRadius.circular(24)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Invoice",
                              fontSize: 15,
                              color: blue3F9D,
                              fontweight: wt500,
                            ),
                            const SizedBox(height: 10,),
                            Consumer<SalesExecutiveProvider>(
                                builder: (context32,provider,child) {
                                  return provider.isDownloadinginvoice?  Container(
                                    height: 50,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(

                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const SizedBox(
                                      height: 24,
                                      width: 24,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    ),
                                  ):
                                  InkWell(
                                    onTap: () async {
                                      if (provider.isDownloadinginvoice) {
                                        showCustomSnackBar(context);
                                        return; // Exit if already processing
                                      }
                                      provider.downloadInvoiceLoaderOn();
                                      List<Map<String, dynamic>> items = [];
                                      final totalCount = provider.depositQuantity + provider.facilityQuantity;
                                      final totalWaterPrice =  provider.waterPrice*(provider.facilityQuantity+provider.depositQuantity);
                                      items.add({
                                        'name': 'Water Price',
                                        'type': 'Sale',
                                        'quantity': totalCount,
                                        'rate': '6.5',
                                        'amount':totalWaterPrice.toString(),
                                      });
                                      final bottle = customerData.fiveGallonBottle;
                                      if (bottle.deposit != 0) {
                                        final depositAmount = bottle.deposit *(provider.fiveGallonBottlePrice);
                                        items.add({
                                          'name': 'Five Gallon Bottle',
                                          'type': 'Deposit',
                                          'quantity':customerData.fiveGallonBottle.deposit,
                                          'rate': (provider.fiveGallonBottlePrice+provider.waterPrice).toString(),
                                          'amount': depositAmount.toString(),
                                        });
                                      }

                                      if (bottle.facility != 0) {
                                        const facilityAmount = 0.0;
                                        items.add({
                                          'name': 'Five Gallon Bottle',
                                          'type': 'Facility',
                                          'quantity':customerData.fiveGallonBottle.facility,
                                          'rate': '0.0',
                                          'amount': facilityAmount.toString(),
                                        });
                                      }
                                      if(customerData.products.isNotEmpty){
                                        customerData.products.forEach((key, value) {
                                          final planType = (value.plans == 'Sale' || value.plans == 'Facility') ? value.plans ?? '' : 'Sale';
                                          final amount = value.plans == 'Facility'?'0.0':value.price * value.quantity;
                                          final rate =value.plans == 'Facility'?'0.0' : value.price?.toString() ;
                                          items.add({
                                            'name': value.productName,
                                            'type': planType,
                                            'quantity': value.quantity,
                                            'rate': rate,
                                            'amount': amount.toString(),
                                          });
                                        });
                                      }
                                      if(customerData.coupons.isNotEmpty){
                                        customerData.coupons.forEach((key, value) {
                                          items.add({
                                            'name': value.customerName,
                                            'type': 'Sale',
                                            'quantity':1,
                                            'rate': value.price?.toString() ?? '0.00',
                                            'amount': value.price.toString(),
                                          });
                                        });
                                      }
                                      double totalAmount = items.fold(0.0, (price, element) => (price + double.parse(element['amount'])));
                                      final pdfBytes = await InvoicePDFGenerator.generateInvoicePDF(
                                          customerName: customerData.customerName,
                                          address:
                                          '${customerData.region},Route ${customerData.route}, ${customerData.buildingName},${customerData.buildingNumber},',
                                          buildingName: ' ${customerData.buildingName}',
                                          buildingNumber: ' ${customerData.buildingNumber}',
                                          floorNumber: ' ${customerData.floor}',
                                          roomNumber: ' ${customerData.roomNumber}',
                                          phone: customerData.customerPhone,
                                          email: customerData.email,
                                          refNo:customerData.customerId.substring(customerData.customerId.length - 3),
                                          date: provider.outputDateFormat.format(customerData.createdAt!),
                                          serviceDay:customerData.serviceDay,
                                          salesExecutive:customerData.serviceDay ,
                                          paymentType:customerData.paymentType.join(','),
                                          items: items,
                                          totalAmount:totalAmount,
                                          route: customerData.route,billid:DateTime.now().millisecond.toString(),region: customerData.region, context: context
                                      );

                                      // await Printing.layoutPdf(onLayout: (_) => pdfBytes);

                                      var random = Random();
                                      int randomNumber = random.nextInt(99);
                                      await Printing.sharePdf(bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                                      decoration: BoxDecoration(
                                          border: Border.all(color: blue3F9D, width: 0.5),
                                          borderRadius: BorderRadius.circular(11)),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/pdf_Img.png",
                                            scale: 2.3,
                                          ),
                                          sizedBoxWT3,
                                          Text_Widget(
                                            text: "Share Invoice",
                                            fontSize: 13,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }
                            )
                          ],
                        ),
                        sizedBoxHT10,

                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 16),
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        sizedBoxHT3,
                        Row(
                          children: [
                            Text_Widget(
                              text: 'Order Summary ',
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,


                        Consumer<SalesExecutiveProvider>(
                          builder: (context, provider, child) {
                            final deposit = customerData.fiveGallonBottle!.deposit;
                            final facility = customerData.fiveGallonBottle!.facility;
                            final totalCount = deposit + facility;

                            if (totalCount == 0) return const SizedBox.shrink();

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Water ($totalCount Item)',
                                        fontSize: font14,
                                      ),
                                      Text_Widget(
                                        text:
                                        "${provider.waterPrice*(deposit+facility)} AED",
                                        fontSize: font14,
                                      ),
                                    ],
                                  ),
                                ),

                                if (deposit != 0)
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Five Gallon - Deposit (${deposit})',
                                        fontSize: font14,
                                      ),
                                      Text_Widget(
                                        text: '${(deposit * provider.fiveGallonBottlePrice).toStringAsFixed(2)} AED',
                                        fontSize: font14,
                                      ),
                                    ],
                                  ),

                                sizedBoxHT5,

                                if (facility != 0)
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Five Gallon - Facility (${facility})',
                                        fontSize: font14,
                                      ),
                                      Text_Widget(
                                        text: '0.0 AED',
                                        fontSize: font14,
                                      ),
                                    ],
                                  ),
                              ],
                            );
                          },
                        ),

                        sizedBoxHT5,
                        customerData.products.isNotEmpty? Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(26)),
                              child: Text_Widget(
                                text: 'Other Items',
                                fontSize: font10,
                                color: blue3F9D,
                              ),
                            ),
                          ],
                        ):const SizedBox.shrink(),
                        sizedBoxHT5,
                        ListView.builder(
                            shrinkWrap: true,
                            itemCount:customerData.products.length,
                            itemBuilder: (BuildContext context55,int index) {
                              var productsList = customerData.products.values.toList();
                              var item = productsList[index];
                              print("Products List: $productsList");
                              return Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: "${item.productName}-${item.plans}(${item.quantity})",
                                      fontSize: font14,
                                    ),

                                    Text_Widget(
                                      text: item.plans == 'Facility'
                                          ? '0.0 AED'
                                          : "${item.price*item.quantity} AED",
                                      fontSize: font14,
                                    ),
                                  ],
                                ),
                              );
                            }
                        ),
                        sizedBoxHT3,
                        ListView.builder(
                            shrinkWrap: true,
                            itemCount:customerData.coupons.length,
                            itemBuilder: (BuildContext context55,int index) {
                              var couponsList = customerData.coupons.values.toList();
                              var item = couponsList[index];
                              return Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: "${item.customerName}",
                                      fontSize: font14,
                                    ),
                                    Text_Widget(
                                      text: "${item.price} AED",
                                      fontSize: font14,
                                    ),
                                  ],
                                ),
                              );
                            }
                        ),
                        sizedBoxHT3,
                        const Divider(
                          color: grey9B9B,
                          thickness: 1,
                        ),
                        sizedBoxHT3,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Total',
                              fontSize: font14,
                              fontweight: wt600,
                            ),
                            Text_Widget(
                              text: "${customerData.totalAmount} AED",
                              fontSize: font14,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ):const SizedBox.shrink(),
              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }
}

