// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
// import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
//
// class AdminSubserviceAgreementCancel extends StatelessWidget {
//   final CustomerDetailsModel customerData;
//   const AdminSubserviceAgreementCancel({super.key, required this.customerData});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Consumer<AdminProvider>(
//       builder: (context, adminPro, child) {
//         return SingleChildScrollView(
//           child: Column(
//             children: [
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
//                 decoration: BoxDecoration(
//                   color: whiteFFFF,
//                   borderRadius: BorderRadius.circular(24),
//                 ),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 4),
//                               decoration: BoxDecoration(
//                                 color: blueF3FF,
//                                 borderRadius: BorderRadius.circular(16),
//                               ),
//                               child: Row(
//                                 children: [
//                                   const Padding(
//                                     padding: EdgeInsets.symmetric(vertical: 3),
//                                     child: Icon(
//                                       CupertinoIcons.person,
//                                       color: blue3F9D,
//                                       size: 12,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(
//                                         top: 3, bottom: 3, left: 5),
//                                     child: Text_Widget(
//                                       text: customerData.classification,
//                                       fontSize: font10,
//                                       color: blue3F9D,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                         Row(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 10, vertical: 6),
//                               decoration: BoxDecoration(
//                                 color: greyF4F5,
//                                 borderRadius: BorderRadius.circular(16),
//                               ),
//                               child: Text_Widget(
//                                 text: 'Deposit ${customerData.fiveGallonBottle.deposit}',
//                                 fontSize: font12,
//                                 color: Colors.black,
//                               ),
//                             ),
//                             sizedBoxWT8,
//                             Container(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 10, vertical: 6),
//                               decoration: BoxDecoration(
//                                 color: greyF4F5,
//                                 borderRadius: BorderRadius.circular(16),
//                               ),
//                               child: Text_Widget(
//                                 text: 'Facility ${customerData.fiveGallonBottle.facility + (customerData.approvedFocBottles ?? 0)}',
//                                 fontSize: font12,
//                                 color: Colors.black,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     sizedBoxHT10,
//                     Row(
//                       children: [
//                         Text_Widget(
//                           text: 'Cancel',
//                           fontSize: font15,
//                           fontweight: wt500,
//                           color: blue3F9D,
//                         )
//                       ],
//                     ),
//                     sizedBoxHT20,
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         SizedBox(
//                           width: width / 3.7,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               const Icon(
//                                 CupertinoIcons.tag,
//                                 size: 22,
//                                 color: black0000,
//                               ),
//                               Text_Widget(
//                                 text: 'Bottles',
//                                 fontSize: font14,
//                                 fontweight: wt600,
//                               ),
//                             ],
//                           ),
//                         ),
//                         SizedBox(
//                           width: width / 3.4,
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               InkWell(
//                                 onTap: () {
//                                   adminPro.decrementCancelFiveGallonAd(customerData);
//                                 },
//                                 child: const CircleAvatar(
//                                   radius: 15,
//                                   backgroundColor: blueF3FF,
//                                   child: Icon(
//                                     CupertinoIcons.minus,
//                                     color: blue3F9D,
//                                     size: 18,
//                                   ),
//                                 ),
//                               ),
//                               Text_Widget(
//                                 text: adminPro.fiveGallonCancelQuantityAd.toString(),
//                                 fontSize: font22,
//                                 fontweight: wt500,
//                               ),
//                               InkWell(
//                                 onTap: () {
//                                   adminPro.incrementCancelFiveGallonAd(customerData);
//                                 },
//                                 child: const CircleAvatar(
//                                   radius: 15,
//                                   backgroundColor: blueF3FF,
//                                   child: Icon(
//                                     CupertinoIcons.plus,
//                                     color: blue3F9D,
//                                     size: 18,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     sizedBoxHT20,
//                     const Divider(
//                       color: grey9B9B,
//                       thickness: 0.45,
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text_Widget(
//                           text: 'Total Amount',
//                           fontSize: font14,
//                           fontweight: wt600,
//                         ),
//                         Text_Widget(
//                           text: '${adminPro.cancelAgreementGrandTotalAd.toStringAsFixed(2)} AED',
//                           fontSize: font16,
//                           fontweight: wt600,
//                           color: blue3F9D,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               sizedBoxHT15,
//               ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: adminPro.cancelledAccessoriesListAd.length,
//                 itemBuilder: (context, index) {
//                   var item = adminPro.cancelledAccessoriesListAd[index];
//                   return Padding(
//                     padding: const EdgeInsets.only(bottom: 12.0),
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(24),
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           sizedBoxHT10,
//                           Row(
//                             children: [
//                               Text_Widget(
//                                 text: item.productName,
//                                 fontSize: font15,
//                                 fontweight: wt500,
//                                 color: blue3F9D,
//                               )
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               SizedBox(
//                                 width: width / 3.7,
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     const Icon(
//                                       CupertinoIcons.tag,
//                                       size: 22,
//                                       color: black0000,
//                                     ),
//                                     Text_Widget(
//                                       text: item.plans,
//                                       fontSize: font14,
//                                       fontweight: wt600,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               SizedBox(
//                                 width: width / 3.4,
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     InkWell(
//                                       onTap: () {
//                                         adminPro.decrementCancelledAccessoryAd(item, customerData);
//                                       },
//                                       child: const CircleAvatar(
//                                         radius: 15,
//                                         backgroundColor: blueF3FF,
//                                         child: Icon(
//                                           CupertinoIcons.minus,
//                                           color: blue3F9D,
//                                           size: 18,
//                                         ),
//                                       ),
//                                     ),
//                                     Text_Widget(
//                                       text: item.salesCount.toString(),
//                                       fontSize: font22,
//                                       fontweight: wt500,
//                                     ),
//                                     InkWell(
//                                       onTap: () {
//                                         adminPro.incrementCancelledAccessoryAd(item, customerData);
//                                       },
//                                       child: const CircleAvatar(
//                                         radius: 15,
//                                         backgroundColor: blueF3FF,
//                                         child: Icon(
//                                           CupertinoIcons.plus,
//                                           color: blue3F9D,
//                                           size: 18,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           sizedBoxHT20,
//                           const Divider(
//                             color: grey9B9B,
//                             thickness: 0.8,
//                           ),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text_Widget(
//                                 text: 'Total Amount',
//                                 fontSize: font14,
//                                 fontweight: wt600,
//                               ),
//                               Text_Widget(
//                                 text: '${(item.salesCount * item.price).toStringAsFixed(2)} AED',
//                                 fontSize: font16,
//                                 fontweight: wt600,
//                                 color: blue3F9D,
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//               SizedBox(height: height * .06),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
