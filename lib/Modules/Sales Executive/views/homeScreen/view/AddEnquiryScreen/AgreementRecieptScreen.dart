import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/navBar/bottomNavigation_Widget.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../../Constants/pdfGenerate.dart';
import '../../../../../Salesman/views/navBarScreen/navBarScreen.dart';
import '../../../../controller/serviceAgreementControllerForSE.dart';
import '../../../../models/customerDetailsModel.dart';

class AgreementReceiptScreenSE extends StatelessWidget {
  String userId,userName,userPhone,region,regionId,route,loginUserType;
  final CustomerDetailsModel customerData;
  final List<Map<String, dynamic>> items;
  final double totalAmount;
   AgreementReceiptScreenSE({super.key,required this.customerData,required this.items,required this.totalAmount,required this.userId,required this.userName,
     required this.userPhone,required this.region,required this.regionId,required this.route,required this.loginUserType,});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Invoice",
          backgroundColor: whiteFFFF,
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            if(loginUserType=="SALES_EXECUTIVE"){
              pushAndRemoveUntil(BottomNavigation(userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId,), context);
            }else{
              pushAndRemoveUntil(NavBarScreenForSaleMan(userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId, route: route,), context);
            }
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  height: 50,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                          image: AssetImage("assets/tickgif.gif"))),
                ),
                sizedBoxHT10,
                Text_Widget(
                  text: "Successfully Delivered",
                  fontSize: 13,
                  fontweight: wt500,
                ),
                sizedBoxHT10,
                Text_Widget(
                  text: "Please Confirm Payment Received",
                  fontSize: 11,
                  fontweight: wt400,
                  color: grey5454,
                ),
                sizedBoxHT10,
                provider.selectedIndex == 1
                    ? InvoiceContainer(customerData: customerData, items: items, totalAmount: totalAmount,)
                    :  AgreementBackContainer(),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconButton(
                        index: 1,
                        onTap: () {
                          provider.updateIndex(1);
                        },
                        icon: Icons.keyboard_arrow_left,
                      ),
                      sizedBoxWT15,
                      CustomIconButton(
                        index: 0,
                        onTap: () {
                          provider.updateIndex(0);
                        },
                        icon: Icons.keyboard_arrow_right,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Row(
            children: [
              Expanded(
                child: Consumer<SalesExecutiveProvider>(
                  builder: (context12,provider,child) {
                    return provider.isDownloading?Container(
                      height: 30,
                     alignment: Alignment.center,
                      child: const Padding(
                        padding: EdgeInsets.only(right: 15),
                        child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(color: blue0DED,)),
                      ),
                    ): SecondaryButton_Widget(
                      text: "Share Invoice",
                      onPressed: () async {
                        print("sharebutton pressed");
                        provider.downloadLoaderOn();
                        if(provider.isDownloading){
                          List<Map<String, dynamic>> items = [];

                          final bottle = customerData.fiveGallonBottle;
                          if (bottle.deposit != 0) {
                            final depositAmount = bottle.deposit *provider.fiveGallonBottlePrice;
                            items.add({
                              'name': 'Five Gallon Bottle',
                              'type': 'Deposit',
                              'quantity':customerData.fiveGallonBottle.deposit,
                              'rate': provider.fiveGallonBottlePrice.toString(),
                              'amount': depositAmount.toString(),
                            });
                          }

                          if (bottle.facility != 0) {
                            final facilityAmount = bottle.facility *provider.waterPrice;
                            items.add({
                              'name': 'Five Gallon Bottle',
                              'type': 'Facility',
                              'quantity':customerData.fiveGallonBottle.facility,
                              'rate': provider.waterPrice.toString(),
                              'amount': facilityAmount.toString(),
                            });
                          }
                            if(customerData.products.isNotEmpty){
                            customerData.products.forEach((key, value) {
                              final planType = (value.plans == 'Sale' || value.plans == 'Facility') ? value.plans ?? '' : 'Sale';
                              final amount = value.price* value.quantity;
                              items.add({
                                'name': value.productName,
                                'type': planType,
                                'quantity': value.quantity,
                                'rate': value.price?.toString() ?? '0.00',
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

                          final pdfBytes = await AgreementPDFGenerator.generateAgreementPDF(
                            customerName: customerData.customerName,
                            address: '${customerData.region},Route ${customerData.route}, ${customerData.buildingName}',
                            phone: customerData.customerPhone,
                            email: customerData.email,
                            refNo:customerData.customerId.substring(customerData.customerId.length - 3),
                            date: provider.outputDateFormat.format(customerData.createdAt!),
                            serviceDay:customerData.serviceDay,
                            salesExecutive:customerData.serviceDay ,
                            paymentType:customerData.paymentType.join(','),
                            items: items,
                            totalAmount:totalAmount,
                          );
                          // await Printing.layoutPdf(onLayout: (_) => pdfBytes);
                          var random = Random();
                          int randomNumber = random.nextInt(99);
                          await Printing.sharePdf(bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
                          provider.downloadLoaderOff();
                        }

                      },
                    );
                  }
                ),
              ),
              sizedBoxWT10,
              Expanded(
                child: PrimaryButton_Widget(
                  text: "Submit",
                  onPressed: () {
                    if(loginUserType=="SALES_EXECUTIVE"){
                      pushAndRemoveUntil(BottomNavigation(userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId,), context);
                    }else{
                      pushAndRemoveUntil(NavBarScreenForSaleMan(userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId, route: route,), context);

                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class InvoiceContainer extends StatelessWidget {
  final CustomerDetailsModel customerData;
  final List<Map<String, dynamic>> items;
  final double totalAmount;
  const InvoiceContainer({super.key,required this.customerData,required this.items,required this.totalAmount});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1 / 1.5,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        decoration: const BoxDecoration(
          color: Colors.white, // Background color of the container
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000), // Matches #0000001A
              offset: Offset(0, 0), // No horizontal or vertical offset
              blurRadius: 6, // Creates a 6px blur
              spreadRadius: 0, // No spread
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Invoice",
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.black,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    sizedBoxHT3,
                    Text(
                      "TRN: ${customerData.customerId.substring(customerData.customerId.length - 3)}",
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    // Text(
                    //   "Ref.No.${customerData.customerId.substring(customerData.customerId.length - 3)}",
                    //   style: GoogleFonts.inter(
                    //     fontSize: 11,
                    //     color: Colors.black,
                    //     fontWeight: FontWeight.w500,
                    //   ),
                    // ),
                    // Text(
                    //   "New Agreement",
                    //   style: GoogleFonts.inter(
                    //     fontSize: 8,
                    //     color: Colors.black,
                    //     fontWeight: FontWeight.w400,
                    //   ),
                    // ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Image.asset(
                      "assets/images/Logo.png",
                      scale: 4,
                    ),
                    const SizedBox(
                      height: 2,
                    ),
                    Text(
                      "Riviere-Mineral-Water",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "Desalination & Filling Factory ",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "Toll Free 800 50005",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      "E-mail: info@rivierewater.com",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    )
                  ],
                ),
              ],
            ),
            sizedBoxHT10,
            Divider(
              color: grey9B9B.withOpacity(0.5),
            ),
            // sizedBoxHT10,
            // Row(
            //   children: [
            //     Expanded(
            //       child: Consumer<SalesExecutiveProvider>(
            //           builder: (context12,provider,child) {
            //           return RichText(
            //             text: TextSpan(
            //               style: GoogleFonts.inter(
            //                 fontSize: 7,
            //                 color: Colors.black,
            //                 fontWeight: FontWeight.w400,
            //               ),
            //               children: [
            //                 const TextSpan(
            //                   text: "This agreed between both parties mentioned here under on the ",
            //                 ),
            //                 TextSpan(
            //                   text: "Date of ${provider.outputDateFormat.format(customerData.createdAt!)}",
            //                   style: GoogleFonts.inter(
            //                     fontWeight: FontWeight.bold,
            //                     color: Colors.black,
            //                     fontSize: 8,
            //                   ),
            //                 ),
            //                 const TextSpan(
            //                   text:
            //                       " Riviere Mineral Water desalination & filling factory shall be called first party and",
            //                 ),
            //               ],
            //             ),
            //             softWrap: true,
            //             overflow: TextOverflow.visible,
            //           );
            //         }
            //       ),
            //     ),
            //   ],
            // ),
            sizedBoxHT5,
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context34,salesExPro,child) {
                        return Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              customerData.customerName,
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                color: Colors.black,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              "${customerData.region},${customerData.route},${customerData.buildingName},${customerData.buildingNumber},",
                              style: GoogleFonts.inter(
                                fontSize: 8,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                            ),
                            Text(
                              customerData.customerPhone,
                              style: GoogleFonts.inter(
                                fontSize: 8,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              customerData.email,
                              style: GoogleFonts.inter(
                                fontSize: 8,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            sizedBoxHT5,
                            Text(
                              'Invoice No          : ${customerData.customerId.substring(customerData.customerId.length - 3)}',
                              style: const TextStyle(fontWeight: FontWeight.w600,fontSize: 10),
                            ),
                            Consumer<SalesExecutiveProvider>(
                                builder: (context34,salesExPro,child) {
                                  return Text(
                                    'Payment Mode  : ${salesExPro.salesPaymentType.join(", ")}',
                                    style: const TextStyle(fontWeight: FontWeight.w600,fontSize: 10),
                                  );
                                }
                            ),
                            Text(
                              'Date & Time       : ${outputDateTimeInvoiceFormat.format(DateTime.now())}',
                              style: const TextStyle(fontWeight: FontWeight.w600,fontSize: 10),
                            ),
                          ],
                        );
                      }
                  ),
                ),
              ],
            ),

            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.all(1),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  border:Border.all(color: grey.shade300)
              ),
              child: Consumer<SalesExecutiveProvider>(
                  builder: (context34,salesmanPro,child) {

                    return Column(
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child:Consumer<SalesExecutiveProvider>(
                              builder: (context, salesManPro, child) {
                                return DataTable(
                                  columnSpacing: 20,
                                  horizontalMargin: 3,
                                  dataRowMinHeight: 7,
                                  dataRowMaxHeight: 18,
                                  headingRowColor: MaterialStateColor.resolveWith(
                                        (states) => whiteFFFF,
                                  ),
                                  dividerThickness: 1.01,
                                  showBottomBorder: true,
                                  headingRowHeight: 20,
                                  columns: <DataColumn>[
                                    DataColumn(
                                      label: Text(
                                        "ITEM",
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    DataColumn(
                                      label: Text(
                                        "SALE TYPE",
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    DataColumn(
                                      label: Text(
                                        "PRICE",
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    DataColumn(
                                      label: Text(
                                        "QTY",
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        maxLines: 1,
                                      ),
                                    ),
                                    DataColumn(
                                      label: Text(
                                        "TOTAL",
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                  rows: items.map((item) => DataRow(
                                    cells: [
                                      DataCell(
                                        Text(
                                          item['name'],
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7.45,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataCell(
                                        Text(
                                          item['type'],
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataCell(
                                        Text(
                                          '${item['rate']} AED',
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataCell(
                                        Text(
                                          '${item['quantity']}',
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                      DataCell(
                                        Text(
                                          '${item['amount']} AED',
                                          textAlign: TextAlign.center,
                                          style: GoogleFonts.inter(
                                            fontSize: 7,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w800,
                                          ),
                                          maxLines: 1,
                                        ),
                                      ),
                                    ],
                                  )).toList(),
                                );
                              }
                          ),
                        ),
                        sizedBoxHT10,
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "Total Amount",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text: ":     ",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "AED ${totalAmount.toStringAsFixed(2)}",
                                      style: GoogleFonts.inter(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        sizedBoxHT5,
                      ],
                    );
                  }
              ),
            ),


            Spacer(),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                  color: Colors.white, // Background color of the container
                  border: Border.all(color: grey9B9B.withOpacity(0.3))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "PAYMENT DETAILS\nPayment Mode : ${customerData.paymentType.join(',')}",
                    style: GoogleFonts.inter(
                      fontSize: 7,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            sizedBoxHT15,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Sales Executive Name   : ${customerData.addedByName}",
                      // "\nArea Salesman Mob No : 055 8745216  ",
                  style: GoogleFonts.inter(
                    fontSize: 6.69,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Service Day : ${customerData.serviceDay} ",
                      style: GoogleFonts.inter(
                        fontSize: 6,
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      "Thank You!",
                      style: GoogleFonts.inter(
                        fontSize: 8,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AgreementBackContainer extends StatelessWidget {
  const AgreementBackContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1 / 1.41,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage('assets/invoice_backside.png'),
              fit: BoxFit.cover),
          color: Colors.white, // Background color of the container
          boxShadow: [
            BoxShadow(
              color: Color(0x1A000000), // Matches #0000001A
              offset: Offset(0, 0), // No horizontal or vertical offset
              blurRadius: 6, // Creates a 6px blur
              spreadRadius: 0, // No spread
            ),
          ],
        ),
      ),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  final double? size;
  final int index;
  final IconData icon;
  final VoidCallback onTap;
  const CustomIconButton(
      {super.key,
      this.size,
      required this.icon,
      required this.onTap,
      required this.index});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ServiceAgreementProviderForSE>(context);
    final selectedIndex = provider.selectedIndex;
    final isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size ?? 50,
        width: size ?? 50,
        decoration: BoxDecoration(
          border: Border.all(
              color: !isSelected
                  ? grey
                  : const Color.fromARGB(122, 158, 158, 158)),
          borderRadius: BorderRadius.circular(100),
          color: !isSelected ? whiteFFFF : whiteF4F4,
          boxShadow: [
            !isSelected
                ? const BoxShadow(
                    color: Colors.grey,
                    offset: Offset(0, 0),
                    blurRadius: 4,
                    spreadRadius: 0,
                  )
                : const BoxShadow(
                    color: whiteF4F4,
                    offset: Offset(0, 0),
                    blurRadius: 4,
                    spreadRadius: 0,
                  ),
          ],
        ),
        child: Icon(
          icon,
          color: !isSelected ? black0000 : const Color.fromARGB(104, 0, 0, 0),
        ),
      ),
    );
  }
}

