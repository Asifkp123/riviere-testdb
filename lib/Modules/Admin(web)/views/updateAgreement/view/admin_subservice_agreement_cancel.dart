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
// class AdminSubserviceAgreementCancel extends StatelessWidget {
//   CustomerDetailsModel customerData;
//   AdminSubserviceAgreementCancel({super.key,required this.customerData});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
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
//                                     child: Text_Widget(
//                                       text: customerData.classification,
//                                       fontSize: font10,
//                                       color: blue3F9D,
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
//                       text: 'Cancel',
//                       fontSize: font15,
//                       fontweight: wt500,
//                       color: blue3F9D,
//                     )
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
//                                     salesmanPro.decrementFiveGallonCancelTotalAmount();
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
//                                   text: salesmanPro.canceltFiveGallonDepositQty.toString(),
//                                   fontSize: font22,
//                                   fontweight: wt500,
//                                 );
//                               }),
//                           Consumer<SalesManProvider>(
//                               builder: (context56, salesmanPro, child) {
//                                 return InkWell(
//                                   onTap: () {
//                                     // int currentDeposit = customerData.fiveGallonBottle.deposit;
//                                     salesmanPro.incrementFiveGallonCancelTotalAmount(customerData);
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
//                                     salesmanPro.decrementFiveGallonCancelTotalAmountFacility();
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
//                                   text: salesmanPro.canceltFiveGallonFacilityQty.toString(),
//                                   fontSize: font22,
//                                   fontweight: wt500,
//                                 );
//                               }),
//                           Consumer<SalesManProvider>(
//                               builder: (context56, salesmanPro, child) {
//                                 return InkWell(
//                                   onTap: () {
//                                     // int currentDeposit = customerData.fiveGallonBottle.facility;
//                                     salesmanPro.incrementFiveGallonCancelTotalAmountFacility(customerData);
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
//                           text: '${salesmanPro.cancelFiveGallonTotalAmount} AED',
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
//               builder: (context35,salesManPro,child) {
//                 return ListView.builder(
//                     shrinkWrap: true,
//                     physics: const NeverScrollableScrollPhysics(),
//                     itemCount: salesManPro.cancelAccessoriesList.length,
//                     itemBuilder: (context,index){
//                       var item=salesManPro.cancelAccessoriesList[index];
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 12.0),
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
//                           decoration: BoxDecoration(
//                             color: whiteFFFF,
//                             borderRadius: BorderRadius.circular(24),
//                           ),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               sizedBoxHT10,
//                               Row(
//                                 children: [
//                                   Text_Widget(
//                                     text: item.itemName,
//                                     fontSize: font15,
//                                     fontweight: wt500,
//                                     color: blue3F9D,
//                                   )
//                                 ],
//                               ),
//                               sizedBoxHT20,
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   SizedBox(
//                                     width: width / 3.7,
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         const Icon(
//                                           CupertinoIcons.tag,
//                                           size: 22,
//                                           color: black0000,
//                                         ),
//                                         Text_Widget(
//                                           text: item.plans,
//                                           fontSize: font14,
//                                           fontweight: wt600,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: width / 3.4,
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Consumer<SalesManProvider>(
//                                             builder: (context56, salesmanPro, child) {
//                                               return InkWell(
//                                                 onTap: (){
//                                                   salesmanPro.decrementItemCancelAmount(index,customerData);
//                                                 },
//                                                 child: const CircleAvatar(
//                                                   radius: 15,
//                                                   backgroundColor: blueF3FF,
//                                                   child: Icon(
//                                                     CupertinoIcons.minus,
//                                                     color: blue3F9D,
//                                                     size: 18,
//                                                   ),
//                                                 ),
//                                               );
//                                             }),
//                                         Text_Widget(
//                                           text: item.cancelQty.toString(),
//                                           fontSize: font22,
//                                           fontweight: wt500,
//                                         ),
//                                         Consumer<SalesManProvider>(
//                                             builder: (context56, salesmanPro, child) {
//                                               return InkWell(
//                                                 onTap: () {
//                                                   salesmanPro.incrementItemCancelAmount(index,customerData);
//                                                 },
//                                                 child: const CircleAvatar(
//                                                   radius: 15,
//                                                   backgroundColor: blueF3FF,
//                                                   child: Icon(
//                                                     CupertinoIcons.plus,
//                                                     color: blue3F9D,
//                                                     size: 18,
//                                                   ),
//                                                 ),
//                                               );
//                                             }),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               sizedBoxHT20,
//                                Divider(
//                                 color: Colors.grey.shade400,
//                                 thickness: 0.8,
//                               ),
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text_Widget(
//                                     text: 'Total Amount',
//                                     fontSize: font14,
//                                     fontweight: wt600,
//                                   ),
//                                   Consumer<SalesManProvider>(
//                                     builder: (context57, salesmanPro, child) {
//                                       return Text_Widget(
//                                         text: '${item.totalAmount} AED',
//                                         fontSize: font16,
//                                         fontweight: wt600,
//                                         color: blue3F9D,
//                                       );
//                                     },
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     }
//                 );
//               }
//           ),
//           sizedBoxHT10,
//           Consumer<SalesManProvider>(
//               builder: (context2,salesmanPro,child) {
//                 return Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
//                   decoration: BoxDecoration(
//                     color: whiteFFFF,
//                     borderRadius: BorderRadius.circular(24),
//                   ),
//                   child: Column(
//                     children: [
//                       sizedBoxHT12,
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text_Widget(
//                             text: 'Lost Amount Given ?',
//                             fontSize: font14,
//                             fontweight: wt500,
//                           ),
//                           InkWell(
//                             onTap: (){
//                               salesmanPro.updateLostIsExpanded(!salesmanPro.lostIsExpanded);
//                             },
//                             child: Container(
//                               height: 25,
//                               width: 25,
//                               decoration: BoxDecoration(
//                                 color: salesmanPro.lostIsExpanded==true?blueF3FF:whiteFFFF, // Background color for the dropdown button
//                                 borderRadius: BorderRadius.circular(4), // Rounded corners
//                                 border: Border.all(
//                                   color: greyC6C6, // Border color
//                                   width: 1.0, // Border width
//                                 ),
//                               ),
//                               child:  Center(
//                                 child: Icon(
//                                   salesmanPro.lostIsExpanded==true?
//                                   Icons.keyboard_arrow_up:Icons.keyboard_arrow_down, // Down arrow icon
//                                   size: 16,
//                                   color: salesmanPro.lostIsExpanded==true?blue3F9D:grey5454, // Icon color
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       if(salesmanPro.lostIsExpanded==true)
//                         Padding(
//                           padding: const EdgeInsets.only(top: 8.0),
//                           child: Row(
//                             children: [
//                               Consumer<SalesManProvider>(
//                                   builder: (context45, salesmanPro, child) {
//                                     return Row(
//                                       children: [
//                                         Transform.scale(
//                                           scale: 1.3,
//                                           child: Radio<String>(
//                                             value: 'Yes',
//                                             activeColor: blue3F9D,
//                                             groupValue: salesmanPro.lostAmountGiven,
//                                             onChanged: (String? value) {
//                                               if (value != null) {
//                                                 salesmanPro.updateLostAmountGiven(value);
//                                               }
//                                             },
//                                           ),
//                                         ),
//                                         Text_Widget(
//                                           text: 'Yes',
//                                           fontSize: font14,
//                                           fontweight: wt600,
//                                         ),
//
//                                         sizedBoxWT12,
//
//                                         Transform.scale(
//                                           scale: 1.3,
//                                           child: Radio<String>(
//                                             value: 'No',
//                                             activeColor: blue3F9D,
//                                             groupValue: salesmanPro.lostAmountGiven,
//                                             onChanged: (String? value) {
//                                               if (value != null) {
//                                                 salesmanPro.updateLostAmountGiven(value);
//                                               }
//                                             },
//                                           ),
//                                         ),
//                                         Text_Widget(
//                                           text: 'No',
//                                           fontSize: font14,
//                                           fontweight: wt600,
//                                         ),
//                                       ],
//                                     );
//                                   }),
//                             ],
//                           ),
//                         ),
//                       sizedBoxHT12,
//                        Divider(
//                         color: grey9B9B,
//                         thickness: 0.45,
//                       ),
//                       sizedBoxHT12,
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text_Widget(
//                             text: 'Amount To Give ?',
//                             fontSize: font14,
//                             fontweight: wt500,
//                           ),
//                           InkWell(
//                             onTap: (){
//                               salesmanPro.updateCancelIsExpanded(!salesmanPro.cancelIsExpanded);
//                             },
//                             child: Container(
//                               height: 25,
//                               width: 25,
//                               decoration: BoxDecoration(
//                                 color: salesmanPro.cancelIsExpanded==true?blueF3FF:whiteFFFF, // Background color for the dropdown button
//                                 borderRadius: BorderRadius.circular(4), // Rounded corners
//                                 border: Border.all(
//                                   color: greyC6C6, // Border color
//                                   width: 1.0, // Border width
//                                 ),
//                               ),
//                               child:  Center(
//                                 child: Icon(
//                                   salesmanPro.cancelIsExpanded==true?
//                                   Icons.keyboard_arrow_up:Icons.keyboard_arrow_down, // Down arrow icon
//                                   size: 16,
//                                   color: salesmanPro.cancelIsExpanded==true?blue3F9D:grey5454, // Icon color
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       if(salesmanPro.cancelIsExpanded==true)
//                         Padding(
//                           padding: const EdgeInsets.only(top: 8.0),
//                           child: Row(
//                             children: [
//                               Consumer<SalesManProvider>(
//                                   builder: (context45, salesmanPro, child) {
//                                     return Row(
//                                       children: [
//                                         Transform.scale(
//                                           scale: 1.3,
//                                           child: Radio<String>(
//                                             value: 'Yes',
//                                             activeColor: blue3F9D,
//                                             groupValue: salesmanPro.amountToGive,
//                                             onChanged: (String? value) {
//                                               if (value != null) {
//                                                 salesmanPro.updateAmountToGive(value);
//                                               }
//                                             },
//                                           ),
//                                         ),
//                                         Text_Widget(
//                                           text: 'Yes',
//                                           fontSize: font14,
//                                           fontweight: wt600,
//                                         ),
//
//                                         sizedBoxWT12,
//
//                                         Transform.scale(
//                                           scale: 1.3,
//                                           child: Radio<String>(
//                                             value: 'No',
//                                             activeColor: blue3F9D,
//                                             groupValue: salesmanPro.amountToGive,
//                                             onChanged: (String? value) {
//                                               if (value != null) {
//                                                 salesmanPro.updateAmountToGive(value);
//                                               }
//                                             },
//                                           ),
//                                         ),
//                                         Text_Widget(
//                                           text: 'No',
//                                           fontSize: font14,
//                                           fontweight: wt600,
//                                         ),
//                                       ],
//                                     );
//                                   }),
//                             ],
//                           ),
//                         ),
//                       sizedBoxHT12,
//                        Divider(
//                         color: grey9B9B,
//                         thickness: 0.45,
//                       ),
//                       sizedBoxHT12,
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
//                                   text: 'Five Gallon - Deposit (${salesManPro.canceltFiveGallonDepositQty})',
//                                   fontSize: font13,
//                                 ),
//                                 Text_Widget(
//                                   text: '${salesManPro.canceltFiveGallonDepositQty*25} AED',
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
//                                   text: 'Five Gallon - Facility (${salesManPro.canceltFiveGallonFacilityQty})',
//                                   fontSize: font13,
//                                 ),
//                                 Text_Widget(
//                                   text: '${salesManPro.canceltFiveGallonFacilityQty*25} AED',
//                                   fontSize: font14,
//                                 )
//                               ],
//                             );
//                           }
//                       ),
//                       sizedBoxHT5,
//
//                       Consumer<SalesManProvider>(
//                           builder: (context33,salesManPro,child) {
//                             return ListView.builder(
//                                 itemCount:salesManPro.cancelAccessoriesList.length,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 shrinkWrap: true,
//                                 itemBuilder: (BuildContext context5,int index){
//                                   var item=salesManPro.cancelAccessoriesList[index];
//                                   if(item.cancelQty!=0){
//                                     return  Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Expanded(
//                                           child: Text_Widget(
//                                             text: '${item.itemName} - ${item.plans}(${item.cancelQty})',
//                                             fontSize: font13,
//                                           ),
//                                         ),
//                                         Text_Widget(
//                                           text: '${item.totalAmount} AED',
//                                           fontSize: font14,
//                                         )
//                                       ],
//                                     );
//                                   }else {
//                                     return const SizedBox();
//                                   }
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
//                             text: 'Total Amount',
//                             fontSize: font14,
//                             fontweight: wt600,
//                           ),
//                           Consumer<SalesManProvider>(
//                             builder: (context57, salesmanPro, child) {
//                               return Text_Widget(
//                                 text: '${salesmanPro.cancelGrandTotal} AED',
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
//                 );
//               }
//           ),
//           SizedBox(
//             height: height*.06,
//           ),
//         ],
//       ),
//     );
//   }
// }
