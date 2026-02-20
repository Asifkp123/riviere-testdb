//
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
// import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
//
//
// class AdminSubServiceAgreementReturn extends StatelessWidget {
//   CustomerDetailsModel customerData;
//   final String fromShiftLocation;
//
//   AdminSubServiceAgreementReturn({
//     super.key,
//     required this.customerData,
//     required this.fromShiftLocation,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return SingleChildScrollView(
//       child: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
//             decoration: BoxDecoration(
//               color: whiteFFFF,
//               borderRadius: BorderRadius.circular(24),
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 4),
//                           decoration: BoxDecoration(
//                             color: blueF3FF,
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                           child: Row(
//                             children: [
//                               const Padding(
//                                 padding: EdgeInsets.symmetric(vertical: 3),
//                                 child: Icon(
//                                   CupertinoIcons.person,
//                                   color: blue3F9D,
//                                   size: 12,
//                                 ),
//                               ),
//                               Padding(
//                                 padding: const EdgeInsets.only(
//                                     top: 3, bottom: 3, left: 5),
//                                 child: Text_Widget(
//                                   text: customerData.classification,
//                                   fontSize: font10,
//                                   color: blue3F9D,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 6),
//                           decoration: BoxDecoration(
//                             color: greyF4F5,
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                           child: Text_Widget(
//                             text: 'Deposit ${customerData.fiveGallonBottle.deposit}',
//                             fontSize: font12,
//                             color: Colors.black,
//                           ),
//                         ),
//                         sizedBoxWT8,
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 10, vertical: 6),
//                           decoration: BoxDecoration(
//                             color: greyF4F5,
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                           child: Text_Widget(
//                             text: 'Facility ${customerData.fiveGallonBottle.facility+customerData.approvedFocBottles}',
//                             fontSize: font12,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 sizedBoxHT10,
//                 Row(
//                   children: [
//                     Text_Widget(
//                       text: 'Return',
//                       fontSize: font15,
//                       fontweight: wt500,
//                       color: blue3F9D,
//                     )
//                   ],
//                 ),
//
//                 if (fromShiftLocation == "Admin")
//                    Row(
//                       children: [
//                         Checkbox(
//                           value: true,
//                           // Optional: define colors if needed
//                           activeColor: blue3F9D,
//                           onChanged: (bool? value) {
//                             // No action needed; it stays checked
//                           },
//                         ),
//                         Text_Widget(
//                            text: 'Stock Return ',
//                            fontSize: font14,
//                            fontweight: wt600,
//                         ),
//                       ],
//                     )
//
//                 else if (fromShiftLocation != "Admin")
//                   Consumer<SalesManProvider>(
//                     builder: (context, salesManPro, _) {
//                       return Row(
//                         children: [
//                           Checkbox(
//                             value: salesManPro.returnBottleIsStockReturn,
//                             activeColor: blue3F9D,
//                             onChanged: (bool? value) {
//                               if (value != null) {
//                                 salesManPro.toggleReturnBottleIsStockReturn(value);
//                               }
//                             },
//                           ),
//                           Text_Widget(
//                              text: 'Stock Return',
//                              fontSize: font14,
//                              fontweight: wt600,
//                           ),
//                         ],
//                       );
//                     },
//                   ),
//
//                 sizedBoxHT20,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     SizedBox(
//                       width: width / 3.7,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           const Icon(
//                             CupertinoIcons.tag,
//                             size: 22,
//                             color: black0000,
//                           ),
//                           Text_Widget(
//                             text: 'Deposit',
//                             fontSize: font14,
//                             fontweight: wt600,
//                           ),
//                         ],
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 3.4,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Consumer<SalesManProvider>(
//                               builder: (context56, salesmanPro, child) {
//                                 return InkWell(
//                                   onTap: (){
//                                     salesmanPro.decrementFiveGallonReturnDeposit();
//                                   },
//                                   child: const CircleAvatar(
//                                     radius: 15,
//                                     backgroundColor: blueF3FF,
//                                     child: Icon(
//                                       CupertinoIcons.minus,
//                                       color: blue3F9D,
//                                       size: 18,
//                                     ),
//                                   ),
//                                 );
//                               }),
//                           Consumer<SalesManProvider>(
//                               builder: (context, salesmanPro, child) {
//                                 return Text_Widget(
//                                   text: salesmanPro.returnFiveGallonDepositQty.toString(),
//                                   fontSize: font22,
//                                   fontweight: wt500,
//                                 );
//                               }),
//                           Consumer<SalesManProvider>(
//                               builder: (context56, salesmanPro, child) {
//                                 return InkWell(
//                                   onTap: () {
//                                     // int currentDeposit = customerData.fiveGallonBottle.deposit;
//
//                                     salesmanPro.incrementFiveGallonReturnDeposit(customerData);
//                                   },
//                                   child: const CircleAvatar(
//                                     radius: 15,
//                                     backgroundColor: blueF3FF,
//                                     child: Icon(
//                                       CupertinoIcons.plus,
//                                       color: blue3F9D,
//                                       size: 18,
//                                     ),
//                                   ),
//                                 );
//                               }),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 sizedBoxHT20,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     SizedBox(
//                       width: width / 3.7,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           const Icon(
//                             CupertinoIcons.tag,
//                             size: 22,
//                             color: black0000,
//                           ),
//                           Text_Widget(
//                             text: 'Facility',
//                             fontSize: font14,
//                             fontweight: wt600,
//                           ),
//                         ],
//                       ),
//                     ),
//                     SizedBox(
//                       width: width / 3.4,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Consumer<SalesManProvider>(
//                               builder: (context56, salesmanPro, child) {
//                                 return InkWell(
//                                   onTap: (){
//                                     salesmanPro.decrementFiveGallonReturnFacility();
//                                   },
//                                   child: const CircleAvatar(
//                                     radius: 15,
//                                     backgroundColor: blueF3FF,
//                                     child: Icon(
//                                       CupertinoIcons.minus,
//                                       color: blue3F9D,
//                                       size: 18,
//                                     ),
//                                   ),
//                                 );
//                               }),
//                           Consumer<SalesManProvider>(
//                               builder: (context52, salesmanPro, child) {
//                                 return Text_Widget(
//                                   text: salesmanPro.returnFiveGallonFacilityQty.toString(),
//                                   fontSize: font22,
//                                   fontweight: wt500,
//                                 );
//                               }),
//                           Consumer<SalesManProvider>(
//                               builder: (context56, salesmanPro, child) {
//                                 return InkWell(
//                                   onTap: () {
//                                     // int currentDeposit = customerData.fiveGallonBottle.facility;
//                                     salesmanPro.incrementFiveGallonReturnFacility(customerData);
//                                   },
//                                   child: const CircleAvatar(
//                                     radius: 15,
//                                     backgroundColor: blueF3FF,
//                                     child: Icon(
//                                       CupertinoIcons.plus,
//                                       color: blue3F9D,
//                                       size: 18,
//                                     ),
//                                   ),
//                                 );
//                               }),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 sizedBoxHT20,
//                 const Divider(
//                   color: grey9B9B,
//                   thickness: 0.45,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text_Widget(
//                       text: 'Total Amount',
//                       fontSize: font14,
//                       fontweight: wt600,
//                     ),
//                     Consumer<SalesManProvider>(
//                       builder: (context57, salesmanPro, child) {
//                         return Text_Widget(
//                           text: '${salesmanPro.returnFiveGallonTotalAmount} AED',
//                           fontSize: font16,
//                           fontweight: wt600,
//                           color: blue3F9D,
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           sizedBoxHT15,
//           Consumer<SalesManProvider>(
//             builder: (context35,salesManPro,child) {
//               return ListView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: salesManPro.returnAccessoriesList.length,
//                   itemBuilder: (context,index){
//                     var item=salesManPro.returnAccessoriesList[index];
//                     return Padding(
//                       padding: const EdgeInsets.only(bottom: 12.0),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
//                         decoration: BoxDecoration(
//                           color: whiteFFFF,
//                           borderRadius: BorderRadius.circular(24),
//                         ),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             sizedBoxHT10,
//                             Row(
//                               children: [
//                                 Text_Widget(
//                                   text: item.itemName,
//                                   fontSize: font15,
//                                   fontweight: wt500,
//                                   color: blue3F9D,
//                                 )
//                               ],
//                             ),
//                             sizedBoxHT20,
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 SizedBox(
//                                   width: width / 3.7,
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       const Icon(
//                                         CupertinoIcons.tag,
//                                         size: 22,
//                                         color: black0000,
//                                       ),
//                                       Text_Widget(
//                                         text: item.plans,
//                                         fontSize: font14,
//                                         fontweight: wt600,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 SizedBox(
//                                   width: width / 3.4,
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Consumer<SalesManProvider>(
//                                           builder: (context56, salesmanPro, child) {
//                                             return InkWell(
//                                               onTap: (){
//                                                 salesmanPro.decrementItemReturnAmount(index,customerData);
//                                               },
//                                               child: const CircleAvatar(
//                                                 radius: 15,
//                                                 backgroundColor: blueF3FF,
//                                                 child: Icon(
//                                                   CupertinoIcons.minus,
//                                                   color: blue3F9D,
//                                                   size: 18,
//                                                 ),
//                                               ),
//                                             );
//                                           }),
//                                       Text_Widget(
//                                         text: item.returnQty.toString(),
//                                         fontSize: font22,
//                                         fontweight: wt500,
//                                       ),
//                                       Consumer<SalesManProvider>(
//                                           builder: (context56, salesmanPro, child) {
//                                             return InkWell(
//                                               onTap: () {
//                                                 salesmanPro.incrementItemReturnAmount(index,customerData);
//                                               },
//                                               child: const CircleAvatar(
//                                                 radius: 15,
//                                                 backgroundColor: blueF3FF,
//                                                 child: Icon(
//                                                   CupertinoIcons.plus,
//                                                   color: blue3F9D,
//                                                   size: 18,
//                                                 ),
//                                               ),
//                                             );
//                                           }),
//                                     ],
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             sizedBoxHT20,
//                              Divider(
//                               color: Colors.grey.shade400,
//                               thickness: 0.8,
//                             ),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text_Widget(
//                                   text: 'Total Amount',
//                                   fontSize: font14,
//                                   fontweight: wt600,
//                                 ),
//                                 Consumer<SalesManProvider>(
//                                   builder: (context57, salesmanPro, child) {
//                                     return Text_Widget(
//                                       text: '${item.totalAmount} AED',
//                                       fontSize: font16,
//                                       fontweight: wt600,
//                                       color: blue3F9D,
//                                     );
//                                   },
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }
//               );
//             }
//           ),
//           sizedBoxHT10,
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
//             decoration: BoxDecoration(
//               color: whiteFFFF,
//               borderRadius: BorderRadius.circular(24),
//             ),
//             child: Column(
//               children: [
//                 sizedBoxHT5,
//                 Row(
//                   children: [
//                     Text_Widget(
//                       text: 'Summary',
//                       fontSize: font14,
//                       fontweight: wt500,
//                     ),
//                   ],
//                 ),
//                 sizedBoxHT10,
//                 Consumer<SalesManProvider>(
//                     builder: (context23,salesManPro,child) {
//                       return Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text_Widget(
//                             text: 'Five Gallon - Deposit (${salesManPro.returnFiveGallonDepositQty})',
//                             fontSize: font13,
//                           ),
//                           Text_Widget(
//                             text: '${salesManPro.returnFiveGallonTotalAmount} AED',
//                             fontSize: font14,
//                           )
//                         ],
//                       );
//                     }
//                 ),
//                 sizedBoxHT5,
//                 Consumer<SalesManProvider>(
//                     builder: (context23,salesManPro,child) {
//                       return Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text_Widget(
//                             text: 'Five Gallon - Facility (${salesManPro.returnFiveGallonFacilityQty})',
//                             fontSize: font13,
//                           ),
//                           Text_Widget(
//                             text: '0 AED',
//                             fontSize: font14,
//                           )
//                         ],
//                       );
//                     }
//                 ),
//                 sizedBoxHT5,
//
//                 Consumer<SalesManProvider>(
//                     builder: (context33,salesManPro,child) {
//                       return ListView.builder(
//                           itemCount:salesManPro.returnAccessoriesList.length,
//                           physics: const NeverScrollableScrollPhysics(),
//                           shrinkWrap: true,
//                           itemBuilder: (BuildContext context5,int index){
//                             var item=salesManPro.returnAccessoriesList[index];
//                             if(item.returnQty!=0){
//                               return  Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Expanded(
//                                     child: Text_Widget(
//                                       text: '${item.itemName} - ${item.plans}(${item.returnQty})',
//                                       fontSize: font13,
//                                     ),
//                                   ),
//                                   Text_Widget(
//                                     text: '${item.totalAmount} AED',
//                                     fontSize: font14,
//                                   )
//                                 ],
//                               );
//                             }else {
//                               return const SizedBox();
//                             }
//
//                           });
//                     }
//                 ),
//
//                 sizedBoxHT5,
//                 const Divider(
//                   color: grey9B9B,
//                   thickness: 0.45,
//                 ),
//                 sizedBoxHT3,
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text_Widget(
//                       text: 'Total Amount',
//                       fontSize: font14,
//                       fontweight: wt600,
//                     ),
//                     Consumer<SalesManProvider>(
//                       builder: (context57, salesmanPro, child) {
//                         return Text_Widget(
//                           text: '${salesmanPro.returnGrandTotal} AED',
//                           fontSize: font16,
//                           fontweight: wt600,
//                           color: blue3F9D,
//                         );
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(
//             height: height*.06,
//           ),
//         ],
//       ),
//     );
//   }
// }
