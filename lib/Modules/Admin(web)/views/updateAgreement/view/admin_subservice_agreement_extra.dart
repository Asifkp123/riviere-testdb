// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
// import 'package:riviere/Modules/Sales%20Executive/controller/serviceAgreementControllerForSE.dart';
// import 'package:riviere/Modules/Admin(web)/views/updateAgreement/view/admin_showAddOtherProductsDialog.dart';
// import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
// import 'package:riviere/Providers/MainProvider.dart';
// import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
// import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
//
//
// class AdminSubserviceAgreementExtra extends StatelessWidget {
//   final CustomerDetailsModel customerData;
//   const AdminSubserviceAgreementExtra({super.key,required this.customerData});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return  Consumer2<ServiceAgreementProviderForSE,SalesManProvider>(
//         builder: (context1, value1, salesmanPro,child) {
//           return SingleChildScrollView(
//             child: Column(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
//                   decoration: BoxDecoration(
//                     color: whiteFFFF,
//                     borderRadius: BorderRadius.circular(24),
//                   ),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Row(
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 4),
//                                 decoration: BoxDecoration(
//                                   color: blueF3FF,
//                                   borderRadius: BorderRadius.circular(16),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     const Padding(
//                                       padding: EdgeInsets.symmetric(vertical: 3),
//                                       child: Icon(
//                                         CupertinoIcons.person,
//                                         color: blue3F9D,
//                                         size: 12,
//                                       ),
//                                     ),
//                                     Padding(
//                                       padding: const EdgeInsets.only(
//                                           top: 3, bottom: 3, left: 5),
//                                       child: Text_Widget(
//                                         text: customerData.classification,
//                                         fontSize: font10,
//                                         color: blue3F9D,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 10, vertical: 6),
//                                 decoration: BoxDecoration(
//                                   color: greyF4F5,
//                                   borderRadius: BorderRadius.circular(16),
//                                 ),
//                                 child: Text_Widget(
//                                   text: 'Deposit ${customerData.fiveGallonBottle.deposit}',
//                                   fontSize: font12,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                               sizedBoxWT8,
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 10, vertical: 6),
//                                 decoration: BoxDecoration(
//                                   color: greyF4F5,
//                                   borderRadius: BorderRadius.circular(16),
//                                 ),
//                                 child: Text_Widget(
//                                   text: 'Facility ${customerData.fiveGallonBottle.facility+customerData.approvedFocBottles}',
//                                   fontSize: font12,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       sizedBoxHT10,
//                       Row(
//                         children: [
//                           Text_Widget(
//                             text: 'Extra Agreement',
//                             fontSize: font15,
//                             fontweight: wt500,
//                             color: blue3F9D,
//                           )
//                         ],
//                       ),
//                       sizedBoxHT20,
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           SizedBox(
//                             width: width / 3.7,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 const Icon(
//                                   CupertinoIcons.tag,
//                                   size: 22,
//                                   color: black0000,
//                                 ),
//                                 Text_Widget(
//                                   text: 'Deposit',
//                                   fontSize: font14,
//                                   fontweight: wt600,
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(
//                             width: width / 3.4,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Consumer<SalesManProvider>(
//                                     builder: (context56, salesmanPro, child) {
//                                       return InkWell(
//                                         onTap: (){
//                                           salesmanPro.decrementFiveGallonDeposit(context,customerData);
//                                           salesmanPro.extraGrandTotal();
//                                         },
//                                         child: const CircleAvatar(
//                                           radius: 15,
//                                           backgroundColor: blueF3FF,
//                                           child: Icon(
//                                             CupertinoIcons.minus,
//                                             color: blue3F9D,
//                                             size: 18,
//                                           ),
//                                         ),
//                                       );
//                                     }),
//                                 Consumer<SalesManProvider>(
//                                     builder: (context16, salesmanPro, child) {
//                                       return Text_Widget(
//                                         text: salesmanPro.extraFiveGallonDepositQty.toString(),
//                                         fontSize: font22,
//                                         fontweight: wt500,
//                                       );
//                                     }),
//                                 Consumer<SalesManProvider>(
//                                     builder: (context56, salesmanPro, child) {
//                                       return InkWell(
//                                         onTap: () {
//                                           salesmanPro.incrementFiveGallonDeposit(context,customerData);
//                                           salesmanPro.extraGrandTotal();
//                                         },
//                                         child: const CircleAvatar(
//                                           radius: 15,
//                                           backgroundColor: blueF3FF,
//                                           child: Icon(
//                                             CupertinoIcons.plus,
//                                             color: blue3F9D,
//                                             size: 18,
//                                           ),
//                                         ),
//                                       );
//                                     }),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                       sizedBoxHT20,
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           SizedBox(
//                             width: width / 3.7,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 const Icon(
//                                   CupertinoIcons.tag,
//                                   size: 22,
//                                   color: black0000,
//                                 ),
//                                 Text_Widget(
//                                   text: 'Facility',
//                                   fontSize: font14,
//                                   fontweight: wt600,
//                                 ),
//                               ],
//                             ),
//                           ),
//                           SizedBox(
//                             width: width / 3.4,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Consumer<SalesManProvider>(
//                                     builder: (context76, salesmanPro, child) {
//                                       return InkWell(
//                                         onTap: (){
//                                           salesmanPro.decrementFiveGallonFacility(context);
//                                         },
//                                         child: const CircleAvatar(
//                                           radius: 15,
//                                           backgroundColor: blueF3FF,
//                                           child: Icon(
//                                             CupertinoIcons.minus,
//                                             color: blue3F9D,
//                                             size: 18,
//                                           ),
//                                         ),
//                                       );
//                                     }),
//                                 Consumer<SalesManProvider>(
//                                     builder: (context52, salesmanPro, child) {
//                                       return Text_Widget(
//                                         text: salesmanPro.extraFiveGallonFacilityQty.toString(),
//                                         fontSize: font22,
//                                         fontweight: wt500,
//                                       );
//                                     }),
//                                 Consumer<SalesManProvider>(
//                                     builder: (context56, salesmanPro, child) {
//                                       return InkWell(
//                                         onTap: salesmanPro.isProcessingF
//                                             ? null
//                                             : () {
//                                           salesmanPro.incrementFiveGallonFacility(context56);
//                                         },
//                                         child: const CircleAvatar(
//                                           radius: 15,
//                                           backgroundColor: blueF3FF,
//                                           child: Icon(
//                                             CupertinoIcons.plus,
//                                             color: blue3F9D,
//                                             size: 18,
//                                           ),
//                                         ),
//                                       );
//                                     }),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                       sizedBoxHT20,
//                       const Divider(
//                         color: grey9B9B,
//                         thickness: 0.45,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text_Widget(
//                             text: 'Total Price',
//                             fontSize: font14,
//                             fontweight: wt600,
//                           ),
//                           Consumer<SalesManProvider>(
//                             builder: (context57, salesmanPro, child) {
//                               return Text_Widget(
//                                 text: '${salesmanPro.extraFiveGallonTotalPrice.toStringAsFixed(2)} AED',
//                                 fontSize: font16,
//                                 fontweight: wt600,
//                                 color: blue3F9D,
//                               );
//                             },
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 sizedBoxHT10,
//
//                 Consumer<SalesManProvider>(
//                     builder: (context33,salesManPro,child) {
//                       return ListView.builder(
//                           itemCount:salesManPro.getSelectedExtraAgreementItems().length,
//                           physics: const NeverScrollableScrollPhysics(),
//                           shrinkWrap: true,
//                           itemBuilder: (BuildContext context5,int index){
//                             var item=salesManPro.getSelectedExtraAgreementItems()[index];
//                             String saleType="";
//                             int  quantity=0;
//                             for (var product in customerData.products.values) {
//                               if (item.productName == product.productName) {
//                                 saleType = product.plans;
//                                 quantity = product.quantity;
//                                 break; // Exit loop once match is found
//                               }
//                             }
//                             // customerData.products.
//                             return Padding(
//                               padding: const EdgeInsets.only(bottom: 16.0),
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                     horizontal: 12, vertical: 13),
//                                 decoration: BoxDecoration(
//                                   color: whiteFFFF,
//                                   borderRadius: BorderRadius.circular(24),
//                                 ),
//                                 child: Column(
//                                   children: [
//                                     sizedBoxHT10,
//                                     Row(
//                                       mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Expanded(
//                                           child: Text_Widget(
//                                             text: item.productName,
//                                             fontSize: font15,
//                                             fontweight: wt500,
//                                             color: blue3F9D,
//                                             textOverflow: TextOverflow.ellipsis,
//                                           ),
//                                         ),
//
//                                         Row(
//                                           children: [
//                                             Container(
//                                               padding: const EdgeInsets.symmetric(
//                                                   horizontal: 7, vertical: 6),
//                                               decoration: BoxDecoration(
//                                                 color: greyF4F5,
//                                                 borderRadius: BorderRadius.circular(16),
//                                               ),
//                                               child: Text_Widget(
//                                                 text: 'Sale ${saleType=="Sale"?quantity:0}',
//                                                 fontSize: font11,
//                                                 color: Colors.black,
//                                               ),
//                                             ),
//                                             sizedBoxWT5,
//                                             Container(
//                                               padding: const EdgeInsets.symmetric(
//                                                   horizontal: 7, vertical: 6),
//                                               decoration: BoxDecoration(
//                                                 color: greyF4F5,
//                                                 borderRadius: BorderRadius.circular(16),
//                                               ),
//                                               child: Text_Widget(
//                                                 text: 'Facility ${saleType!="Sale"?quantity:0}',
//                                                 fontSize: font11,
//                                                 color: Colors.black,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ],
//                                     ),
//                                     sizedBoxHT20,
//                                     Row(
//                                       mainAxisAlignment:
//                                       MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         SizedBox(
//                                           width: width / 3.5,
//                                           child: Consumer<MainProvider>(
//                                               builder: (context, value, child) {
//                                                 return Row(
//                                                   mainAxisAlignment:
//                                                   MainAxisAlignment.start,
//                                                   children: [
//                                                     const Icon(
//                                                       CupertinoIcons.tag,
//                                                       size: 24,
//                                                       color: black0000,
//                                                     ),
//                                                     sizedBoxWT12,
//                                                     Text_Widget(
//                                                       text: item.plans,
//                                                       fontSize: font16,
//                                                       fontweight: wt600,
//                                                     ),
//                                                   ],
//                                                 );
//                                               }),
//                                         ),
//                                         SizedBox(
//                                           width: width / 3.4,
//                                           child: Row(
//                                             mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Consumer2<SalesExecutiveProvider,SalesManProvider>(
//                                                   builder: (context56, value,salesManPro, child) {
//                                                     return InkWell(
//                                                       onTap: (){
//                                                         // SalesExecutiveProvider salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
//                                                         salesManPro.decrementExtraAccessoriesSale(context,item);
//                                                         // salesExPro.decrementProductQuantity(item);
//                                                       },
//                                                       child: const CircleAvatar(
//                                                         radius: 15,
//                                                         backgroundColor: blueF3FF,
//                                                         child: Icon(
//                                                           CupertinoIcons.minus,
//                                                           color: blue3F9D,
//                                                           size: 18,
//                                                         ),
//                                                       ),
//                                                     );
//                                                   }),
//                                               Text_Widget(
//                                                 text: item.salesCount.toString(),
//                                                 fontSize: font22,
//                                                 fontweight: wt500,
//                                               ),
//                                               Consumer2<SalesExecutiveProvider,SalesManProvider>(
//                                                   builder: (context56, value,salesManPro, child) {
//                                                     return InkWell(
//                                                       onTap: salesManPro.isIncrementing
//                                                           ? null
//                                                           :() async {
//
//                                                         // print("jdnfndsufnus  :${value.isShowingQRDialog}");
//                                                         // salesManPro.incrementExtraAccessoriesSale(context,item,value);
//                                                         // value.startQRScanningProcess(salesManPro.getSelectedExtraAgreementItems());
//                                                         // Future.delayed(const Duration(milliseconds: 80), () {
//                                                         //   value.showQRDialog(context,salesManPro.getSelectedExtraAgreementItems()).then((_) {
//                                                         //   });
//                                                         // });
//                                                         await salesManPro.incrementExtraAccessoriesSale(
//                                                           context,
//                                                           item,
//                                                           value,
//                                                         );
//
//                                                       },
//                                                       child: const CircleAvatar(
//                                                         radius: 15,
//                                                         backgroundColor: blueF3FF,
//                                                         child: Icon(
//                                                           CupertinoIcons.plus,
//                                                           color: blue3F9D,
//                                                           size: 18,
//                                                         ),
//                                                       ),
//                                                     );
//                                                   }),
//                                             ],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     sizedBoxHT20,
//                                      Divider(
//                                       color: Colors.grey.shade400,
//                                       thickness: 0.8,
//                                     ),
//                                     Consumer2<SalesExecutiveProvider,SalesManProvider>(
//                                         builder: (context58, value1,salesmanPro, child) {
//                                           return Row(
//                                             mainAxisAlignment: MainAxisAlignment.end,
//                                             children: <Widget>[
//                                             Transform.scale(
//                                               scale: 1.3,
//                                               child: Radio<String>(
//                                                 value: 'Sale',
//                                                 activeColor: blue3F9D,
//                                                 groupValue: item.plans,
//                                                 onChanged:(String? value){
//                                                   salesmanPro.setExtraAccessoriesPaymentPlans(item.productName,value!);
//                                                 },
//                                               ),
//                                             ),
//                                             Text_Widget(
//                                               text: 'Sale',
//                                               fontSize: font14,
//                                               fontweight: wt600,
//                                             ),
//                                             Transform.scale(
//                                               scale: 1.3,
//                                               child: Radio<String>(
//                                                 value: 'Facility',
//                                                 activeColor: blue3F9D,
//                                                 groupValue: item.plans,
//                                                 onChanged:(String? value){
//                                                   salesmanPro.setExtraAccessoriesPaymentPlans(item.productName,value!);
//                                                 },
//                                               ),
//                                             ),
//                                             Text_Widget(
//                                               text: 'Facility',
//                                               fontSize: font14,
//                                               fontweight: wt600,
//                                             ),
//
//
//                                             ],
//                                           );
//                                         }),
//                                      const Divider(
//                                        color: grey9B9B,
//                                        thickness: 0.85,
//                                      ),
//                                     Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Text_Widget(
//                                           text: 'Total Price',
//                                           fontSize: font14,
//                                           fontweight: wt600,
//                                         ),
//                                         Text_Widget(
//                                           // text: '${toStringAsFixed(2)} AED',
//                                           text: item.plans=="Sale"?
//                                           '${(item.salesCount*item.price).toStringAsFixed(2)} AED':'0 AED',
//                                           fontSize: font16,
//                                           fontweight: wt600,
//                                           color: blue3F9D,
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//
//                           });
//                     }
//                 ),
//
//                 const SizedBox.shrink(),
//
//                 PrimaryButton_Widget(
//                   text: 'Add Products +',
//                   backgroundColor: blueF3FF,
//                   textColor: blue3F9D,
//                   width: width / 1.1,
//                   fontweight: wt400,
//                   onPressed: () {
//                     showDialog(
//                       barrierDismissible: false,
//                         context: context,
//                         builder: (BuildContext context58) {
//                           return Dialog(
//                               insetPadding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20.0),
//                               ),
//                               child: const AdminShowAddOtherProductDialogeForAddAccessories());
//                         });
//                   },
//                 ),
//
//                 sizedBoxHT10,
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
//                   decoration: BoxDecoration(
//                     color: whiteFFFF,
//                     borderRadius: BorderRadius.circular(24),
//                   ),
//                   child: Column(
//                     children: [
//                       sizedBoxHT5,
//                       Row(
//                         children: [
//                           Text_Widget(
//                             text: 'Summary',
//                             fontSize: font14,
//                             fontweight: wt500,
//                           ),
//                         ],
//                       ),
//                       sizedBoxHT10,
//                       Consumer<SalesManProvider>(
//                           builder: (context23,salesManPro,child) {
//                             return Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text_Widget(
//                                   text: 'Five Gallon - Deposit (${salesManPro.extraFiveGallonDepositQty})',
//                                   fontSize: font13,
//                                 ),
//                                 Text_Widget(
//                                   text: '${salesManPro.extraFiveGallonTotalPrice} AED',
//                                   fontSize: font14,
//                                 )
//                               ],
//                             );
//                           }
//                       ),
//                       sizedBoxHT5,
//                       Consumer<SalesManProvider>(
//                           builder: (context23,salesManPro,child) {
//                             return Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text_Widget(
//                                   text: 'Five Gallon - Facility (${salesManPro.extraFiveGallonFacilityQty})',
//                                   fontSize: font13,
//                                 ),
//                                 Text_Widget(
//                                   text: '0 AED',
//                                   fontSize: font14,
//                                 )
//                               ],
//                             );
//                           }
//                       ),
//                       sizedBoxHT5,
//                       Consumer<SalesManProvider>(
//                           builder: (context33,salesManPro,child) {
//                             return ListView.builder(
//                                 itemCount:salesManPro.getSelectedExtraAgreementItems().length,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 shrinkWrap: true,
//                                 itemBuilder: (BuildContext context5,int index){
//                                   var item=salesManPro.getSelectedExtraAgreementItems()[index];
//                                   return  Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Expanded(
//                                         child: Text_Widget(
//                                           text: '${item.productName} - ${item.plans}(${item.salesCount})',
//                                           fontSize: font13,
//                                         ),
//                                       ),
//                                       Text_Widget(
//                                         text: '${item.plans=="Sale"?item.price*item.salesCount:0} AED',
//                                         fontSize: font14,
//                                       )
//                                     ],
//                                   );
//
//                                 });
//                           }
//                       ),
//
//                       sizedBoxHT5,
//                       const Divider(
//                         color: grey9B9B,
//                         thickness: 0.45,
//                       ),
//                       sizedBoxHT3,
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text_Widget(
//                             text: 'Total ',
//                             fontSize: font14,
//                             fontweight: wt600,
//                           ),
//
//                           Consumer2<SalesExecutiveProvider, SalesManProvider>(
//                             builder: (context, salesEx, salesManPro, child) {
//                               return Text_Widget(
//                                 text: '${salesManPro.extraAgreementGrandTotal.toStringAsFixed(2)} AED',  // Format to 2 decimal places
//                                 fontSize: font16,
//                                 fontweight: wt600,
//                                 );
//                             },
//                           )
//
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 SizedBox(
//                   height: height*.08,
//                 ),
//               ],
//             ),
//           );
//         });
//   }
// }
