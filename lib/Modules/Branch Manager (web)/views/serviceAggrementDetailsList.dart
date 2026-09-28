import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Salesman/pdfGenerate/invoicePdfForSalesMan.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Salesman/widgets/InvoicePreviewScreen.dart';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
class ServiceAgreementForSalesManagerBM extends StatelessWidget {
  String userPhone;
  ServiceAgreementForSalesManagerBM({super.key,required this.userPhone,});


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 8),
      child: SingleChildScrollView(
        child: Column(children: [

          sizedBoxHT10,
          Consumer<MainProvider>(
              builder: (context57, provider, child) {
                return provider.filterserviceAgreementsBySalesManager.isNotEmpty?ListView.builder(
                    itemCount: provider.filterserviceAgreementsBySalesManager.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context58, index) {
                      var item=provider.filterserviceAgreementsBySalesManager[index];

                      int originalIndex = provider.serviceAgreementsBySalesManager.indexWhere(
                              (originalItem) => originalItem.billId == item.billId
                      );
                      return InkWell(
                        onTap: () {
                          if (originalIndex != -1) {
                            provider.toggleExtra(originalIndex);
                          }
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          margin: const EdgeInsets.only(bottom: 15),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(7),
                            boxShadow: [
                              BoxShadow(
                                color: grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              item.fiveGallonBottle.deposit!=0?  Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                  Text_Widget(
                                      text:"${item.fiveGallonBottle.deposit*item.fiveGallonBottle.depositPrice} AED",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                ],
                              ):const SizedBox.shrink(),
                              item.fiveGallonBottle.facility!=0?  Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text: "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                    Text_Widget(
                                        text:item.agreementType=="LOST"?item.fiveGallonBottle.depositPrice.toString():"0 AED",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                  ],
                                ),
                              ):const SizedBox.shrink(),
                              item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().isNotEmpty?
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: ListView.builder(
                                    itemCount:item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().length,
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemBuilder: (BuildContext context5,int index){
                                      var productItem=item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList()[index];
                                      return  Padding(
                                        padding: const EdgeInsets.symmetric(vertical:2),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                                text: '${productItem.price*productItem.quantity} AED',
                                                fontSize: font12h,
                                                fontweight: wt400,
                                                color: Colors.black
                                            ),
                                            Text_Widget(
                                                text: '${productItem.price*productItem.quantity} AED',
                                                fontSize: font12h,
                                                fontweight: wt400,
                                                color: Colors.black
                                            )
                                          ],
                                        ),
                                      );

                                    }),
                              ):const SizedBox.shrink(),
                              item.products.values.where((e)=>e.productCategory == "Accessories").toList().isNotEmpty?
                              ListView.builder(
                                  itemCount: item.products.values.where((e)=>e.productCategory == "Accessories").toList().length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context5,int index){
                                    var accessoriesItem= item.products.values.where((e)=>e.productCategory == "Accessories").toList()[index];
                                    return  Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                              text: '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black
                                          ),
                                          Text_Widget(
                                              text: '${accessoriesItem.plans=="Sale"?accessoriesItem.price*accessoriesItem.quantity:0} AED',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black
                                          )
                                        ],
                                      ),
                                    );

                                  }):const SizedBox.shrink(),
                              if (originalIndex != -1 &&
                                  provider.serviceAgreementsBySalesManager[originalIndex].isExpanded)
                                Column(
                                  children: [
                                    sizedBoxHT10,
                                    const Divider(
                                      color: Colors.grey,
                                      endIndent: 3,
                                      indent: 3,
                                      thickness: 0.5,
                                    ),
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: item.addedBy,
                                          fontSize: font12,
                                          color: Colors.black,
                                        ),
                                        Text("- "),
                                        Text_Widget(
                                          text: item.addedByName,
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    const Divider(
                                      color: Colors.grey,
                                      endIndent: 3,
                                      indent: 3,
                                      thickness: 0.5,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/user 2.png",
                                          scale: 3,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.customerName,
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.call_outlined,
                                          size: 18,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text:item.customerPhone,
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    if (item.customerCode.trim().isNotEmpty || item.customerId.trim().isNotEmpty) ...[
                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.badge_outlined,
                                            size: 18,
                                            color: Colors.black54,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: item.customerCode.trim().isNotEmpty
                                                ? item.customerCode
                                                : item.customerId,
                                            fontSize: font12,
                                            color: Colors.black,
                                            fontweight: wt400,
                                          )
                                        ],
                                      ),
                                    ],
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/corporate_fare.png",
                                          scale: 3,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "${item.buildingName} - ${item.buildingNumber}",
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/Frame 15893.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: item.route,
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/iconservice.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: item.floor,
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/bed.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: item.roomNumber.isNotEmpty?item.roomNumber:"",
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT16,
                                    Row(
                                      children: [
                                        sizedBoxHT16,
                                        Expanded(
                                          child: Consumer<ServiceAgreementProviderForSalesMan>(
                                              builder: (context54, serviceProvider, child) {
                                                return Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: InkWell(
                                                        onTap: serviceProvider.isGeneratePdf
                                                            ? null
                                                            : () async {
                                                          print("Agreement Type: ${item.agreementType}");
                                                          serviceProvider.isLoadingPdf(true);
                                                          await ServiceAgreementsPdfExportInDb.shareServiceAgreementPdfHome(
                                                            agreementType: item.agreementType.isNotEmpty ? item.agreementType[0] + item.agreementType.substring(1).toLowerCase() : "",
                                                            customerData: item,
                                                            serviceProvider: serviceProvider,
                                                            totalAmount: item.totalPrice,
                                                            userPhone: userPhone,
                                                            context: context,
                                                          );
                                                        },
                                                        child: Container(
                                                          height: height / 19,
                                                          alignment: Alignment.center,
                                                          decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius: BorderRadius.circular(10),
                                                            border: Border.all(color: Colors.black, width: 0.5),
                                                          ),
                                                          child: serviceProvider.isGeneratePdf
                                                              ? const SizedBox(
                                                            height: 18,
                                                            width: 18,
                                                            child: CircularProgressIndicator(color: blue2C3F),
                                                          )
                                                              : Row(
                                                            mainAxisAlignment: MainAxisAlignment.center,
                                                            children: [
                                                              Image.asset(
                                                                "assets/images/export.png",
                                                                scale: 3,
                                                              ),
                                                              const SizedBox(width: 7),
                                                              Text_Widget(
                                                                text: "Share Agreement",
                                                                fontSize: 13,
                                                                fontweight: wt500,
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    sizedBoxWT10,
                                                    // Expanded(
                                                    //   child: InkWell(
                                                    //     onTap: serviceProvider.isGeneratePdfView
                                                    //         ? null
                                                    //         : () async {
                                                    //       serviceProvider.isLoadingPdfVew(true);
                                                    //       final pdfBytes = await ServiceAgreementsPdfExportInDb.previewServiceAgreementPdfHome(
                                                    //         agreementType: item.agreementType.isNotEmpty ? item.agreementType[0] + item.agreementType.substring(1).toLowerCase() : "",
                                                    //         customerData: item,
                                                    //         serviceProvider: serviceProvider,
                                                    //         totalAmount: item.totalPrice,
                                                    //         userPhone: userPhone,
                                                    //         context: context,
                                                    //       );
                                                    //       Navigator.push(
                                                    //         context,
                                                    //         MaterialPageRoute(builder: (_) => InvoicePreviewScreen(pdfBytes: pdfBytes, fromWhere: 'Agreement')),
                                                    //       );
                                                    //       serviceProvider.isLoadingPdfVew(false);
                                                    //     },
                                                    //     child: Container(
                                                    //       height: height / 19,
                                                    //       alignment: Alignment.center,
                                                    //       decoration: BoxDecoration(
                                                    //         color: Colors.white,
                                                    //         borderRadius: BorderRadius.circular(10),
                                                    //         border: Border.all(color: Colors.black, width: 0.5),
                                                    //       ),
                                                    //       child: serviceProvider.isGeneratePdfView
                                                    //           ? const SizedBox(
                                                    //         height: 18,
                                                    //         width: 18,
                                                    //         child: CircularProgressIndicator(color: blue2C3F),
                                                    //       )
                                                    //           : Row(
                                                    //         mainAxisAlignment: MainAxisAlignment.center,
                                                    //         children: [
                                                    //           const Icon(Icons.remove_red_eye, color: blue3F9D),
                                                    //           const SizedBox(width: 7),
                                                    //           Text_Widget(
                                                    //             text: "View Agreement",
                                                    //             fontSize: 13,
                                                    //             fontweight: wt500,
                                                    //           )
                                                    //         ],
                                                    //       ),
                                                    //     ),
                                                    //   ),
                                                    // ),
                                                  ],
                                                );
                                              }
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              sizedBoxHT10,
                              // InkWell(
                              //   onTap: () {
                              //     value.toggle();
                              //   },
                              //   child: Container(
                              //       margin: EdgeInsets.only(top: 8),
                              //       padding: const EdgeInsets.all(4),
                              //       width: width / 1.2,
                              //       alignment: Alignment.center,
                              //       decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.circular(16),
                              //         color: whitebar,
                              //       ),
                              //       child: Text_Widget(
                              //         text: value.isExpanded
                              //             ? 'Show Less'
                              //             : 'Show More',
                              //         fontSize: font9,
                              //         color: Colors.black,
                              //         fontweight: wt500,
                              //       )),
                              // ),
                            ],
                          ),
                        ),
                      );
                    })
                    :Container(
                  height: height/2,
                  alignment: Alignment.center,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text_Widget(text: "No Agreements Found!", fontSize: 13,fontweight: FontWeight.w500,),
                      sizedBoxHT5,
                      // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                      sizedBoxHT15,
                    ],
                  ),
                );
              }),
        ]),
      ),
    );
  }
}
class ServiceAgreementForSalesManagerGM extends StatelessWidget {
  String userPhone;
  ServiceAgreementForSalesManagerGM({super.key, required this.userPhone});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 8),
      child: SingleChildScrollView(
        child: Column(children: [
          sizedBoxHT10,
          Consumer<MainProvider>(
            builder: (context57, provider, child) {
              return Column(
                children: [
                  provider.filterserviceAgreementsBySalesManager.isNotEmpty
                      ? ListView.builder(
                      itemCount: provider.filterserviceAgreementsBySalesManager.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context58, index) {
                        var item = provider.filterserviceAgreementsBySalesManager[index];

                        int originalIndex = provider.serviceAgreementsBySalesManager
                            .indexWhere((originalItem) => originalItem.billId == item.billId);
                        return InkWell(
                          onTap: () {
                            if (originalIndex != -1) {
                              provider.toggleExtra(originalIndex);
                            }
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            margin: const EdgeInsets.only(bottom: 15),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(7),
                              boxShadow: [
                                BoxShadow(
                                  color: grey.withOpacity(0.2),
                                  spreadRadius: 1,
                                  blurRadius: 2,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                item.fiveGallonBottle.deposit != 0
                                    ? Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text: "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                    Text_Widget(
                                        text:
                                        "${item.fiveGallonBottle.deposit * item.fiveGallonBottle.depositPrice} AED",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                  ],
                                )
                                    : const SizedBox.shrink(),
                                item.fiveGallonBottle.facility != 0
                                    ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                          text: "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                          fontSize: font12h,
                                          fontweight: wt400,
                                          color: Colors.black),
                                      Text_Widget(
                                          text: item.agreementType == "LOST"
                                              ? item.fiveGallonBottle.depositPrice.toString()
                                              : "0 AED",
                                          fontSize: font12h,
                                          fontweight: wt400,
                                          color: Colors.black),
                                    ],
                                  ),
                                )
                                    : const SizedBox.shrink(),
                                item.products.values
                                    .where((e) => e.productCategory == "Pet Bottles")
                                    .toList()
                                    .isNotEmpty
                                    ? Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: ListView.builder(
                                      itemCount: item.products.values
                                          .where((e) => e.productCategory == "Pet Bottles")
                                          .toList()
                                          .length,
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder: (BuildContext context5, int index) {
                                        var productItem = item.products.values
                                            .where((e) => e.productCategory == "Pet Bottles")
                                            .toList()[index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 2),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                  text: '${productItem.price * productItem.quantity} AED',
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black),
                                              Text_Widget(
                                                  text: '${productItem.price * productItem.quantity} AED',
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black)
                                            ],
                                          ),
                                        );
                                      }),
                                )
                                    : const SizedBox.shrink(),
                                item.products.values
                                    .where((e) => e.productCategory == "Accessories")
                                    .toList()
                                    .isNotEmpty
                                    ? ListView.builder(
                                    itemCount: item.products.values
                                        .where((e) => e.productCategory == "Accessories")
                                        .toList()
                                        .length,
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemBuilder: (BuildContext context5, int index) {
                                      var accessoriesItem = item.products.values
                                          .where((e) => e.productCategory == "Accessories")
                                          .toList()[index];
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                                text:
                                                '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',
                                                fontSize: font12h,
                                                fontweight: wt400,
                                                color: Colors.black),
                                            Text_Widget(
                                                text:
                                                '${accessoriesItem.plans == "Sale" ? accessoriesItem.price * accessoriesItem.quantity : 0} AED',
                                                fontSize: font12h,
                                                fontweight: wt400,
                                                color: Colors.black)
                                          ],
                                        ),
                                      );
                                    })
                                    : const SizedBox.shrink(),
                                if (originalIndex != -1 &&
                                    provider.serviceAgreementsBySalesManager[originalIndex].isExpanded)
                                  Column(
                                    children: [
                                      sizedBoxHT10,
                                      const Divider(
                                        color: Colors.grey,
                                        endIndent: 3,
                                        indent: 3,
                                        thickness: 0.5,
                                      ),
                                      Row(
                                        children: [
                                          Text_Widget(
                                            text: item.addedBy,
                                            fontSize: font12,
                                            color: Colors.black,
                                          ),
                                          Text("- "),
                                          Text_Widget(
                                            text: item.addedByName,
                                            fontSize: font12,
                                            color: Colors.black,
                                          )
                                        ],
                                      ),
                                      const Divider(
                                        color: Colors.grey,
                                        endIndent: 3,
                                        indent: 3,
                                        thickness: 0.5,
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/user 2.png",
                                            scale: 3,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: item.customerName,
                                            fontSize: font12,
                                            color: Colors.black,
                                          )
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.call_outlined,
                                            size: 18,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: item.customerPhone,
                                            fontSize: font12,
                                            color: Colors.black,
                                          )
                                        ],
                                      ),
                                      if (item.customerCode.trim().isNotEmpty || item.customerId.trim().isNotEmpty) ...[
                                        sizedBoxHT5,
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.badge_outlined,
                                              size: 18,
                                              color: Colors.black54,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: item.customerCode.trim().isNotEmpty
                                                  ? item.customerCode
                                                  : item.customerId,
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                      ],
                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/corporate_fare.png",
                                            scale: 3,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: "${item.buildingName} - ${item.buildingNumber}",
                                            fontSize: font12,
                                            color: Colors.black,
                                            fontweight: wt400,
                                          )
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                "assets/images/Frame 15893.png",
                                                scale: 4,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Text_Widget(
                                                text: item.route,
                                                fontSize: font12,
                                                color: Colors.black,
                                                fontweight: wt400,
                                              )
                                            ],
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Row(
                                            children: [
                                              Image.asset(
                                                "assets/images/iconservice.png",
                                                scale: 4,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Text_Widget(
                                                text: item.floor,
                                                fontSize: font12,
                                                color: Colors.black,
                                                fontweight: wt400,
                                              )
                                            ],
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Row(
                                            children: [
                                              Image.asset(
                                                "assets/images/bed.png",
                                                scale: 4,
                                              ),
                                              const SizedBox(
                                                width: 5,
                                              ),
                                              Text_Widget(
                                                text: item.roomNumber.isNotEmpty ? item.roomNumber : "",
                                                fontSize: font12,
                                                color: Colors.black,
                                                fontweight: wt400,
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT16,
                                      Row(
                                        children: [
                                          sizedBoxHT16,
                                          Expanded(
                                            child: Consumer<ServiceAgreementProviderForSalesMan>(
                                                builder: (context54, serviceProvider, child) {
                                                  return Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: InkWell(
                                                          onTap: serviceProvider.isGeneratePdf
                                                              ? null
                                                              : () async {
                                                            print("Agreement Type: ${item.agreementType}");
                                                            serviceProvider.isLoadingPdf(true);
                                                            await ServiceAgreementsPdfExportInDb
                                                                .shareServiceAgreementPdfHome(
                                                              agreementType: item.agreementType.isNotEmpty
                                                                  ? item.agreementType[0] +
                                                                  item.agreementType.substring(1).toLowerCase()
                                                                  : "",
                                                              customerData: item,
                                                              serviceProvider: serviceProvider,
                                                              totalAmount: item.totalPrice,
                                                              userPhone: userPhone,
                                                              context: context,
                                                            );
                                                          },
                                                          child: Container(
                                                            height: height / 19,
                                                            alignment: Alignment.center,
                                                            decoration: BoxDecoration(
                                                              color: Colors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              border: Border.all(color: Colors.black, width: 0.5),
                                                            ),
                                                            child: serviceProvider.isGeneratePdf
                                                                ? const SizedBox(
                                                              height: 18,
                                                              width: 18,
                                                              child: CircularProgressIndicator(color: blue2C3F),
                                                            )
                                                                : Row(
                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                              children: [
                                                                Image.asset(
                                                                  "assets/images/export.png",
                                                                  scale: 3,
                                                                ),
                                                                const SizedBox(width: 7),
                                                                Text_Widget(
                                                                  text: "Share Agreement",
                                                                  fontSize: 13,
                                                                  fontweight: wt500,
                                                                )
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                    ],
                                                  );
                                                }),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                sizedBoxHT10,
                              ],
                            ),
                          ),
                        );
                      })
                      : Container(
                    height: height / 2,
                    alignment: Alignment.center,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text_Widget(
                          text: "No Agreements Found!",
                          fontSize: 13,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT5,
                      ],
                    ),
                  ),
                  if (provider.hasMoreServiceAgreements &&
                      provider.filterserviceAgreementsBySalesManager.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: provider.isLoadingMoreServiceAgreements
                          ? const CircularProgressIndicator()
                          : InkWell(
                        onTap: () async {
                          final dateProvider = Provider.of<ServiceAgreementProviderForSalesMan>(
                            context,
                            listen: false,
                          );
                          DateTime selectedDate = dateProvider.serviceAgreementDate;
                          DateTime firstDate = DateTime(
                            selectedDate.year,
                            selectedDate.month,
                            selectedDate.day,
                          );
                          DateTime endDate = DateTime(
                            selectedDate.year,
                            selectedDate.month,
                            selectedDate.day,
                            23,
                            59,
                            59,
                            999,
                          );

                          await provider.fetchServiceAgreementsForGM(
                            provider.selectedSalesManagerCategory.toUpperCase(),
                            firstDate,
                            endDate,
                            isLoadMore: true,
                          );
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF4facfe),
                                Color(0xFF00f2fe),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blueAccent.withOpacity(0.4),
                                blurRadius: 18,
                                spreadRadius: 1,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Icon(
                                Icons.refresh_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                              SizedBox(width: 8),
                              Text(
                                "Load More…",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: .5,
                                ),
                              ),
                            ],
                          ),
                        ),

                      ),
                    ),
                ],
              );
            },
          ),
        ]),
      ),
    );
  }
}
class InvoicePreviewScreen extends StatelessWidget {
  String fromWhere;
  final Uint8List pdfBytes;
  InvoicePreviewScreen({super.key,
    required this.pdfBytes,
    required this.fromWhere,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Appbar_Widget(
        title: '$fromWhere Preview',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SfPdfViewer.memory(pdfBytes),
    );
  }
}

