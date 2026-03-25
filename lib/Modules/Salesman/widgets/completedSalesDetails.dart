import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Constants/my_functions.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart'
    show SalesDetailsScreen;
import '../../SalesManager/modalClass/coupenModel.dart';
import '../controllers/salesManProvider.dart';
import '../controllers/serviceAgreementController.dart';
import '../models/salesDetailsModel.dart';
import '../models/serviceAgreement_model.dart';
import '../pdfGenerate/invoicePdfForSalesMan.dart';
import 'InvoicePreviewScreen.dart';

class CompletedSalesDetailsScreen extends StatefulWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final CustomerDetailsModel customerData;
  List<SummaryDetailsModel> summaryData;
  String from;
  String fromWhere;
  String viewFrom;
  CompletedSalesDetailsScreen(
      {super.key,
      required this.customerData,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.summaryData,
      required this.from,
      required this.fromWhere,
      required this.viewFrom});

  @override
  State<CompletedSalesDetailsScreen> createState() =>
      _CompletedSalesDetailsScreenState();
}

class _CompletedSalesDetailsScreenState
    extends State<CompletedSalesDetailsScreen> {

  final ValueNotifier<CustomerDetailsModel?> customerNotifier =
      ValueNotifier(null);
  void showCustomLoader(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (_) => WillPopScope(
        onWillPop: () async => false,
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(blue3F9D),
                ),
                SizedBox(height: 15),
                Text(
                  'Please wait...',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void hideCustomLoader(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  // Helper method to get credit customer status from bill data
  String getCreditCustomerStatus(SalesManProvider salesmanPro, String billId) {
    // Only return bill data after it's loaded (don't use customer data while loading)
    if (!salesmanPro.isBillDataLoadingFor(billId)) {
      String? billStatus = salesmanPro.getBillCreditCustomerStatus(billId);
      return billStatus ?? "PENDING";
    }
    // Return PENDING while loading (don't use customer data)
    return "PENDING";
  }

  @override
  void initState() {
    super.initState();
    // Fetch bill details when screen loads for all summary items
    if (widget.summaryData.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        SalesManProvider salesmanPro =
            Provider.of<SalesManProvider>(context, listen: false);
        // Fetch bill details for each unique billId in summaryData
        Set<String> uniqueBillIds =
            widget.summaryData.map((summary) => summary.billId).toSet();
        for (String billId in uniqueBillIds) {
          await salesmanPro.fetchBillDetails(billId);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    print(widget.from+' '+widget.fromWhere+' FRKMFRKFRF ');
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutivePro =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    bool shouldHideFab = widget.customerData.customerStatus == "CANCEL" ||
        widget.fromWhere == "PENDING_TASK" ||
        widget.from == "Sales Manager" ||
        widget.from == "Branch Manager";
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sale Completed',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Column(
              children: [
                SalesDetailsContainer_Widget(
                  customerData: widget.customerData,
                  addedByPhone: widget.addedByPhone,
                  addedById: widget.addedById,
                  addedByName: widget.addedByName,
                  viewFrom: widget.viewFrom,
                ),
                sizedBoxHT10,
                // Consumer<SalesManProvider>(
                //   builder: (context32,salesmanPro,child) {
                //     return Column(
                //       children: [
                //         summaryData.agreementType.isNotEmpty?
                //         Container(
                //           margin: const EdgeInsets.only(top: 15),
                //           padding: const EdgeInsets.symmetric(
                //               horizontal: 11, vertical: 18),
                //           decoration: BoxDecoration(
                //               color: whiteFFFF,
                //               borderRadius: BorderRadius.circular(24)),
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Text_Widget(
                //                 text: summaryData.agreementType.isNotEmpty?"${summaryData.agreementType[0] + summaryData.agreementType.substring(1).toLowerCase()} Agreement":"",
                //                 // text: "New Agreement",
                //                 fontSize: 15,
                //                 color: blue3F9D,
                //                 fontweight: wt500,
                //               ),
                //               sizedBoxHT10,
                //               Consumer2<SalesManProvider,ServiceAgreementProviderForSalesMan>(
                //                   builder: (context23,salesManPro,serviceProvider,child) {
                //                     return InkWell(
                //                       onTap: salesManPro.isLoadingAgreement?null:() async {
                //                         salesManPro.agreementLoader(true);
                //                         await ServiceAgreementsPdfExportInDb.shareServiceAgreementForCompletedSale(
                //                           agreementType:summaryData.agreementType.isNotEmpty? summaryData.agreementType[0] + summaryData.agreementType.substring(1).toLowerCase():"",
                //                           customerData: ServiceAgreementModelForSalesman.fromCustomerModel(customerData),
                //                           serviceProvider: serviceProvider,
                //                           totalAmount: summaryData.agreementPrice,
                //                           userPhone: addedByPhone,
                //                             context: context, summaryData: summaryData
                //                         );
                //                       },
                //                       child: Container(
                //                         height: height / 19,
                //                         width: width,
                //                         alignment: Alignment.center,
                //                         decoration: BoxDecoration(
                //                           color: Colors.white,
                //                           borderRadius: BorderRadius.circular(10),
                //                           border: Border.all(
                //                               color: Colors.black, width: 0.5),
                //                         ),
                //                         child:salesManPro.isLoadingAgreement?const SizedBox(
                //                             height: 18,
                //                             width: 18,
                //                             child: CircularProgressIndicator(color: blue2C3F,)):
                //                         Row(
                //                           mainAxisAlignment: MainAxisAlignment.center,
                //                           children: [
                //                             Image.asset(
                //                               "assets/images/export.png",
                //                               scale: 3,
                //                             ),
                //                             const SizedBox(
                //                               width: 7,
                //                             ),
                //                             Text_Widget(
                //                               text: "Share Agreement",
                //                               fontSize: 13,
                //                               fontweight: wt500,
                //                             )
                //                           ],
                //                         ),
                //                       ),
                //                     );
                //                   }
                //               )
                //             ],
                //           ),
                //         ):const SizedBox.shrink(),
                //         Container(
                //           margin: const EdgeInsets.only(top: 15),
                //           padding: const EdgeInsets.symmetric(
                //               horizontal: 11, vertical: 18),
                //           decoration: BoxDecoration(
                //               color: whiteFFFF,
                //               borderRadius: BorderRadius.circular(24)),
                //           child: Column(
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Text_Widget(
                //                 text: "Invoice",
                //                 fontSize: 15,
                //                 color: blue3F9D,
                //                 fontweight: wt500,
                //               ),
                //               sizedBoxHT10,
                //               Consumer2<SalesManProvider,ServiceAgreementProviderForSalesMan>(
                //                   builder: (context23,salesManPro,serviceProvider,child) {
                //                     return
                //                       InkWell(
                //                       onTap: salesManPro.isLoadingInvoice?null:() async {
                //                         salesManPro.invoiceLoader(true);
                //                         await ServiceAgreementsPdfExportInDb.downloadInvoiceForCompleteSale(
                //                           agreementType: summaryData.agreementType.isNotEmpty?summaryData.agreementType[0] + summaryData.agreementType.substring(1).toLowerCase():'',
                //                           customerData:customerData,
                //                           totalAmount: summaryData.grandTotal,
                //                           context: context,
                //                           billId: summaryData.billId,
                //                           summaryData: summaryData,
                //                         );
                //                       },
                //                       child: Container(
                //                         height: height / 19,
                //                         width: width,
                //                         alignment: Alignment.center,
                //                         decoration: BoxDecoration(
                //                           color: Colors.white,
                //                           borderRadius: BorderRadius.circular(10),
                //                           border: Border.all(
                //                               color: Colors.black, width: 0.5),
                //                         ),
                //                         child:salesManPro.isLoadingInvoice? const SizedBox(
                //                             height: 18,
                //                             width: 18,
                //                             child: CircularProgressIndicator(color: blue2C3F,)):
                //                         Row(
                //                           mainAxisAlignment: MainAxisAlignment.center,
                //                           children: [
                //                             Image.asset(
                //                               "assets/images/export.png",
                //                               scale: 3,
                //                             ),
                //                             const SizedBox(
                //                               width: 7,
                //                             ),
                //                             Text_Widget(
                //                               text: "Share Invoice",
                //                               fontSize: 13,
                //                               fontweight: wt500,
                //                             )
                //                           ],
                //                         ),
                //                       ),
                //                     );
                //                   }
                //               )
                //             ],
                //           ),
                //         ),
                //       ],
                //     );
                //   }
                // ),
                // sizedBoxHT10,
                // Container(
                //   margin: const EdgeInsets.only(top: 16),
                //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                //   decoration: BoxDecoration(
                //     color: whiteFFFF,
                //     borderRadius: BorderRadius.circular(24),
                //   ),
                //   child: Column(
                //     children: [
                //       sizedBoxHT3,
                //       Row(
                //         children: [
                //           Text_Widget(
                //             text: 'Order Summary ',
                //             fontSize: font14,
                //             fontweight: wt500,
                //           ),
                //         ],
                //       ),
                //       sizedBoxHT5,
                //       (summaryData.agreementType!="LOST"&&summaryData.agreementType!="CANCEL")? Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //         children: [
                //           Text_Widget(
                //             text: 'Water (${summaryData.dsrBottles})',
                //             fontSize: font14,
                //           ),
                //           Text_Widget(
                //             text:"${summaryData.customerPrice*summaryData.dsrBottles} AED",
                //             fontSize: font14,
                //           ),
                //         ],
                //       ):const SizedBox.shrink(),
                //       summaryData.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().isNotEmpty?
                //       Padding(
                //         padding: const EdgeInsets.only(top: 5),
                //         child: Row(
                //           children: [
                //             Container(
                //               padding: const EdgeInsets.symmetric(horizontal: 4),
                //               decoration: BoxDecoration(
                //                   color: blueF3FF,
                //                   borderRadius: BorderRadius.circular(26)),
                //               child: Text_Widget(
                //                 text: 'Other Items',
                //                 fontSize: font10,
                //                 color: blue3F9D,
                //               ),
                //             ),
                //           ],
                //         ),
                //       ):const SizedBox.shrink(),
                //       summaryData.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().isNotEmpty?
                //       Padding(
                //         padding: const EdgeInsets.only(top: 8),
                //         child: ListView.builder(
                //             itemCount:summaryData.products.values.where((e)=>e.productCategory == "Pet Bottles").length,
                //             physics: const NeverScrollableScrollPhysics(),
                //             shrinkWrap: true,
                //             itemBuilder: (BuildContext context5,int index){
                //               var item=summaryData.products.values.where((e)=>e.productCategory == "Pet Bottles").toSet().toList()[index];
                //               return  Row(
                //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //                 children: [
                //                   Text_Widget(
                //                     text: '${item.productName}(${item.quantity})',
                //                     fontSize: font13,
                //                   ),
                //                   Text_Widget(
                //                     text: '${item.price*item.quantity} AED',
                //                     fontSize: font13,
                //                   )
                //                 ],
                //               );
                //
                //             }),
                //       ):const SizedBox.shrink(),
                //       summaryData.agreementType.isNotEmpty?
                //       Padding(
                //         padding: const EdgeInsets.only(top: 8),
                //         child: Row(
                //           children: [
                //             Container(
                //               padding: const EdgeInsets.symmetric(horizontal: 4),
                //               decoration: BoxDecoration(
                //                   color: blueF3FF,
                //                   borderRadius: BorderRadius.circular(26)),
                //               child: Text_Widget(
                //                 text: '${capitalizeFirstLetter(summaryData.agreementType)} Agreement',
                //                 fontSize: font10,
                //                 color: blue3F9D,
                //               ),
                //             ),
                //           ],
                //         ),
                //       ):const SizedBox.shrink(),
                //       summaryData.fiveGallonBottle.deposit!=0?Padding(
                //         padding: const EdgeInsets.only(top: 5),
                //         child: Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             Text_Widget(
                //               text: 'Five Gallon - Deposit (${summaryData.fiveGallonBottle.deposit})',
                //               fontSize: font13,
                //             ),
                //             Text_Widget(
                //               text: '${summaryData.fiveGallonBottle.deposit*summaryData.fiveGallonBottle.depositPrice} AED',
                //               fontSize: font13,
                //             )
                //           ],
                //         ),
                //       ):const SizedBox.shrink(),
                //       summaryData.fiveGallonBottle.facility!=0?Padding(
                //         padding: const EdgeInsets.only(top: 5),
                //         child: Row(
                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //           children: [
                //             Text_Widget(
                //               text: 'Five Gallon - Facility (${summaryData.fiveGallonBottle.facility})',
                //               fontSize: font13,
                //             ),
                //             Text_Widget(
                //               // text: '0 AED',
                //               text:summaryData.agreementType=="LOST"?summaryData.fiveGallonBottle.depositPrice.toString():"0 AED",
                //               fontSize: font13,
                //             )
                //           ],
                //         ),
                //       ):const SizedBox.shrink(),
                //       summaryData.products.values.where((e)=>e.productCategory == "Accessories").toList().isNotEmpty?
                //       ListView.builder(
                //           itemCount:summaryData.products.values.where((e)=>e.productCategory == "Accessories").length,
                //           physics: const NeverScrollableScrollPhysics(),
                //           shrinkWrap: true,
                //           itemBuilder: (BuildContext context5,int index){
                //             var item=summaryData.products.values.where((e)=>e.productCategory == "Accessories").toSet().toList()[index];
                //             return  Padding(
                //               padding: const EdgeInsets.only(top: 5),
                //               child: Row(
                //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //                 children: [
                //                   Text_Widget(
                //                     text: '${item.productName}(${item.quantity})',
                //                     fontSize: font13,
                //                   ),
                //                   Text_Widget(
                //                     text: '${item.price*item.quantity} AED',
                //                     fontSize: font13,
                //                   )
                //                 ],
                //               ),
                //             );
                //
                //           }):const SizedBox.shrink(),
                //       const Divider(
                //         color: grey9B9B,
                //         thickness: 1,
                //       ),
                //       sizedBoxHT3,
                //       Row(
                //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //         children: [
                //           Text_Widget(
                //             text: 'Total ',
                //             fontSize: font14,
                //             fontweight: wt600,
                //           ),
                //           Text_Widget(
                //             text: '${summaryData.grandTotal} AED',
                //             fontSize: font14,
                //             fontweight: wt600,
                //           ),
                //         ],
                //       ),
                //     ],
                //   ),
                // ),

                Consumer<SalesManProvider>(
                    builder: (context32, salesmanPro, child) {
                  return ListView.builder(
                    itemCount: widget.summaryData.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context55, index) {
                      SummaryDetailsModel summary = widget.summaryData[index];

                      return Column(
                        children: [
                          // Agreement Section
                          summary.agreementType.isNotEmpty
                              ? Container(
                                  margin: const EdgeInsets.only(top: 15),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 11, vertical: 18),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(24)),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: summary.agreementType.isNotEmpty
                                            ? "${summary.agreementType[0] + summary.agreementType.substring(1).toLowerCase()} Agreement"
                                            : "",
                                        fontSize: 15,
                                        color: blue3F9D,
                                        fontweight: wt500,
                                      ),
                                      sizedBoxHT10,
                                      Consumer2<SalesManProvider,
                                              ServiceAgreementProviderForSalesMan>(
                                          builder: (context23, salesManPro,
                                              serviceProvider, child) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            InkWell(
                                              onTap: (salesManPro
                                                              .agreementLoadingStates[
                                                          index] ??
                                                      false)
                                                  ? null
                                                  : () async {
                                                      salesManPro
                                                          .agreementLoaderAt(
                                                              index, true);
                                                      // Fetch full products list from agreement (includes hidden billing items like Coupon cooler)
                                                      final agreementProds = await salesManPro.fetchAgreementProducts(summary.agreementId);
                                                      if (agreementProds.isNotEmpty) {
                                                        agreementProds.forEach((pKey, pValue) {
                                                          summary.products[pKey] = ProductsModel.fromMap(pValue as Map<String, dynamic>);
                                                        });
                                                      }
                                                      await ServiceAgreementsPdfExportInDb
                                                          .shareServiceAgreementForCompletedSale(
                                                        agreementType: summary
                                                                .agreementType
                                                                .isNotEmpty
                                                            ? summary.agreementType[
                                                                    0] +
                                                                summary
                                                                    .agreementType
                                                                    .substring(
                                                                        1)
                                                                    .toLowerCase()
                                                            : "",
                                                        customerData: ServiceAgreementModelForSalesman
                                                            .fromCustomerModel(
                                                                widget
                                                                    .customerData,
                                                                summary
                                                                    .agreementType,
                                                                summary
                                                                    .agreementId),
                                                        serviceProvider:
                                                            serviceProvider,
                                                        totalAmount: summary
                                                            .agreementPrice,
                                                        userPhone:
                                                            widget.addedByPhone,
                                                        context: context,
                                                        summaryData: summary,
                                                        agreementId:
                                                            summary.agreementId,
                                                      );
                                                      salesManPro
                                                          .agreementLoaderAt(
                                                              index, false);
                                                    },
                                              child: Container(
                                                height: height / 19,
                                                width: width / 2.5,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: (salesManPro
                                                                .agreementLoadingStates[
                                                            index] ??
                                                        false)
                                                    ? const SizedBox(
                                                        height: 18,
                                                        width: 18,
                                                        child:
                                                            CircularProgressIndicator(
                                                                color:
                                                                    blue2C3F))
                                                    : Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .start,
                                                        children: [
                                                          Image.asset(
                                                            "assets/images/export.png",
                                                            scale: 3,
                                                          ),
                                                          const SizedBox(
                                                              width: 7),
                                                          Expanded(
                                                            child: Text_Widget(
                                                              text:
                                                                  "Share Agreement",
                                                              fontSize: 13,
                                                              fontweight: wt500,
                                                              textOverflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                              ),
                                            ),
                                            InkWell(
                                              onTap: (salesManPro
                                                              .view_AgreementLoadingStates[
                                                          index] ??
                                                      false)
                                                  ? null
                                                  : () async {
                                                      salesManPro
                                                          .viewAgreementLoaderAt(
                                                              index, true);
                                                      // Fetch full products list from agreement (includes hidden billing items like Coupon cooler)
                                                      final agreementProdsView = await salesManPro.fetchAgreementProducts(summary.agreementId);
                                                      if (agreementProdsView.isNotEmpty) {
                                                        agreementProdsView.forEach((pKey, pValue) {
                                                          summary.products[pKey] = ProductsModel.fromMap(pValue as Map<String, dynamic>);
                                                        });
                                                      }
                                                      final pdfBytes =
                                                          await ServiceAgreementsPdfExportInDb
                                                              .previewServiceAgreementForCompletedSale(
                                                        agreementType: summary
                                                                .agreementType
                                                                .isNotEmpty
                                                            ? summary.agreementType[
                                                                    0] +
                                                                summary
                                                                    .agreementType
                                                                    .substring(
                                                                        1)
                                                                    .toLowerCase()
                                                            : "",
                                                        customerData: ServiceAgreementModelForSalesman
                                                            .fromCustomerModel(
                                                                widget
                                                                    .customerData,
                                                                summary
                                                                    .agreementType,
                                                                summary
                                                                    .agreementId),
                                                        serviceProvider:
                                                            serviceProvider,
                                                        totalAmount: summary
                                                            .agreementPrice,
                                                        userPhone:
                                                            widget.addedByPhone,
                                                        context: context,
                                                        summaryData: summary,
                                                        agreementId:
                                                            summary.agreementId,
                                                      );
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (_) =>
                                                                InvoicePreviewScreen(
                                                                  pdfBytes:
                                                                      pdfBytes,
                                                                  fromWhere:
                                                                      'Agreement',
                                                                )),
                                                      );
                                                      salesManPro
                                                          .viewAgreementLoaderAt(
                                                              index, false);
                                                    },
                                              child: Container(
                                                height: height / 19,
                                                width: width / 2.5,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: (salesManPro
                                                                .view_AgreementLoadingStates[
                                                            index] ??
                                                        false)
                                                    ? const SizedBox(
                                                        height: 18,
                                                        width: 18,
                                                        child:
                                                            CircularProgressIndicator(
                                                                color:
                                                                    blue2C3F))
                                                    : Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          const Icon(
                                                            Icons
                                                                .remove_red_eye,
                                                            color: blue3F9D,
                                                          ),
                                                          const SizedBox(
                                                              width: 7),
                                                          Text_Widget(
                                                            text:
                                                                "View Agreement",
                                                            fontSize: 13,
                                                            fontweight: wt500,
                                                          )
                                                        ],
                                                      ),
                                              ),
                                            ),
                                          ],
                                        );
                                      })
                                    ],
                                  ),
                                )
                              : const SizedBox.shrink(),
                          // Container(
                          //   height: 160,
                          //   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
                          //   decoration: BoxDecoration(
                          //     color: whiteFFFF,
                          //     borderRadius: BorderRadius.circular(24),
                          //   ),
                          //   child: Column(
                          //     mainAxisAlignment: MainAxisAlignment.start,
                          //     children: [
                          //       sizedBoxHT8,
                          //       Row(
                          //         children: [
                          //           Text_Widget(
                          //             text: 'Orders',
                          //             fontSize: font16,
                          //             fontweight: wt500,
                          //             color: Colors.black,
                          //           )
                          //         ],
                          //       ),
                          //       SizedBox(height: 8), // Add some spacing
                          //       Expanded( // This is the key fix
                          //         child: ListView.builder(
                          //           padding: EdgeInsets.zero,
                          //           shrinkWrap: false, // Remove shrinkWrap when using Expanded
                          //           physics: const BouncingScrollPhysics(), // Add const for performance
                          //           itemCount: salesmanPro.phoneOrderProductsList.length,
                          //           itemBuilder: (context, index) {
                          //             final product = salesmanPro.phoneOrderProductsList[index];
                          //             return Padding(
                          //               padding: const EdgeInsets.symmetric(vertical: 4.0), // Reduced padding
                          //               child: Row(
                          //                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //                 children: [
                          //                   Expanded( // Prevent overflow
                          //                     flex: 2,
                          //                     child: Text_Widget(
                          //                       text: '${product.name} (${product.quantity} item${product.quantity > 1 ? 's' : ''})',
                          //                       fontSize: font13,
                          //                       fontweight: wt500,
                          //                       color: Colors.black,
                          //                     ),
                          //                   ),
                          //                   Text_Widget(
                          //                     text: '${product.totalPrice.toStringAsFixed(2)} AED',
                          //                     fontSize: font13,
                          //                     fontweight: wt500,
                          //                     color: Colors.black,
                          //                     textAlign: TextAlign.right,
                          //                   ),
                          //                 ],
                          //               ),
                          //             );
                          //           },
                          //         ),
                          //       ),
                          //     ],
                          //   ),
                          // ),
                          // Invoice Section
                          // shouldShowInvoiceForSaleCompleted(summaryData)

                          Consumer2<SalesManProvider,
                                  ServiceAgreementProviderForSalesMan>(
                              builder: (context23, salesManPro, serviceProvider,
                                  child) {
                            // print(summary.filledfivegallonbottle );
                            // print( summary.billId);
                            //
                            // print("summary.filledfivegallonbottle ");
                            // print(summary.billId);
                            final bool showDeliveryNote =
                                getCreditCustomerStatus(
                                        salesmanPro, summary.billId) ==
                                    "YES";
                            // print( summary.billId);
                            // print( showDeliveryNote );
                            // print(" showDeliveryNote ");
                            // print("1111111111");
                            final String documentTitle = showDeliveryNote
                                ? "Delivery Note"
                                : "Tax Invoice";
                            final String shareLabel = showDeliveryNote
                                ? "Share Delivery Note"
                                : "Share Invoice";
                            final String viewLabel = showDeliveryNote
                                ? "View Delivery Note"
                                : "View Invoice";
                            final String formattedAgreement =
                                summary.agreementType.isNotEmpty
                                    ? summary.agreementType[0] +
                                        summary.agreementType
                                            .substring(1)
                                            .toLowerCase()
                                    : '';

                            // Check if payment type is ONLY "Coupon" (case-insensitive check)
                            final List<dynamic> paymentTypes =
                                summary.paymentsTypes ?? [];
                            final bool isOnlyCouponPayment =( paymentTypes
                                        .length ==
                                    1 &&
                                paymentTypes.any((type) =>
                                    type.toString().toUpperCase() == "COUPON"))||((summary.fiveGallonBottle.deposit*summary.fiveGallonBottle.depositPrice)==summary.totalBillAmount);
                                    bool agreementType=summary.agreementType=='CANCEL';

                                    return (!agreementType &&!isOnlyCouponPayment && salesManPro.shouldShowInvoiceForSaleCompleted(widget.summaryData))
                                        ||((summary.fiveGallonBottle.focExtra??0)>0 || (summary.fiveGallonBottle.mFocExtra??0)>0 || (summary.mFocBottles>0))?
                                    Container(
                                      margin: const EdgeInsets.only(top: 15,bottom: 10),
                                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 18),
                                      decoration: BoxDecoration(
                                          color: whiteFFFF, borderRadius: BorderRadius.circular(24)),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: documentTitle,
                                            fontSize: 15,
                                            color: blue3F9D,
                                            fontweight: wt500,
                                          ),
                                          sizedBoxHT10,
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              InkWell(
                                                onTap: (salesManPro.invoiceLoadingStates [index]??false)
                                                    ? null
                                                    : () async {
                                                  salesManPro.invoiceLoaderAt(index,true);
                                                  await ServiceAgreementsPdfExportInDb.downloadInvoiceForCompleteSale(
                                                    agreementType: formattedAgreement,
                                                    customerData: widget.customerData,
                                                    totalAmount: summary.grandTotal,
                                                    context: context,
                                                    billId: summary.billId,
                                                    summaryData: summary,
                                                    showDeliveryNote: showDeliveryNote,
                                                  );
                                                  salesManPro.invoiceLoaderAt(index,false);
                                                },
                                                child: Container(
                                                  height: height / 19,
                                                  width: width/2.5,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius: BorderRadius.circular(10),
                                                    border: Border.all(color: Colors.black, width: 0.5),
                                                  ),
                                                  child:(salesManPro.invoiceLoadingStates [index]??false)
                                                  // salesManPro.isLoadingInvoice
                                                      ? const SizedBox(
                                                      height: 18,
                                                      width: 18,
                                                      child: CircularProgressIndicator(color: blue2C3F))
                                                      : Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Image.asset(
                                                        "assets/images/export.png",
                                                        scale: 3,
                                                      ),
                                                      const SizedBox(width: 7),
                                                      Text_Widget(
                                                        text: shareLabel,
                                                        fontSize: 13,
                                                        fontweight: wt500,
                                                        textOverflow: TextOverflow.ellipsis,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              if(widget.viewFrom == "")
                                                InkWell(
                                                onTap: (salesManPro.view_InvoiceLoadingStates [index]??false)
                                                    ? null
                                                    : () async {
                                                        salesManPro.viewInvoiceLoaderAt(index, true);
                                                        final pdfBytes = await ServiceAgreementsPdfExportInDb.generateInvoicePdfBytes(
                                                          agreementType:
                                                              formattedAgreement,
                                                          customerData: widget
                                                              .customerData,
                                                          totalAmount: summary
                                                              .grandTotal,
                                                          context: context,
                                                          billId:
                                                              summary.billId,
                                                          summaryData: summary,
                                                          showDeliveryNote:
                                                              showDeliveryNote,
                                                        );

                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (_) =>
                                                                InvoicePreviewScreen(
                                                              pdfBytes:
                                                                  pdfBytes,
                                                              fromWhere:
                                                                  documentTitle,
                                                              meta: {
                                                                'title':
                                                                    documentTitle,
                                                                'customer':
                                                                    'Customer: ${widget.customerData.customerName}',
                                                                'billId':
                                                                    '${showDeliveryNote ? 'Delivery Note #' : 'Invoice #'}: ${summary.billId}',
                                                                if (showDeliveryNote)
                                                                  'deliveryType':
                                                                      'Delivery Type: Standard Delivery'
                                                                else if (formattedAgreement
                                                                    .isNotEmpty)
                                                                  'agreement':
                                                                      'Agreement: $formattedAgreement',
                                                              },
                                                            ),
                                                          ),
                                                        );
                                                        salesManPro
                                                            .viewInvoiceLoaderAt(
                                                                index, false);
                                                      },
                                                child: Container(
                                                  height: height / 19,
                                                  width: width / 2.5,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    border: Border.all(
                                                        color: Colors.black,
                                                        width: 0.5),
                                                  ),
                                                  child: (salesManPro
                                                                  .view_InvoiceLoadingStates[
                                                              index] ??
                                                          false)
                                                      // salesManPro.isLoadingInvoice
                                                      ? const SizedBox(
                                                          height: 18,
                                                          width: 18,
                                                          child:
                                                              CircularProgressIndicator(
                                                                  color:
                                                                      blue2C3F))
                                                      : Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                                                      Icon(Icons.remove_red_eye,color: blue3F9D,),
                                                      const SizedBox(width: 7),
                                                      Text_Widget(
                                                        text: viewLabel,
                                                        fontSize: 13,
                                                        fontweight: wt500,
                                                        textOverflow: TextOverflow.ellipsis,
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                          ],
                                        )
                                      ],
                                    ),
                                  )
                                : const SizedBox.shrink();
                          }),

                          // Order Summary Section
                          Container(
                            margin: const EdgeInsets.only(top: 16),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 13),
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
                                      text: 'Order Summary',
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,
                                Visibility(visible: summary.mFocBottles>0,
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 4),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text:
                                          'M-FOC Water (${summary.mFocBottles})',
                                          fontSize: font14,
                                        ),
                                        Text_Widget(
                                          text: "0.0 AED",
                                          fontSize: font14,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                // Water Section - Differentiate between coupon and other payment methods
                                if (summary.filledfivegallonbottle > 0) ...[
                                  // Calculate total coupon quantity
                                  Builder(
                                    builder: (context) {
                                      // Use COUPON_COUNT from summary data (water bottles purchased with coupon)
                                      final int totalCouponQuantity =
                                          summary.couponCount;

                                      // Calculate water bottles by payment type
                                      final int waterByCoupon =
                                          totalCouponQuantity;
                                      final int waterByOtherPayment =
                                          summary.filledfivegallonbottle -
                                              totalCouponQuantity;

                                      // If coupons were used, show separately
                                      if (waterByCoupon > 0) {
                                        return Column(
                                          children: [
                                            // Show water bottles purchased with coupon
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text:
                                                      'Water ($waterByCoupon) ',
                                                  fontSize: font14,
                                                ),
                                                Text_Widget(
                                                  text: "By Coupon",
                                                  fontSize: font14,
                                                ),
                                              ],
                                            ),
                                            // Show water bottles purchased with other payment methods (if any)
                                            if (waterByOtherPayment > 0)
                                              Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text_Widget(
                                                      text:
                                                          'Water ($waterByOtherPayment)',
                                                      fontSize: font14,
                                                    ),
                                                    Text_Widget(
                                                      text:
                                                          "${summary.customerPrice * waterByOtherPayment} AED",
                                                      fontSize: font14,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                          ],
                                        );
                                      } else {
                                        // No coupons used, show total water (backward compatibility)
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text:
                                                  'Water (${summary.filledfivegallonbottle ?? 0})',
                                              fontSize: font14,
                                            ),
                                            Text_Widget(
                                              text:
                                                  "${summary.customerPrice * summary.filledfivegallonbottle} AED",
                                              fontSize: font14,
                                            ),
                                          ],
                                        );
                                      }
                                    },
                                  ),
                                ],

                                // FOC Water Section
                                if (summary.focBottles > 0)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 4),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text:
                                              'FOC Water (${summary.focBottles})',
                                          fontSize: font14,
                                        ),
                                        Text_Widget(
                                          text: "0.0 AED",
                                          fontSize: font14,
                                        ),
                                      ],
                                    ),
                                  ),

                                // Pet Bottle FOC Section
                                Builder(builder: (context) {
                                  // Use bill's PET_BOTTLE_PRODUCTS if available, else fall back to customer data
                                  final Map<String, dynamic> focPetBottleMap =
                                      summary.petBottleProducts.isNotEmpty
                                          ? summary.petBottleProducts
                                          : widget.customerData.petBottleProducts;

                                  if (focPetBottleMap.isEmpty) {
                                    return const SizedBox.shrink();
                                  }

                                  final focEntries = focPetBottleMap.entries
                                      .where((e) {
                                    final val = e.value;
                                    int qty = 0;
                                    if (val is Map) {
                                      qty = (val['FOC_QUANTITY'] ?? val['FOC'] ?? 0) as int;
                                    }
                                    return qty > 0;
                                  }).toList();

                                  if (focEntries.isEmpty) {
                                    return const SizedBox.shrink();
                                  }

                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // "FOC Pet Bottles" label badge
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6, bottom: 4),
                                        child: Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Colors.green.withOpacity(0.1),
                                                borderRadius: BorderRadius.circular(26),
                                                border: Border.all(color: Colors.green.withOpacity(0.3)),
                                              ),
                                              child: Text_Widget(
                                                text: 'FOC Pet Bottles',
                                                fontSize: font10,
                                                color: Colors.green,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      ...focEntries.map((entry) {
                                        final String name = entry.key;
                                        final dynamic val = entry.value;
                                        int focQty = 0;
                                        if (val is Map) {
                                          focQty = (val['FOC_QUANTITY'] ?? val['FOC'] ?? 0) as int;
                                        }
                                        return Padding(
                                          padding: const EdgeInsets.only(bottom: 3),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: '$name ($focQty)',
                                                fontSize: font13,
                                              ),
                                              Text_Widget(
                                                text: '0.0 AED',
                                                fontSize: font13,
                                              ),
                                            ],
                                          ),
                                        );
                                      }).toList(),
                                    ],
                                  );
                                }),

                                // Pet Bottles Section
                                summary.products.values
                                            .where((e) =>
                                                e.productCategory ==
                                                "Pet Bottles")
                                            .toList()
                                            .isNotEmpty ||
                                        summary.couponDataList.values
                                            .toList()
                                            .isNotEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Row(
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 4),
                                              decoration: BoxDecoration(
                                                  color: blueF3FF,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          26)),
                                              child: Text_Widget(
                                                text: 'Other Items',
                                                fontSize: font10,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : const SizedBox.shrink(),

                                summary.products.values
                                        .where((e) =>
                                            e.productCategory == "Pet Bottles")
                                        .toList()
                                        .isNotEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.only(top: 8),
                                        child: ListView.builder(
                                            itemCount: summary.products.values
                                                .where((e) =>
                                                    e.productCategory ==
                                                    "Pet Bottles")
                                                .length,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (BuildContext context5,
                                                int index) {
                                              var item = summary.products.values
                                                  .where((e) =>
                                                      e.productCategory ==
                                                      "Pet Bottles")
                                                  .toSet()
                                                  .toList()[index];
                                              return Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text_Widget(
                                                    text:
                                                        '${item.productName}(${item.quantity})',
                                                    fontSize: font13,
                                                  ),
                                                  (item.productName.toLowerCase().contains("cooler") && item.productName.toLowerCase().contains("coupon"))
                                                      ? const SizedBox.shrink()
                                                      : Text_Widget(
                                                          text:
                                                              '${item.price * item.quantity} AED',
                                                          fontSize: font13,
                                                        )
                                                ],
                                              );
                                            }),
                                      )
                                    : const SizedBox.shrink(),
                                summary.couponDataList.values
                                        .toList()
                                        .isNotEmpty
                                    ? ListView.builder(
                                        itemCount: summary
                                            .couponDataList.values.length,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemBuilder:
                                            (BuildContext context5, int index) {
                                          var item = summary
                                              .couponDataList.values
                                              .toList()[index];
                                          return Padding(
                                            padding:
                                                const EdgeInsets.only(top: 5),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: '${item.name}',
                                                  fontSize: font13,
                                                ),
                                                Text_Widget(
                                                  text: '${item.price} AED',
                                                  fontSize: font13,
                                                )
                                              ],
                                            ),
                                          );
                                        })
                                    : const SizedBox.shrink(),

                                // Agreement Type Section
                                summary.agreementType.isNotEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.only(top: 8),
                                        child: Row(
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 4),
                                              decoration: BoxDecoration(
                                                  color: blueF3FF,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          26)),
                                              child: Text_Widget(
                                                text:
                                                    '${capitalizeFirstLetter(summary.agreementType)} Agreement',
                                                fontSize: font10,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    : const SizedBox.shrink(),

                                // Five Gallon Deposit
                                summary.fiveGallonBottle.deposit != 0
                                    ? Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text:
                                                  'Five Gallon - Deposit (${summary.fiveGallonBottle.deposit})',
                                              fontSize: font13,
                                            ),
                                            Text_Widget(
                                              text: summary.agreementType !=
                                                      "LOST"
                                                  ? (summary.fiveGallonBottle
                                                              .deposit *
                                                          summary
                                                              .fiveGallonBottle
                                                              .depositPrice)
                                                      .toStringAsFixed(2)
                                                  : "0 AED",
                                              // '${summary.fiveGallonBottle.deposit * summary.fiveGallonBottle.depositPrice} AED',
                                              fontSize: font13,
                                            )
                                          ],
                                        ),
                                      )
                                    : const SizedBox.shrink(),

                                // Five Gallon Facility
                                summary.fiveGallonBottle.facility != 0
                                    ? Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text:
                                                  'Five Gallon - Facility (${summary.fiveGallonBottle.facility})',
                                              fontSize: font13,
                                            ),
                                            Text_Widget(
                                              text: summary.agreementType ==
                                                      "LOST"
                                                  ? (summary.fiveGallonBottle
                                                              .depositPrice *
                                                          summary
                                                              .fiveGallonBottle
                                                              .facility)
                                                      .toString()
                                                  : "0 AED",
                                              fontSize: font13,
                                            )
                                          ],
                                        ),
                                      )
                                    : const SizedBox.shrink(),

                                // Accessories Section - Show all Accessories (including tissue)
                                Builder(
                                  builder: (context) {
                                    return summary.products.values
                                            .where((e) =>
                                                e.productCategory ==
                                                "Accessories")
                                            .toList()
                                            .isNotEmpty
                                        ? ListView.builder(
                                            itemCount: summary.products.values
                                                .where((e) =>
                                                    e.productCategory ==
                                                    "Accessories")
                                                .length,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (BuildContext context5,
                                                int index) {
                                              var item = summary.products.values
                                                  .where((e) =>
                                                      e.productCategory ==
                                                      "Accessories")
                                                  .toSet()
                                                  .toList()[index];

                                              // Check if it's tissue (case-insensitive)
                                              bool isTissue = item.productName
                                                  .toLowerCase()
                                                  .contains("tissue");

                                              bool isCouponCooler = item.productName.toLowerCase().contains("cooler") && item.productName.toLowerCase().contains("coupon");
                                              // Calculate price: Show price for Sale plan, tissue, or Facility (for LOST agreements)
                                              double displayPrice = 0.0;
                                              if (isCouponCooler) { displayPrice = 0.0; } else 
                                              if (summary.agreementType ==
                                                  "LOST") {
                                                displayPrice = item.plans ==
                                                        "Facility"
                                                    ? item.price * item.quantity
                                                    : 0.0;
                                              } else {
                                                // For non-LOST: Show price for Sale plan or tissue
                                                displayPrice = (item.plans ==
                                                            "Sale" ||
                                                        isTissue)
                                                    ? item.price * item.quantity
                                                    : 0.0;
                                              }

                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                    top: 5),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text_Widget(
                                                      text:
                                                          '${item.productName}(${item.quantity})',
                                                      fontSize: font13,
                                                    ),
                                                     isCouponCooler ? const SizedBox.shrink() : Text_Widget(
                                                       text: displayPrice > 0
                                                           ? '${displayPrice.toStringAsFixed(2)} AED'
                                                           : "0 AED",
                                                       fontSize: font13,
                                                     )
                                                  ],
                                                ),
                                              );
                                            })
                                        : const SizedBox.shrink();
                                  },
                                ),

                                // Others Category Section (includes tissue)
                                summary.products.values
                                        .where((e) =>
                                            e.productCategory == "Others" ||
                                            (e.productCategory !=
                                                    "Accessories" &&
                                                e.productCategory !=
                                                    "Pet Bottles" &&
                                                e.productName
                                                    .toLowerCase()
                                                    .contains("tissue")))
                                        .toList()
                                        .isNotEmpty
                                    ? ListView.builder(
                                        itemCount: summary.products.values
                                            .where((e) =>
                                                e.productCategory == "Others" ||
                                                (e.productCategory !=
                                                        "Accessories" &&
                                                    e.productCategory !=
                                                        "Pet Bottles" &&
                                                    e.productName
                                                        .toLowerCase()
                                                        .contains("tissue")))
                                            .length,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemBuilder:
                                            (BuildContext context5, int index) {
                                          var item = summary.products.values
                                              .where((e) =>
                                                  e
                                                          .productCategory ==
                                                      "Others" ||
                                                  (e.productCategory !=
                                                          "Accessories" &&
                                                      e.productCategory !=
                                                          "Pet Bottles" &&
                                                      e.productName
                                                          .toLowerCase()
                                                          .contains("tissue")))
                                              .toSet()
                                              .toList()[index];

                                          return Padding(
                                            padding:
                                                const EdgeInsets.only(top: 5),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text:
                                                      '${item.productName}(${item.quantity})',
                                                  fontSize: font13,
                                                ),
                                                Text_Widget(
                                                  text:
                                                      '${item.price * item.quantity} AED',
                                                  fontSize: font13,
                                                )
                                              ],
                                            ),
                                          );
                                        })
                                    : const SizedBox.shrink(),

                                const Divider(
                                  color: grey9B9B,
                                  thickness: 1,
                                ),
                                sizedBoxHT3,
                                // // Total Section with VAT Calculation
                                // Consumer<SalesManProvider>(
                                //   builder: (context90, salesManPro, child) {
                                //     // Calculate total deposit amount (NO VAT on deposits)
                                //     // 1. Five Gallon deposits from agreement
                                //     double fiveGallonDepositAmount = summary.fiveGallonBottle.deposit *
                                //         summary.fiveGallonBottle.depositPrice;
                                //     final int waterByCoupon = summary.couponCount;
                                //     final int waterByOtherPayment = summary.filledfivegallonbottle - waterByCoupon;
                                //
                                //     // 2. Accessories with Deposit plan
                                //     double accessoriesDepositAmount = summary.products.values
                                //         .where((item) => item.plans == "Deposit")
                                //         .fold(0.0, (sum, item) => sum + (item.price * item.quantity));
                                //
                                //     // Total deposit amount (excluded from VAT)
                                //     double totalDepositAmount = fiveGallonDepositAmount + accessoriesDepositAmount;
                                //
                                //     // Get the base total
                                //     double baseTotal = summary.agreementType == "CANCEL"
                                //         ? summary.agreementPrice
                                //         : summary.totalBillAmount;
                                //
                                //     // Exclude coupon-purchased water from payable amount (already prepaid)
                                //     // Calculate amount for water purchased with OTHER payment methods
                                //
                                //     double waterAmountByOtherPayment = summary.customerPrice * waterByOtherPayment;
                                //     print(waterAmountByOtherPayment);
                                //     print("waterAmountByOtherPayment11");
                                //     // Calculate products amount (pet bottles and accessories sold)
                                //     double petBottlesAmount = summary.products.values
                                //         .where((e) => e.productCategory == "Pet Bottles")
                                //         .fold(0.0, (sum, item) => sum + (item.price * item.quantity));
                                //
                                //     double accessoriesSaleAmount = summary.products.values
                                //         .where((e) => e.productCategory == "Accessories" && e.plans == "Sale")
                                //         .fold(0.0, (sum, item) => sum + (item.price * item.quantity));
                                //
                                //     // ========== COUPON PRICE CALCULATION - ADDED ==========
                                //     // Calculate total coupon price from couponDataList
                                //     double totalCouponPrice = 0.0;
                                //     if (summary.couponDataList.isNotEmpty) {
                                //       try {
                                //         summary.couponDataList.values.forEach((coupon) {
                                //           if (coupon is CouponModel) {
                                //             totalCouponPrice += (coupon.price * coupon.qty);
                                //           } else {
                                //             // Fallback: try to access as dynamic map
                                //             try {
                                //               final price = (coupon as dynamic).price ?? 0.0;
                                //               final qty = (coupon as dynamic).qty ?? 0;
                                //               totalCouponPrice += (price * qty);
                                //             } catch (e) {
                                //               print("Error calculating coupon price: $e");
                                //             }
                                //           }
                                //         });
                                //       } catch (e) {
                                //         print("Error processing couponDataList: $e");
                                //       }
                                //     }
                                //     print("totalCouponPrice: $totalCouponPrice");
                                //     print("couponDataList length: ${summary.couponDataList.length}");
                                //
                                //     // Calculate subtotal including coupon prices
                                //     double subtotalIncludingCoupon = waterAmountByOtherPayment + petBottlesAmount + accessoriesSaleAmount + totalCouponPrice;
                                //
                                //     // Taxable amount = Subtotal (including coupon) - All deposits
                                //     double taxableAmount = subtotalIncludingCoupon - totalDepositAmount;
                                //
                                //     double vatAmount = 0.0;
                                //     double finalTotal = subtotalIncludingCoupon; // Default: no VAT
                                //
                                //     // Calculate VAT ONLY on taxable items (excluding deposits)
                                //     // Only for EXCLUDING customers (or empty/null tax category)
                                //     if ((customerData.customerTaxCategory == "EXCLUDING" ||
                                //         (customerData.customerTaxCategory?.isEmpty ?? true)) &&
                                //         taxableAmount > 0) {
                                //       vatAmount = taxableAmount * 0.05; // 5% VAT on non-deposit items only
                                //       finalTotal = taxableAmount + vatAmount + totalDepositAmount;
                                //     } else {
                                //       // If no VAT, finalTotal is subtotal + deposits
                                //       finalTotal = subtotalIncludingCoupon + totalDepositAmount;
                                //     }
                                //
                                //     return Column(
                                //       children: [
                                //         // Show Subtotal and VAT breakdown ONLY for EXCLUDING customers
                                //         if ((customerData.customerTaxCategory == "EXCLUDING" ||
                                //             (customerData.customerTaxCategory?.isEmpty ?? true)) &&
                                //             taxableAmount > 0) ...[
                                //           Row(
                                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //             children: [
                                //               Text_Widget(
                                //                 text: 'Subtotal',
                                //                 fontSize: font14,
                                //                 fontweight: wt500,
                                //               ),
                                //               Text_Widget(
                                //                 text: '${subtotalIncludingCoupon.toStringAsFixed(2)} AED',
                                //                 fontSize: font14,
                                //                 fontweight: wt500,
                                //               ),
                                //             ],
                                //           ),
                                //           sizedBoxHT5,
                                //           Row(
                                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //             children: [
                                //               Text_Widget(
                                //                 text: 'VAT (5%)',
                                //                 fontSize: font14,
                                //                 fontweight: wt500,
                                //               ),
                                //               Text_Widget(
                                //                 text: '${summary.totalVatAmount.toStringAsFixed(2)} AED',
                                //                 fontSize: font14,
                                //                 fontweight: wt500,
                                //               ),
                                //             ],
                                //           ),
                                //           if (totalDepositAmount > 0) ...[
                                //             sizedBoxHT5,
                                //             Row(
                                //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //               children: [
                                //                 Text_Widget(
                                //                   text: 'Deposit (No VAT)',
                                //                   fontSize: font14,
                                //                   fontweight: wt500,
                                //                 ),
                                //                 Text_Widget(
                                //                   text: '${totalDepositAmount.toStringAsFixed(2)} AED',
                                //                   fontSize: font14,
                                //                   fontweight: wt500,
                                //                 ),
                                //               ],
                                //             ),
                                //           ],
                                //           sizedBoxHT5,
                                //         ],
                                //         // Total - always shown
                                //         Row(
                                //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //           children: [
                                //             Text_Widget(
                                //               text: 'Total ',
                                //               fontSize: font14,
                                //               fontweight: wt600,
                                //             ),
                                //             Text_Widget(
                                //               text: '${finalTotal.toStringAsFixed(2)} AED',
                                //               fontSize: font14,
                                //               fontweight: wt600,
                                //             ),
                                //           ],
                                //         ),
                                //       ],
                                //     );
                                //   },
                                // ),
                                // Total Section with VAT Calculation
                                Consumer<SalesManProvider>(
                                  builder: (context90, salesManPro, child) {
                                    // Calculate total deposit amount (NO VAT on deposits)
                                    // 1. Five Gallon deposits from agreement

                                    double fiveGallonDepositAmount = summary
                                            .fiveGallonBottle.deposit *
                                        summary.fiveGallonBottle.depositPrice;

                                    final int waterByCoupon =
                                        summary.couponCount;
                                    final int waterByOtherPayment =
                                        summary.filledfivegallonbottle -
                                            waterByCoupon;

                                    // 2. Accessories with Deposit plan
                                    double accessoriesDepositAmount = summary
                                        .products.values
                                        .where(
                                            (item) => item.plans == "Deposit")
                                        .fold(
                                            0.0,
                                            (sum, item) =>
                                                sum +
                                                (item.price * item.quantity));

                                    // Total deposit amount (excluded from VAT)
                                    double totalDepositAmount =
                                        fiveGallonDepositAmount +
                                            accessoriesDepositAmount;

                                    // Get the base total
                                    double baseTotal =
                                        summary.agreementType == "CANCEL"
                                            ? summary.agreementPrice
                                            : summary.totalBillAmount;

                                    // Exclude coupon-purchased water from payable amount (already prepaid)
                                    // Calculate amount for water purchased with OTHER payment methods

                                    double waterAmountByOtherPayment =
                                        summary.customerPrice *
                                            waterByOtherPayment;

                                    // Calculate products amount (pet bottles, accessories, and others sold)
                                    // Include all Pet Bottles
                                    double petBottlesAmount = summary
                                        .products.values
                                        .where((e) =>
                                            e.productCategory == "Pet Bottles")
                                        .fold(
                                            0.0,
                                            (sum, item) =>
                                                sum +
                                                (item.price * item.quantity));

                                    // Include Accessories with Sale plan OR Tissue (case-insensitive check)
                                    double accessoriesSaleAmount = summary
                                        .products.values
                                        .where((e) =>
                                            e.productCategory ==
                                                "Accessories" &&
                                            (e.plans == "Sale" ||
                                                e.productName
                                                    .toLowerCase()
                                                    .contains("tissue")))
                                        .fold(
                                            0.0,
                                            (sum, item) =>
                                                sum +
                                                (item.price * item.quantity));

                                    // Include Others category products (includes tissue)
                                    double othersAmount = summary
                                        .products.values
                                        .where((e) =>
                                            e.productCategory == "Others" ||
                                            (e.productCategory !=
                                                    "Accessories" &&
                                                e.productCategory !=
                                                    "Pet Bottles" &&
                                                e.productName
                                                    .toLowerCase()
                                                    .contains("tissue")))
                                        .fold(
                                            0.0,
                                            (sum, item) =>
                                                sum +
                                                (item.price * item.quantity));

                                    // ========== COUPON PRICE CALCULATION - ADDED ==========
                                    // Calculate total coupon price from couponDataList
                                    double totalCouponPrice = 0.0;
                                    if (summary.couponDataList.isNotEmpty) {
                                      try {
                                        for (var coupon
                                            in summary.couponDataList.values) {
                                          if (coupon is CouponModel) {
                                            totalCouponPrice +=
                                                (coupon.price * coupon.qty);
                                          } else {
                                            // Fallback: try to access as dynamic map
                                            try {
                                              final price =
                                                  (coupon as dynamic).price ??
                                                      0.0;
                                              final qty =
                                                  (coupon as dynamic).qty ?? 0;
                                              totalCouponPrice += (price * qty);
                                            } catch (e) {
                                              print(
                                                  "Error calculating coupon price: $e");
                                            }
                                          }
                                        }
                                      } catch (e) {
                                        print(
                                            "Error processing couponDataList: $e");
                                      }
                                    }
                                    // print("totalCouponPrice: $totalCouponPrice");
                                    // print("couponDataList length: ${summary.couponDataList.length}");

                                    // Calculate subtotal including coupon prices and others category
                                    double subtotalIncludingCoupon =
                                        waterAmountByOtherPayment +
                                            petBottlesAmount +
                                            accessoriesSaleAmount +
                                            othersAmount +
                                            totalCouponPrice;

                                    // Taxable amount = Subtotal (including coupon) - All deposits
                                    double taxableAmount =
                                        subtotalIncludingCoupon -
                                            totalDepositAmount;

                                    double vatAmount = 0.0;
                                    double finalTotal =
                                        subtotalIncludingCoupon; // Default: no VAT

                                    // Calculate VAT ONLY on taxable items (excluding deposits)
                                    // Only for EXCLUDING customers (or empty/null tax category)
                                    if ((widget.customerData
                                                    .customerTaxCategory ==
                                                "EXCLUDING" ||
                                            (widget
                                                    .customerData
                                                    .customerTaxCategory
                                                    ?.isEmpty ??
                                                true)) &&
                                        taxableAmount > 0) {
                                      vatAmount = taxableAmount *
                                          0.05; // 5% VAT on non-deposit items only
                                      // Final total = taxable amount + VAT
                                      // Deposits are already excluded from taxable amount
                                      finalTotal = taxableAmount + vatAmount;

                                      // Handle deposits based on agreement type
                                      if (summary.agreementType == "NEW" ||
                                          summary.agreementType == "LOST") {
                                        // Customers pay deposits for NEW and LOST agreements
                                        finalTotal =
                                            finalTotal + totalDepositAmount;
                                        finalTotal = subtotalIncludingCoupon +
                                            totalDepositAmount;
                                      } else if (summary.agreementType ==
                                          "RETURN") {
                                        // Customers get deposits back for RETURN agreements (refund)
                                        finalTotal =
                                            finalTotal - totalDepositAmount;
                                      }
                                      // For other agreement types, deposits stay excluded (no change to finalTotal)
                                    } else {
                                      // If no VAT, handle deposits based on agreement type
                                      if (summary.agreementType == "NEW" ||
                                          summary.agreementType == "LOST") {
                                        // Customers pay deposits for NEW and LOST agreements
                                        finalTotal = subtotalIncludingCoupon +
                                            totalDepositAmount;
                                      } else if (summary.agreementType ==
                                          "RETURN") {
                                        // Customers get deposits back for RETURN agreements (refund)
                                        finalTotal = subtotalIncludingCoupon -
                                            totalDepositAmount;
                                        finalTotal = subtotalIncludingCoupon +
                                            totalDepositAmount;
                                      } else {
                                        // For other agreement types, deposits stay excluded
                                        finalTotal = subtotalIncludingCoupon;
                                      }
                                    }

                                    return Column(
                                      children: [
                                        // Show Subtotal and VAT breakdown ONLY for EXCLUDING customers
                                        if ((widget.customerData
                                                        .customerTaxCategory ==
                                                    "EXCLUDING" ||
                                                (widget
                                                        .customerData
                                                        .customerTaxCategory
                                                        ?.isEmpty ??
                                                    true)) &&
                                            taxableAmount > 0) ...[
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: 'Subtotal',
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                              Text_Widget(
                                                text:
                                                    '${subtotalIncludingCoupon.toStringAsFixed(2)} AED',
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT5,
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: 'VAT (5%)',
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                              Text_Widget(
                                                text:
                                                    '${summary.totalVatAmount.toStringAsFixed(2)} AED',
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                            ],
                                          ),
                                          if (totalDepositAmount > 0) ...[
                                            sizedBoxHT5,
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: 'Deposit (No VAT)',
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                                Text_Widget(
                                                  text:
                                                      '${summary.agreementType == "RETURN" ? "-" : "+"}${totalDepositAmount.toStringAsFixed(2)} AED',
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                              ],
                                            ),
                                          ],
                                          sizedBoxHT5,
                                        ],
                                        // Total - always shown
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: 'Total ',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Text_Widget(
                                              text:
                                                  '${summary.totalBillAmount.toStringAsFixed(2)} AED',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),

                          // Add some spacing between each summary item
                          if (index < widget.summaryData.length - 1)
                            const SizedBox(height: 20),
                        ],
                      );
                    },
                  );
                }),
                sizedBoxHT50,
                // sizedBoxHT20,
                // PrimaryButtonWithIcon_Widget(
                //     text: 'Scan Barcode and Redeem',
                //     image: 'assets/icons/barcodeAndRedeem_Icon.png',
                //     iconColor: blue3F9D,
                //     textColor: blue3F9D,
                //     backgroundColor: blueF3FF,
                //     fontSize: font12,
                //     fontweight: wt400,
                //     width: width / 1.1,
                //     onPressed: () {}),
                // sizedBoxHT20,
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     SecondaryButton_Widget(
                //         width: width / 2.2, text: 'Cancel', onPressed: () {}),
                //     PrimaryButton_Widget(
                //         text: 'Submit',
                //         width: width / 2.2,
                //         onPressed: () {
                //           showConfirmationDialog(context);
                //         }),
                //   ],
                // ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: shouldHideFab
              ? const SizedBox.shrink()
              : Consumer2<SalesManProvider, SalesmenHomescreenProvider>(
                  builder: (context12, salesmanPro, salesmanHomePro, child) {
                  return Container(
                    height: 45,
                    width: width,
                    margin: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      // onPressed: () async {
                      //   salesmanPro.toggleDismiss();
                      //   salesmanPro.clearExtraAgreementControllers();
                      //   salesmanPro.clearReturnControllers();
                      //   salesmanPro.clearLostControllers();
                      //   salesmanPro.clearCancelAgreement();
                      //   salesmanPro.clearSaleDetailsControllers();
                      //   salesmanPro.notifyAgreementPdf(false);
                      //
                      //   var fetchedCustomerDetails = await salesmanPro.getCustomerDetails(widget.customerData.customerId);
                      //
                      //   if (fetchedCustomerDetails != null) {
                      //     final prefs = await SharedPreferences.getInstance();
                      //     List<String>? staffRouteId = prefs.getStringList('routeId') ?? [];
                      //
                      //     final totalDsrBottle = await salesmanPro.todayBalanceDsrBottles(
                      //       staffRouteId.first,
                      //       fetchedCustomerDetails.customerId,
                      //     );
                      //
                      //     int balanceDsr = fetchedCustomerDetails.dsrBottles - totalDsrBottle;
                      //     balanceDsr = balanceDsr < 0 ? 0 : balanceDsr;
                      //
                      //
                      //     final totalFocBottle = await salesmanPro.todayBalanceFocBottles(
                      //       staffRouteId.first,
                      //       fetchedCustomerDetails.customerId,
                      //     );
                      //
                      //     int balanceFoc = fetchedCustomerDetails.focBottlesCount! - totalFocBottle;
                      //
                      //
                      //     balanceFoc = balanceFoc < 0 ? 0 : balanceFoc;
                      //
                      //     final updatedCustomerDetails = fetchedCustomerDetails.copyWith(
                      //       dsrBottles: balanceDsr, approvedFocBottles: balanceFoc,
                      //     );
                      //
                      //
                      //     salesExecutivePro.clearQrControllers();
                      //     salesExecutivePro.checkStockAvailable(staffRouteId.first);
                      //     salesmanPro.dismissSaleBool();
                      //     salesmanPro.showOtherProducts(updatedCustomerDetails);
                      //     salesmanPro.fetchPetBottlesAndTissue();
                      //     salesmanPro.salesDetailsGrandTotalSum(updatedCustomerDetails);
                      //     salesmanPro.notifySalesShowCount(updatedCustomerDetails);
                      //     salesmanPro.getCustomerCoupons(updatedCustomerDetails.region);
                      //
                      //     if (widget.from != 'salesman' && widget.from != 'driver') {
                      //       callNext(
                      //         SalesDetailsScreen(
                      //           customerData: updatedCustomerDetails, // Pass the updated model here
                      //           addedByPhone: widget.addedByPhone,
                      //           addedById: widget.addedById,
                      //           addedByName: widget.addedByName,
                      //           fromWhere: 'SALES',
                      //           phoneOrderId: '',
                      //           userDesignation: '',
                      //           fromShiftLocation: 'No',
                      //         ),
                      //         context,
                      //       );
                      //     }
                      //   } else {
                      //     ScaffoldMessenger.of(context).showSnackBar(
                      //       const SnackBar(content: Text('Customer details not found')),
                      //     );
                      //   }
                      // },
                      onPressed: () => runOnce(() async {
                        if (salesmanPro.customerDetailsLoading) {
                          showCustomLoader(context);
                          return;
                        }

                        final BuildContext savedContext = context;

                        salesmanPro.customerDetailsLoader(true);
                        showCustomLoader(context);

                        try {
                          salesmanPro.toggleDismiss();
                          salesmanPro.clearExtraAgreementControllers();
                          salesmanPro.clearReturnControllers();
                          salesmanPro.clearLostControllers();
                          salesmanPro.clearCancelAgreement();
                          salesmanPro.notifyAgreementPdf(false);

                          var fetchedCustomerDetails =
                              await salesmanPro.getCustomerDetails(
                                  widget.customerData.customerId);
                          salesmanPro.clearSaleDetailsControllers(fetchedCustomerDetails);

                          if (fetchedCustomerDetails != null) {
                            final prefs = await SharedPreferences.getInstance();
                            List<String>? staffRouteId =
                                prefs.getStringList('routeId') ?? [];

                            final totalDsrBottle =
                                await salesmanPro.todayBalanceDsrBottles(
                              staffRouteId.first,
                              fetchedCustomerDetails.customerId,
                            );

                            int balanceDsr = fetchedCustomerDetails.dsrBottles -
                                totalDsrBottle;
                            balanceDsr = balanceDsr < 0 ? 0 : balanceDsr;

                            final totalFocBottle =
                                await salesmanPro.todayBalanceFocBottles(
                              staffRouteId.first,
                              fetchedCustomerDetails.customerId,
                            );

                            final totalMFocBottle =
                            await salesmanPro.todayBalanceMarketingFocBottles(
                              staffRouteId.first,
                              fetchedCustomerDetails.customerId,
                            );

                            int balanceFoc =
                                fetchedCustomerDetails.approvedFocBottles -
                                    totalFocBottle;

                            int balanceMFoc =
                                fetchedCustomerDetails.approvedMarketingFocBottles! -
                                    totalMFocBottle;

                            print(' FOC DETAILS $balanceFoc ${fetchedCustomerDetails.focBottlesCount} $totalFocBottle');
                            print(' MFOC DETAILS $balanceMFoc ${fetchedCustomerDetails.marketingFocBottlesCount} $totalMFocBottle');

                            balanceFoc = balanceFoc < 0 ? 0 : balanceFoc;

                            final updatedCustomerDetails =
                                fetchedCustomerDetails.copyWith(
                              dsrBottles: balanceDsr,
                              approvedFocBottles: balanceFoc,
                                  approvedMarketingFocBottles: balanceMFoc
                            );

                            print('${updatedCustomerDetails.approvedFocBottles} KRFKRMFRKMF ');
                            salesExecutivePro.clearQrControllers();
                            salesExecutivePro
                                .checkStockAvailable(staffRouteId.first);
                            salesmanPro.dismissSaleBool();
                            salesmanPro
                                .showOtherProducts(updatedCustomerDetails);
                            salesmanPro.fetchPetBottlesAndTissue();
                            salesmanPro.salesDetailsGrandTotalSum(
                                updatedCustomerDetails);
                            salesmanPro
                                .notifySalesShowCount(updatedCustomerDetails);
                            salesmanPro.getCustomerCoupons(
                                updatedCustomerDetails.region,
                                customerId: updatedCustomerDetails.customerId);
                            salesmanPro.setMFocDetails((updatedCustomerDetails.extraRequestedMFOCCount??0));
                            salesmanPro.setApprovedFocCount((updatedCustomerDetails.extraRequestedCount??0));
                            await salesmanPro.getFiveGallonProductId();
                            hideCustomLoader(context);
                            await Future.delayed(
                                const Duration(milliseconds: 200));

                            if (widget.from != 'salesman' &&
                                widget.from != 'driver') {
                              callNext(
                                SalesDetailsScreen(
                                  customerData: updatedCustomerDetails,
                                  addedByPhone: widget.addedByPhone,
                                  addedById: widget.addedById,
                                  addedByName: widget.addedByName,
                                  fromWhere: 'SALES',
                                  phoneOrderId: '',
                                  userDesignation: '',
                                  fromShiftLocation: 'No',
                                ),
                                savedContext,
                              );
                            }
                          } else {
                            hideCustomLoader(context);
                            await Future.delayed(
                                const Duration(milliseconds: 200));

                            ScaffoldMessenger.of(savedContext).showSnackBar(
                              const SnackBar(
                                  content: Text('Customer details not found')),
                            );
                          }
                        } finally {
                          salesmanPro.customerDetailsLoader(false);
                        }
                      }),
                      style: ElevatedButton.styleFrom(
                        side: const BorderSide(color: violet3F9D),
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Sale Again',
                        style: TextStyle(
                          fontSize: 16,
                          color: violet3F9D,
                          fontFamily: "Poppins",
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                })),
    );
  }

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible:
          false, // Prevents closing the dialog by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            color: whiteF7F7,
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  "assets/images/Comfirm_Successfull.gif",
                  scale: 7,
                ),
                const Text(
                  'Successfully Delivered ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 10),
                const Text_Widget(
                  text: 'Please Confirm Payment Received',
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                const Text(
                  '196.5 AED',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 29,
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Share Invoice',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                          text: 'Confirm',
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CompletedSalesDetailsScreenForBuilding extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  CompletedSalesDetailsScreenForBuilding(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sale Completed',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Column(
            children: [
              SalesDetailsContainer_Widget(
                customerData: CustomerDetailsModel.dummy(),
                addedByPhone: addedByPhone,
                addedById: addedById,
                addedByName: addedByName,
                viewFrom: '',
              ),
              sizedBoxHT10,
              Container(
                margin: const EdgeInsets.only(top: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Five Gallon Bottle ( 4 Item)',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '112.5 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Free of Cost ( 1 Item )',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '0 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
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
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Hot & Cool Dispenser ',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '50 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: '60 bottle + Cooler Coupon',
                          fontSize: font14,
                        ),
                        Text_Widget(
                          text: '420 AED',
                          fontSize: font14,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    const Divider(
                      color: grey9B9B,
                      thickness: 1,
                    ),
                    sizedBoxHT3,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Total ',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Text_Widget(
                          text: '496 AED',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // sizedBoxHT20,
              // PrimaryButtonWithIcon_Widget(
              //     text: 'Scan Barcode and Redeem',
              //     image: 'assets/icons/barcodeAndRedeem_Icon.png',
              //     iconColor: blue3F9D,
              //     textColor: blue3F9D,
              //     backgroundColor: blueF3FF,
              //     fontSize: font12,
              //     fontweight: wt400,
              //     width: width / 1.1,
              //     onPressed: () {}),
              // sizedBoxHT20,
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     SecondaryButton_Widget(
              //         width: width / 2.2, text: 'Cancel', onPressed: () {}),
              //     PrimaryButton_Widget(
              //         text: 'Submit',
              //         width: width / 2.2,
              //         onPressed: () {
              //           showConfirmationDialog(context);
              //         }),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible:
          false, // Prevents closing the dialog by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            color: whiteF7F7,
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  "assets/images/Comfirm_Successfull.gif",
                  scale: 7,
                ),
                const Text(
                  'Successfully Delivered ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 10),
                const Text_Widget(
                  text: 'Please Confirm Payment Received ',
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                const Text(
                  '196.5 AED',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 29,
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Share Invoice',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                          text: 'Confirm',
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}