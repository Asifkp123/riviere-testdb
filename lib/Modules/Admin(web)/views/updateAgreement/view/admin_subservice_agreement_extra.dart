// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
// import 'package:riviere/Modules/Sales%20Executive/models/customerDetailsModel.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
// import 'package:riviere/Models/productModel.dart';
//
// class AdminSubserviceAgreementExtra extends StatelessWidget {
//   final CustomerDetailsModel customerData;
//   const AdminSubserviceAgreementExtra({super.key, required this.customerData});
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
//                           text: 'Extra Agreement',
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
//                                 text: 'Deposit',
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
//                                   adminPro.decrementFiveGallonDepositAd(customerData);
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
//                                 text: adminPro.extraFiveGallonDepositQtyAd.toString(),
//                                 fontSize: font22,
//                                 fontweight: wt500,
//                               ),
//                               InkWell(
//                                 onTap: () {
//                                   adminPro.incrementFiveGallonDepositAd(customerData);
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
//                                 text: 'Facility',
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
//                                   adminPro.decrementFiveGallonFacilityAd();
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
//                                 text: adminPro.extraFiveGallonFacilityQtyAd.toString(),
//                                 fontSize: font22,
//                                 fontweight: wt500,
//                               ),
//                               InkWell(
//                                 onTap: () {
//                                   adminPro.incrementFiveGallonFacilityAd();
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
//                           text: 'Total Price',
//                           fontSize: font14,
//                           fontweight: wt600,
//                         ),
//                         Text_Widget(
//                           text: '${adminPro.extraFiveGallonTotalPriceAd.toStringAsFixed(2)} AED',
//                           fontSize: font16,
//                           fontweight: wt600,
//                           color: blue3F9D,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               sizedBoxHT10,
//
//               // Accessories List Logic
//               ListView.builder(
//               itemCount: adminPro.extraAgreementAccessoriesListAd.length,
//               physics: const NeverScrollableScrollPhysics(),
//               shrinkWrap: true,
//               itemBuilder: (context, index) {
//                 var item = adminPro.extraAgreementAccessoriesListAd[index];
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 10),
//                   child: CheckboxListTile(
//                     title: Text_Widget(text: item.productName, fontSize: font14),
//                     value: item.isSelected,
//                     onChanged: (val) {
//                       adminPro.toggleExtraAccessorySelectionAd(index);
//                     },
//                     secondary: item.isSelected ? Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                          InkWell(
//                             onTap: () => adminPro.decrementExtraAccessoriesSaleAd(item),
//                             child: const CircleAvatar(radius: 12, child: Icon(Icons.remove, size: 14))),
//                          Padding(
//                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                            child: Text(item.salesCount.toString()),
//                          ),
//                          InkWell(
//                             onTap: () => adminPro.incrementExtraAccessoriesSaleAd(item),
//                             child: const CircleAvatar(radius: 12, child: Icon(Icons.plus_one, size: 14))),
//                       ],
//                     ) : null,
//                   ),
//                 );
//               }),
//
//               sizedBoxHT10,
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
//                 decoration: BoxDecoration(
//                   color: whiteFFFF,
//                   borderRadius: BorderRadius.circular(24),
//                 ),
//                 child: Column(
//                   children: [
//                     sizedBoxHT5,
//                     Row(
//                       children: [
//                         Text_Widget(
//                           text: 'Summary',
//                           fontSize: font14,
//                           fontweight: wt500,
//                         ),
//                       ],
//                     ),
//                     sizedBoxHT10,
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text_Widget(
//                           text: 'Five Gallon - Deposit (${adminPro.extraFiveGallonDepositQtyAd})',
//                           fontSize: font13,
//                         ),
//                         Text_Widget(
//                           text: '${adminPro.extraFiveGallonTotalPriceAd} AED',
//                           fontSize: font14,
//                         )
//                       ],
//                     ),
//                     sizedBoxHT5,
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text_Widget(
//                           text: 'Five Gallon - Facility (${adminPro.extraFiveGallonFacilityQtyAd})',
//                           fontSize: font13,
//                         ),
//                         Text_Widget(
//                           text: '0 AED',
//                           fontSize: font14,
//                         )
//                       ],
//                     ),
//                     sizedBoxHT5,
//                     const Divider(
//                       color: grey9B9B,
//                       thickness: 0.45,
//                     ),
//                     sizedBoxHT3,
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text_Widget(
//                           text: 'Total ',
//                           fontSize: font14,
//                           fontweight: wt600,
//                         ),
//                         Text_Widget(
//                           text: '${adminPro.extraAgreementGrandTotalAd.toStringAsFixed(2)} AED',
//                           fontSize: font16,
//                           fontweight: wt600,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               sizedBoxHT20,
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
