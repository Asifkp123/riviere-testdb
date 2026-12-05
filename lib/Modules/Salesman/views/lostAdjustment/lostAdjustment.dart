import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales Executive/models/customerDetailsModel.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../controllers/authProviderForSalesMan.dart';
import '../../controllers/salesManProvider.dart';
import '../../models/ticketPendingModel.dart';
import '../../services/agreement_service.dart';


class LostAdjustment extends StatefulWidget {
  final CustomerDetailsModel customerData;
  final TicketModelSm task;
  const LostAdjustment({super.key,required this.customerData, required this.task});

  @override
  State<LostAdjustment> createState() => _LostAdjustmentState();
}

class _LostAdjustmentState extends State<LostAdjustment> {
  CustomerDetailsModel get customerData => widget.customerData;
  TicketModelSm get task => widget.task;

  String? _selectedRemark;

  @override
  void initState() {
    super.initState();
    final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      salesmanPro.fetchRemarks();
    });
    if (salesmanPro.cancelRemarkController.text.isNotEmpty) {
      if (salesmanPro.cancelRemarkOptions
          .contains(salesmanPro.cancelRemarkController.text)) {
        _selectedRemark = salesmanPro.cancelRemarkController.text;
      } else {
        _selectedRemark = 'other';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Lost Adjustment", height: height / 15,onBackPressed: (){
        back(context);
      },),
      body: SafeArea(
        child: Consumer<ServiceAgreementProviderForSalesMan>(
            builder: (context1, value3, child) {
              return Consumer<SalesmenHomescreenProvider>(
                  builder: (context48, value, child) {
                    return SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 9 , vertical: 24),
                        child: Column(
                          children: [
                            task.callType == "CancelAgreement" ?
                                SizedBox():
                            Container(
                              decoration: BoxDecoration(
                                  color: Colors.grey.withOpacity(0.23),
                                  borderRadius: BorderRadius.circular(12)
                              ),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text_Widget(text: "Lost Amount",fontSize: 16,fontweight: FontWeight.w600,
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        value3.lostIsExpanded
                                            ? Icons.arrow_drop_up
                                            : Icons.arrow_drop_down_circle_outlined,
                                      ),
                                      onPressed: (){
                                        if(value3.lostIsExpanded){
                                          value3.toggleCancelContainerVisibility(false);
                                        }else{
                                          value3.toggleCancelContainerVisibility(true);
        
                                        }
        
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            sizedBoxHT10,
                            if (value3.lostIsExpanded)
                              Container(
                                decoration: BoxDecoration(
                                    color: Colors.grey.withOpacity(0.23),
                                    borderRadius: BorderRadius.circular(12)
                                ),
        
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Container(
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
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Text_Widget(
                                                      text: 'Lost Agreement',
                                                      fontSize: font16,
                                                      fontweight: wt500,
                                                      color: blue3F9D,
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(
                                                          horizontal: 10, vertical: 6),
                                                      decoration: BoxDecoration(
                                                        color: greyF4F5,
                                                        borderRadius: BorderRadius.circular(16),
                                                      ),
                                                      child: Text_Widget(
                                                        text: 'Deposit ${customerData.fiveGallonBottle.deposit}',
                                                        fontSize: font12,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                    sizedBoxWT8,
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(
                                                          horizontal: 10, vertical: 6),
                                                      decoration: BoxDecoration(
                                                        color: greyF4F5,
                                                        borderRadius: BorderRadius.circular(16),
                                                      ),
                                                      child: Text_Widget(
                                                        text: 'Facility ${customerData.fiveGallonBottle.facility}',
                                                        fontSize: font12,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT20,
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                SizedBox(
                                                  width: width / 3.7,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Image.asset(
                                                        "assets/images/water_bottle.png",
                                                        scale: 4,
                                                      ),
                                                      Text_Widget(
                                                        text: 'Lost',
                                                        fontSize: font14,
                                                        fontweight: wt600,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: width / 3.4,
                                                  child: Consumer<SalesManProvider>(
                                                      builder: (context34,salesmanPro,child) {
                                                        return Row(
                                                          mainAxisAlignment: MainAxisAlignment.end,
                                                          children: [
                                                            // InkWell(
                                                            //   onTap: (){
                                                            //     salesmanPro.decrementLostQuantity(customerData);
                                                            //     salesmanPro.cancelGrandTotal(customerData);
                                                            //   },
                                                            //   child: const CircleAvatar(
                                                            //     radius: 15,
                                                            //     backgroundColor: blueF3FF,
                                                            //     child: Icon(
                                                            //       CupertinoIcons.minus,
                                                            //       color: blue3F9D,
                                                            //       size: 18,
                                                            //     ),
                                                            //   ),
                                                            // ),
                                                            Text_Widget(
                                                              text: salesmanPro.lostDepositQuantity.toString(),
                                                              fontSize: font22,
                                                              fontweight: wt500,
                                                            ),
                                                            // InkWell(
                                                            //   onTap:(){
                                                            //     salesmanPro.incrementLostQuantity(customerData.fiveGallonBottle.deposit,customerData.fiveGallonBottle.facility,customerData.approvedFocBottles,customerData);
                                                            //     salesmanPro.cancelGrandTotal(customerData);
                                                            //   },
                                                            //   child: const CircleAvatar(
                                                            //     radius: 15,
                                                            //     backgroundColor: blueF3FF,
                                                            //     child: Icon(
                                                            //       CupertinoIcons.plus,
                                                            //       color: blue3F9D,
                                                            //       size: 18,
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
                                            sizedBoxHT15,
                                            // const Divider(
                                            //   color: grey9B9B,
                                            //   thickness: 0.45,
                                            // ),
                                            // Row(
                                            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            //   children: [
                                            //     Text_Widget(
                                            //       text: 'Amount',
                                            //       fontSize: font13,
                                            //       fontweight: wt600,
                                            //     ),
                                            //     Consumer<SalesManProvider>(
                                            //         builder: (context24,salesmanPro,child) {
                                            //           return Text_Widget(
                                            //               text: '${salesmanPro.lostFiveGallonTotalPrice} AED',
                                            //               fontSize: font14,
                                            //               fontweight: wt600,
                                            //               color: Colors.red);}),
                                            //   ],
                                            // ),
                                          ],
                                        ),
                                      ),
                                      sizedBoxHT10,
                                      Consumer<SalesManProvider>(
                                          builder: (context34,salesmanPro,child) {
                                            return ListView.builder(
                                                shrinkWrap: true,
                                                physics: const NeverScrollableScrollPhysics(),
                                                itemCount:salesmanPro.lostAccessoriesList.length,
                                                itemBuilder: (BuildContext context23,int index){
                                                  var item = salesmanPro.lostAccessoriesList[index];
                                                  return Container(
                                                    margin:  const EdgeInsets.symmetric(vertical: 5),
                                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                                    decoration: BoxDecoration(
                                                      color: whiteFFFF,
                                                      borderRadius: BorderRadius.circular(24),
                                                    ),
                                                    child: Column(
                                                      children: [
                                                        sizedBoxHT10,
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                                          ],
                                                        ),
                                                        Row(
                                                          children: [
                                                            Container(
                                                              padding: const EdgeInsets.symmetric(
                                                                  horizontal: 8, vertical: 6),
                                                              decoration: BoxDecoration(
                                                                color: greyF4F5,
                                                                borderRadius: BorderRadius.circular(16),
                                                              ),
                                                              child: Text_Widget(
                                                                text: 'Sale ${item.plans=="Sale"?item.quantity:0}',
                                                                fontSize: font12,
                                                                color: Colors.black,
                                                              ),
                                                            ),
                                                            sizedBoxWT8,
                                                            Container(
                                                              padding: const EdgeInsets.symmetric(
                                                                  horizontal: 8, vertical: 6),
                                                              decoration: BoxDecoration(
                                                                color: greyF4F5,
                                                                borderRadius: BorderRadius.circular(16),
                                                              ),
                                                              child: Text_Widget(
                                                                text: 'Facility ${item.plans!="Sale"?item.quantity:0}',
                                                                fontSize: font12,
                                                                color: Colors.black,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        sizedBoxHT20,
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                          children: [
                                                            SizedBox(
                                                              width: width / 3.7,
                                                              child: Row(
                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                children: [
                                                                  const Icon(
                                                                    CupertinoIcons.tag,
                                                                    size: 23,
                                                                    color: black0000,
                                                                  ),
                                                                  sizedBoxWT20,
                                                                  Text_Widget(
                                                                    text: 'Lost',
                                                                    fontSize: font14,
                                                                    fontweight: wt600,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            SizedBox(
                                                              width: width / 3.4,
                                                              child: Consumer<SalesManProvider>(
                                                                  builder: (context32,salesManPro,child) {
                                                                    return Row(
                                                                      mainAxisAlignment: MainAxisAlignment.end,
                                                                      children: [
                                                                        // InkWell(
                                                                        //   onTap: (){
                                                                        //     salesManPro.lostDecrementAccessoriesSale(item.productId,customerData,"Cancel");
                                                                        //     salesManPro.cancelGrandTotal(customerData);
                                                                        //     // salesmanPro.getSelectedCancelAgreementItems(customerData,item.productId);
                                                                        //   },
                                                                        //   child: const CircleAvatar(
                                                                        //     radius: 15,
                                                                        //     backgroundColor: blueF3FF,
                                                                        //     child: Icon(
                                                                        //       CupertinoIcons.minus,
                                                                        //       color: blue3F9D,
                                                                        //       size: 18,
                                                                        //     ),
                                                                        //   ),
                                                                        // ),
                                                                        Text_Widget(
                                                                          text: item.salesCount.toString(),
                                                                          fontSize: font22,
                                                                          fontweight: wt500,
                                                                        ),
                                                                        // Consumer<SalesManProvider>(
                                                                        //     builder: (context32,salesManPro,child) {
                                                                        //       return InkWell(
                                                                        //         onTap: (){
                                                                        //           salesManPro.lostIncrementAccessoriesSale(item.productId,customerData,"Cancel");
                                                                        //           salesManPro.cancelGrandTotal(customerData);
                                                                        //         },
                                                                        //         child: const CircleAvatar(
                                                                        //           radius: 15,
                                                                        //           backgroundColor: blueF3FF,
                                                                        //           child: Icon(
                                                                        //             CupertinoIcons.plus,
                                                                        //             color: blue3F9D,
                                                                        //             size: 18,
                                                                        //           ),
                                                                        //         ),
                                                                        //       );
                                                                        //     }
                                                                        // ),
                                                                      ],
                                                                    );
                                                                  }
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        sizedBoxHT10,
                                                      ],
                                                    ),
                                                  );
                                                });
                                          }
                                      ),
                                    ],
                                  ),
                                ),
                              ),
        
                            sizedBoxHT5,
                            /// new list lost adjustment
                            Consumer<SalesManProvider>(
                              builder: (context, salesmanPro, child) {
        
                                final hasLostItems = salesmanPro.lostAccessoriesList.any((e) => e.salesCount != 0) ||
                                    salesmanPro.lostFacilityFiveGallon > 0 ||
                                    salesmanPro.lostDepositFiveGallon > 0;
        
        
                                if (!hasLostItems) {
                                  return const SizedBox.shrink();
                                }
        
                                // Facility accessories only........
                                final inHandProducts = salesmanPro.cancelledAccessoriesList
                                    .where((item) => item.plans != "Sale")
                                    .toList();
        
                                // if (inHandProducts.isEmpty && customerData.fiveGallonBottle.facility == 0) {
                                //   return const SizedBox.shrink();
                                // }
                                return Container(
                                  margin: const EdgeInsets.only(top: 10, bottom: 10),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(24),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.1),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text_Widget(
                                        text: "Lost Amount Not Given",
                                        fontSize: 16,
                                        fontweight: FontWeight.w600,
                                      ),
                                      sizedBoxHT10,
        
                                      Container(
                                        margin: const EdgeInsets.symmetric(vertical: 6),
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: greyF4F5,
                                          borderRadius: BorderRadius.circular(16),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text_Widget(
                                                text: "Five Gallon Bottle",
                                                fontSize: 14,
                                                fontweight: wt500,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Row(
                                              children: [
                                                // ➖ Decrement
                                                // InkWell(
                                                //   onTap: () {
                                                //     salesmanPro.decrementFiveGallon();
                                                //   },
                                                //   child: const CircleAvatar(
                                                //     radius: 15,
                                                //     backgroundColor: blueF3FF,
                                                //     child: Icon(
                                                //       CupertinoIcons.minus,
                                                //       color: blue3F9D,
                                                //       size: 18,
                                                //     ),
                                                //   ),
                                                // ),
                                                const SizedBox(width: 12),
        
                                                // Quantity Text
                                                Text_Widget(
                                                  text: "${salesmanPro.inHandFiveGallonQty}",
                                                  fontSize: 16,
                                                  fontweight: wt500,
                                                ),
                                                const SizedBox(width: 12),
        
                                                // InkWell(
                                                //   onTap: () {
                                                //     salesmanPro.incrementFiveGallon();
                                                //   },
                                                //   child: const CircleAvatar(
                                                //     radius: 15,
                                                //     backgroundColor: blueF3FF,
                                                //     child: Icon(
                                                //       CupertinoIcons.plus,
                                                //       color: blue3F9D,
                                                //       size: 18,
                                                //     ),
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
        
                                      ListView.builder(
                                        shrinkWrap: true,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemCount: inHandProducts.length,
                                        itemBuilder: (context, index) {
                                          var item = inHandProducts[index];
        
                                          return Container(
                                            margin: const EdgeInsets.symmetric(vertical: 6),
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                            decoration: BoxDecoration(
                                              color: greyF4F5,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Text_Widget(
                                                    text: item.productName,
                                                    fontSize: 14,
                                                    fontweight: wt500,
                                                    textOverflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
        
                                                Row(
                                                  children: [
                                                    // InkWell(
                                                    //   onTap: () {
                                                    //     salesmanPro.decrementInHandProduct(item.productId);
                                                    //   },
                                                    //   child: const CircleAvatar(
                                                    //     radius: 15,
                                                    //     backgroundColor: blueF3FF,
                                                    //     child: Icon(
                                                    //       CupertinoIcons.minus,
                                                    //       color: blue3F9D,
                                                    //       size: 18,
                                                    //     ),
                                                    //   ),
                                                    // ),
                                                    const SizedBox(width: 12),
        
                                                    // Quantity Text
                                                    Text_Widget(
                                                      text: "${salesmanPro.inHandProductQty[item.productId] ?? 0}",
                                                      fontSize: 16,
                                                      fontweight: wt500,
                                                    ),
                                                    const SizedBox(width: 12),
        
                                                    // InkWell(
                                                    //   onTap: () {
                                                    //     salesmanPro.incrementInHandProduct(item.productId);
                                                    //   },
                                                    //   child: const CircleAvatar(
                                                    //     radius: 15,
                                                    //     backgroundColor: blueF3FF,
                                                    //     child: Icon(
                                                    //       CupertinoIcons.plus,
                                                    //       color: blue3F9D,
                                                    //       size: 18,
                                                    //     ),
                                                    //   ),
                                                    // ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
        
                            sizedBoxHT10,
                            const Align(
                              alignment: Alignment(-0.99, 0),
                              child: Text_Widget(text: "Cancel",fontSize: 16,fontweight: FontWeight.w600,
                              ),
                            ),
                            sizedBoxHT10,
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 4),
                                            decoration: BoxDecoration(
                                              color: blueF3FF,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Row(
                                              children: [
                                                const Padding(
                                                  padding: EdgeInsets.symmetric(vertical: 3),
                                                  child: Icon(
                                                    CupertinoIcons.person,
                                                    color: blue3F9D,
                                                    size: 12,
                                                  ),
                                                ),
                                                Padding(
                                                  padding: const EdgeInsets.only(
                                                      top: 3, bottom: 3, left: 5),
                                                  child: Text_Widget(
                                                    text: customerData.classification,
                                                    fontSize: font10,
                                                    color: blue3F9D,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: greyF4F5,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Text_Widget(
                                              text: 'Deposit ${customerData.fiveGallonBottle.deposit}',
                                              fontSize: font12,
                                              color: Colors.black,
                                            ),
                                          ),
                                          sizedBoxWT8,
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: greyF4F5,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Text_Widget(
                                              text: 'Facility ${customerData.fiveGallonBottle.facility+customerData.approvedFocBottles}',
                                              fontSize: font12,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT20,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: width / 3.7,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            Image.asset(
                                              "assets/images/water_bottle.png",
                                              scale: 4,
                                            ),
                                            sizedBoxWT20,
                                            Text_Widget(
                                              text: 'Return',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: width / 3.4,
                                        child: Consumer<SalesManProvider>(
                                            builder: (context34,salesmanPro,child) {
                                              return Row(
                                                mainAxisAlignment: MainAxisAlignment.end,
                                                children: [
                                                  // InkWell(
                                                  //   onTap: (){
                                                  //     salesmanPro.decrementCancelQuantity(customerData.fiveGallonBottle!.depositPrice);
                                                  //     salesmanPro.cancelGrandTotal(customerData);
                                                  //   },
                                                  //   child: const CircleAvatar(
                                                  //     radius: 15,
                                                  //     backgroundColor: blueF3FF,
                                                  //     child: Icon(
                                                  //       CupertinoIcons.minus,
                                                  //       color: blue3F9D,
                                                  //       size: 18,
                                                  //     ),
                                                  //   ),
                                                  // ),
                                                  Text_Widget(
                                                    text: salesmanPro.fiveGallonCancelQuantity.toString(),
                                                    fontSize: font22,
                                                    fontweight: wt500,
                                                  ),
                                                  // InkWell(
                                                  //   onTap: (){
                                                  //     salesmanPro.incrementCancelQuantity(customerData.fiveGallonBottle.deposit,
                                                  //         customerData.fiveGallonBottle.facility,customerData.approvedFocBottles,
                                                  //         customerData.fiveGallonBottle.depositPrice);
                                                  //     salesmanPro.cancelGrandTotal(customerData);
                                                  //   },
                                                  //   child: const CircleAvatar(
                                                  //     radius: 15,
                                                  //     backgroundColor: blueF3FF,
                                                  //     child: Icon(
                                                  //       CupertinoIcons.plus,
                                                  //       color: blue3F9D,
                                                  //       size: 18,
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
                                  sizedBoxHT10,
                                  // const Divider(
                                  //   color: grey9B9B,
                                  //   thickness: 0.45,
                                  // ),
                                  // sizedBoxHT10,
                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  //   children: [
                                  //     Text_Widget(
                                  //       text: 'Return Amount',
                                  //       fontSize: font13,
                                  //       fontweight: wt600,
                                  //     ),
                                  //     Consumer<SalesManProvider>(
                                  //         builder: (context24,salesmanPro,child) {
                                  //           return Text_Widget(
                                  //             text: '${salesmanPro.cancelFiveGallonTotalPrice} AED',
                                  //             fontSize: font13,
                                  //             fontweight: wt600,
                                  //             color: Colors.black,
                                  //           );
                                  //         }
                                  //     ),
                                  //   ],
                                  // ),
                                  sizedBoxHT10
                                ],
                              ),
                            ),
                            sizedBoxHT10,
                            Consumer<SalesManProvider>(
                                builder: (context34,salesmanPro,child) {
                                  return ListView.builder(
                                      shrinkWrap: true,
                                      physics: const NeverScrollableScrollPhysics(),
                                      itemCount:salesmanPro.cancelledAccessoriesList.length,
                                      itemBuilder: (BuildContext context23,int index){
                                        var item = salesmanPro.cancelledAccessoriesList[index];
                                        return Container(
                                          margin:  const EdgeInsets.symmetric(vertical: 7),
                                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                          decoration: BoxDecoration(
                                            color: whiteFFFF,
                                            borderRadius: BorderRadius.circular(24),
                                          ),
                                          child: Column(
                                            children: [
                                              sizedBoxHT10,
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                                      Container(
                                                        padding: const EdgeInsets.symmetric(
                                                            horizontal: 8, vertical: 6),
                                                        decoration: BoxDecoration(
                                                          color: greyF4F5,
                                                          borderRadius: BorderRadius.circular(16),
                                                        ),
                                                        child: Text_Widget(
                                                          text: 'Sale ${item.plans=="Sale"?item.quantity:0}',
                                                          fontSize: font12,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                      sizedBoxWT8,
                                                      Container(
                                                        padding: const EdgeInsets.symmetric(
                                                            horizontal: 8, vertical: 6),
                                                        decoration: BoxDecoration(
                                                          color: greyF4F5,
                                                          borderRadius: BorderRadius.circular(16),
                                                        ),
                                                        child: Text_Widget(
                                                          text: 'Facility ${item.plans!="Sale"?item.quantity:0}',
                                                          fontSize: font12,
                                                          color: Colors.black,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT20,
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  SizedBox(
                                                    width: width / 3.7,
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.start,
                                                      children: [
                                                        Image.asset(
                                                          "assets/images/Frame 15914.png",
                                                          scale: 4,
                                                        ),
                                                        sizedBoxWT20,
                                                        Text_Widget(
                                                          text: 'Return',
                                                          fontSize: font14,
                                                          fontweight: wt600,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: width / 3.4,
                                                    child: Consumer<SalesManProvider>(
                                                        builder: (context32,salesManPro,child) {
                                                          return Row(
                                                            mainAxisAlignment: MainAxisAlignment.end,
                                                            children: [
                                                              // InkWell(
                                                              //   onTap: (){
                                                              //     salesManPro.decrementCancelledAccessory(item);
                                                              //     salesManPro.cancelGrandTotal(customerData);
                                                              //   },
                                                              //   child: const CircleAvatar(
                                                              //     radius: 15,
                                                              //     backgroundColor: blueF3FF,
                                                              //     child: Icon(
                                                              //       CupertinoIcons.minus,
                                                              //       color: blue3F9D,
                                                              //       size: 18,
                                                              //     ),
                                                              //   ),
                                                              // ),
                                                              Text_Widget(
                                                                text: item.salesCount.toString(),
                                                                fontSize: font22,
                                                                fontweight: wt500,
                                                              ),
                                                              // Consumer<SalesManProvider>(
                                                              //     builder: (context32,salesManPro,child) {
                                                              //       return InkWell(
                                                              //         onTap: (){
                                                              //           salesManPro.incrementCancelledAccessory(item,);
                                                              //           salesManPro.cancelGrandTotal(customerData);
                                                              //         },
                                                              //         child: const CircleAvatar(
                                                              //           radius: 15,
                                                              //           backgroundColor: blueF3FF,
                                                              //           child: Icon(
                                                              //             CupertinoIcons.plus,
                                                              //             color: blue3F9D,
                                                              //             size: 18,
                                                              //           ),
                                                              //         ),
                                                              //       );
                                                              //     }
                                                              // ),
                                                            ],
                                                          );
                                                        }
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT10,
                                            ],
                                          ),
                                        );
                                      });
                                }
                            ),
        
                            /// foc container.............
                            sizedBoxHT10,
                            Consumer<SalesManProvider>(
                              builder: (context, salesmanPro, child) {
                                if ((int.tryParse(task.focCancelled ?? '0') ?? 0) <= 0) {
                                  return const SizedBox.shrink();
                                }
        
                                return Column(
                                  children: [
                                    const Align(
                                      alignment: Alignment(-0.99, 0),
                                      child: Text_Widget(
                                        text: "FOC Bottles",
                                        fontSize: 16,
                                        fontweight: FontWeight.w600,
                                      ),
                                    ),
                                    sizedBoxHT10,
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(24),
                                      ),
                                      child: Column(
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 6),
                                                    decoration: BoxDecoration(
                                                      color: Colors.green.withOpacity(0.1),
                                                      borderRadius: BorderRadius.circular(16),
                                                    ),
                                                    child: Row(
                                                      children: [
                                                        const Padding(
                                                          padding: EdgeInsets.symmetric(vertical: 3),
                                                          child: Icon(
                                                            Icons.card_giftcard,
                                                            color: Colors.green,
                                                            size: 14,
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding: const EdgeInsets.only(
                                                              top: 3, bottom: 3, left: 5, right: 5),
                                                          child: Text_Widget(
                                                            text: "FOC",
                                                            fontSize: font14,
                                                            color: Colors.green,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                        horizontal: 10, vertical: 6),
                                                    decoration: BoxDecoration(
                                                      color: Colors.red.withOpacity(0.1),
                                                      borderRadius: BorderRadius.circular(16),
                                                    ),
                                                    child: Text_Widget(
                                                      text: 'Canceled ${task.focCancelled}',
                                                      fontSize: font12,
                                                      color: Colors.red,
                                                      fontweight: FontWeight.w500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT20,
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(
                                                width: width / 3.7,
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.start,
                                                  children: [
                                                    Image.asset(
                                                      "assets/images/water_bottle.png",
                                                      scale: 4,
                                                    ),
                                                    sizedBoxWT20,
                                                    Text_Widget(
                                                      text: 'Cancel',
                                                      fontSize: font14,
                                                      fontweight: wt600,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              SizedBox(
                                                width: width / 3.4,
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.end,
                                                  children: [
                                                    // InkWell(
                                                    //   onTap: () {
                                                    //     salesmanPro.decrementCancelFocQuantity();
                                                    //     salesmanPro.cancelGrandTotal(customerData);
                                                    //   },
                                                    //   child: const CircleAvatar(
                                                    //     radius: 15,
                                                    //     backgroundColor: blueF3FF,
                                                    //     child: Icon(
                                                    //       CupertinoIcons.minus,
                                                    //       color: blue3F9D,
                                                    //       size: 18,
                                                    //     ),
                                                    //   ),
                                                    // ),
                                                    Text_Widget(
                                                      text: task.focCancelled.toString(),
                                                      fontSize: font22,
                                                      fontweight: wt500,
                                                    ),
                                                    // InkWell(
                                                    //   onTap: () {
                                                    //     salesmanPro.incrementCancelFocQuantity(
                                                    //         customerData.approvedFocBottles);
                                                    //     salesmanPro.cancelGrandTotal(customerData);
                                                    //   },
                                                    //   child: const CircleAvatar(
                                                    //     radius: 15,
                                                    //     backgroundColor: blueF3FF,
                                                    //     child: Icon(
                                                    //       CupertinoIcons.plus,
                                                    //       color: blue3F9D,
                                                    //       size: 18,
                                                    //     ),
                                                    //   ),
                                                    // ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT10,
                                        ],
                                      ),
                                    ),
                                    sizedBoxHT10,
                                  ],
                                );
                              },
                            ),
                            sizedBoxHT10,
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Column(
                                children: [
                                  sizedBoxHT5,
                                  Row(
                                    children: [
                                      Text_Widget(
                                        text: 'Summary',
                                        fontSize: font18,
                                        fontweight: wt500,
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT10,
                                  Consumer<SalesManProvider>(
                                      builder: (context, salesmanPro, child) {
                                        return (int.tryParse(task.focCancelled ?? '0') ?? 0) > 0
                                            ? Padding(
                                          padding: const EdgeInsets.only(top: 10, bottom: 5),
                                          child: Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: Colors.red.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: Colors.green.withOpacity(0.3)),
                                            ),
                                            child: Row(
                                              children: [
                                                const Icon(
                                                  Icons.info_outline,
                                                  size: 16,
                                                  color: Colors.red,
                                                ),
                                                const SizedBox(width: 8),
                                                Expanded(
                                                  child: Text_Widget(
                                                    text: 'FOC bottles (${task.focCancelled}) canceled ',
                                                    fontSize: font11,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        )
                                            : const SizedBox.shrink();
                                      }
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Deposit Amount',
                                        fontSize: font12,
                                        fontweight: wt400,
                                        color: blue3F9D,
                                      ),
                                      Text_Widget(
                                        text: '${(customerData.fiveGallonBottle!.depositPrice)*customerData.fiveGallonBottle!.deposit} AED',
                                        fontSize: font12,
                                        fontweight: wt400,
                                        color: blue3F9D,
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT10,
                                  const Divider(
                                    color: Colors.grey,
                                    height: 0.5,
                                  ),
                                  sizedBoxHT10,
                                  Consumer<SalesManProvider>(
                                      builder: (context34,salesmanPro,child) {
                                        return (salesmanPro.cancelledDepositFiveGallon>0)?
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: 'Five Gallon - Deposit (${salesmanPro.cancelledDepositFiveGallon})',
                                              fontSize: font12,
                                              fontweight: wt400,
                                              color: Colors.black,
                                            ),
                                            Text_Widget(
                                              text: '${salesmanPro.cancelledDepositFiveGallon*customerData.fiveGallonBottle!.depositPrice} AED',
                                              fontSize: font12,
                                              fontweight: wt400,
                                              color: Colors.black,
                                            ),
                                          ],
                                        ):const SizedBox.shrink();
                                      }
                                  ),
                                  Consumer<SalesManProvider>(
                                      builder: (context34,salesmanPro,child) {
                                        return (salesmanPro.cancelledFacilityFiveGallon>0)?
                                        Padding(
                                          padding: const EdgeInsets.only(top:5),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: 'Five Gallon - Facility (${salesmanPro.cancelledFacilityFiveGallon})',
                                                fontSize: font12,
                                                fontweight: wt400,
                                                color: Colors.black,
                                              ),
                                              Text_Widget(
                                                text: '0 AED',
                                                fontSize: font12,
                                                fontweight: wt400,
                                                color: Colors.black,
                                              ),
                                            ],
                                          ),
                                        ):const SizedBox.shrink();
                                      }
                                  ),
                                  sizedBoxHT5,
                                  Consumer<SalesManProvider>(
                                      builder: (context53,salesmanPro,child) {
                                        return ListView.builder(
                                            itemCount:salesmanPro.cancelledAccessoriesList.length,
                                            physics: const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (BuildContext context5,int index){
                                              var item=salesmanPro.cancelledAccessoriesList[index];
                                              return  item.salesCount!=0?
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Text_Widget(
                                                      text: '${item.productName} - Facility(${item.salesCount})',
                                                      fontSize: font13,
                                                    ),
                                                  ),
                                                  Text_Widget(
                                                    text: '0 AED',
                                                    fontSize: font13,
                                                  )
                                                ],
                                              ):const SizedBox.shrink();
        
                                            });
                                      }
                                  ),
                                  sizedBoxHT5,
                                  Consumer<SalesManProvider>(
                                      builder: (context32,salesManPro,child) {
                                        return salesManPro.lostAccessoriesList.any((e) => e.salesCount != 0) ||
                                            salesManPro.lostFacilityFiveGallon != 0 ||
                                            salesManPro.lostDepositFiveGallon != 0?
                                        Row(
                                          children: [
                                            Container(
                                              height: 16,
                                              width: width / 5,
                                              decoration: BoxDecoration(
                                                  color: redD0CA,
                                                  borderRadius: BorderRadius.circular(23)),
                                              child: const Center(
                                                  child: Text_Widget(
                                                    text: "Lost Items",
                                                    fontSize: 9,
                                                    color: Colors.red,
                                                  )),
                                            ),
                                          ],
                                        ):const SizedBox.shrink();
                                      }
                                  ),
                                  sizedBoxHT5,
                                  Consumer<SalesManProvider>(
                                      builder: (context34,salesmanPro,child) {
                                        return (salesmanPro.lostDepositFiveGallon>0)?
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: 'Five Gallon - Deposit (${salesmanPro.lostDepositFiveGallon})',
                                              fontSize: font12,
                                              fontweight: wt400,
                                              color: Colors.black,
                                            ),
                                            Text_Widget(
                                              text: '0 AED',
                                              // text: '${salesmanPro.lostDepositFiveGallon*customerData.fiveGallonBottle.depositPrice} AED',
                                              fontSize: font12,
                                              fontweight: wt400,
                                              color: Colors.black,
                                            ),
                                          ],
                                        ):const SizedBox.shrink();
                                      }
                                  ),
                                  Consumer<SalesManProvider>(
                                      builder: (context34,salesmanPro,child) {
                                        return (salesmanPro.lostFacilityFiveGallon>0)?
                                        Padding(
                                          padding: const EdgeInsets.only(top:5),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: 'Five Gallon - Facility (${salesmanPro.lostFacilityFiveGallon})',
                                                fontSize: font12,
                                                fontweight: wt400,
                                                color: Colors.black,
                                              ),
                                              Text_Widget(
                                                // text: '${salesmanPro.lostFacilityFiveGallon*customerData.fiveGallonBottle.depositPrice} AED',
                                                text: '${salesmanPro.lostFacilityFiveGallon*customerData.fiveGallonBottle.depositPrice} AED',
                                                fontSize: font12,
                                                fontweight: wt400,
                                                color: Colors.black,
                                              ),
                                            ],
                                          ),
                                        ):const SizedBox.shrink();
                                      }
                                  ),
                                  Consumer<SalesManProvider>(
                                      builder: (context33,salesExPro,child) {
                                        return ListView.builder(
                                            itemCount:salesExPro.lostAccessoriesList.where((e) => e.salesCount!=0).length,
                                            physics: const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemBuilder: (BuildContext context5,int index){
                                              var item=salesExPro.lostAccessoriesList.where((e) => e.salesCount!=0).toSet().toList()[index];
                                              return  Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Text_Widget(
                                                      text: '${item.productName} - Facility(${item.salesCount})',
                                                      fontSize: font13,
                                                    ),
                                                  ),
                                                  Text_Widget(
                                                      text: '${item.price*item.salesCount} AED',
                                                      fontSize: font13,color: Colors.black
                                                  )
                                                ],
                                              );
                                            });
                                      }
                                  ),
        
                                  sizedBoxHT5,
                                  const Divider(
                                    color: grey9B9B,
                                    thickness: 1,
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        // text: 'Total Return Amount ',
                                        text: 'Total Amount ',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Consumer<SalesManProvider>(
                                          builder: (context32,salesmanPro,child) {
                                            return Text_Widget(
                                              text:
                                              // task.callType == "LostAdjustment"
                                              //     ? (salesmanPro.cancelledDepositFiveGallon > 0 ? '-${salesmanPro.cancelledDepositFiveGallon * customerData.fiveGallonBottle!.depositPrice} AED'
                                              //     : '0 AED')
                                              //     :
                                              '${salesmanPro.cancelAgreementGrandTotal} AED',
        
                                              fontSize: font14,
                                              fontweight: wt600,
                                            );
                                          }
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT10,
                            Consumer<SalesManProvider>(
                                builder: (context43,salesmanPro,child) {
                                  final remarkOptions = salesmanPro.cancelRemarkOptions;

                                  if (salesmanPro.cancelRemarkController.text.isEmpty &&
                                      _selectedRemark != 'other') {
                                    _selectedRemark = null;
                                  } else if (_selectedRemark != null &&
                                      _selectedRemark != 'other' &&
                                      !remarkOptions.contains(_selectedRemark)) {
                                    _selectedRemark = null;
                                  }

                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 10),
                                      Padding(
                                        padding: const EdgeInsets.only(left: 16.0),
                                        child: Row(
                                          children: [
                                            Text(
                                              "Remarks",
                                              style: GoogleFonts.poppins(
                                                textStyle: TextStyle(
                                                  color: grey9B9B,
                                                  fontSize: font12,
                                                  fontWeight: wt400,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              ' *',
                                              style: GoogleFonts.poppins(
                                                textStyle: TextStyle(
                                                  color: red04700,
                                                  fontSize: font13,
                                                  fontWeight: wt400,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(14),
                                          color: whiteFFFF,
                                        ),
                                        padding: const EdgeInsets.symmetric(horizontal: 14),
                                        child: DropdownButtonFormField<String>(
                                          value: (remarkOptions.contains(_selectedRemark))
                                              ? _selectedRemark
                                              : null,
                                          isExpanded: true,
                                          dropdownColor: whiteFFFF,
                                          decoration: const InputDecoration(
                                            border: InputBorder.none,
                                            enabledBorder: InputBorder.none,
                                            focusedBorder: InputBorder.none,
                                            errorBorder: InputBorder.none,
                                            focusedErrorBorder: InputBorder.none,
                                            contentPadding: EdgeInsets.symmetric(vertical: 12),
                                          ),
                                          hint: Text(
                                            "Select Remarks",
                                            style: GoogleFonts.poppins(
                                              fontSize: font12,
                                              fontWeight: wt400,
                                              color: grey9B9B,
                                            ),
                                          ),
                                          icon: const Icon(
                                            Icons.keyboard_arrow_down_rounded,
                                            color: grey9B9B,
                                          ),
                                          style: GoogleFonts.poppins(
                                            fontSize: font12,
                                            fontWeight: wt400,
                                            color: black0000,
                                          ),
                                          items: remarkOptions.map((String reason) {
                                            return DropdownMenuItem<String>(
                                              value: reason,
                                              child: Text(
                                                reason,
                                                style: GoogleFonts.poppins(
                                                  fontSize: font12,
                                                  fontWeight: wt400,
                                                  color: black0000,
                                                ),
                                              ),
                                            );
                                          }).toList(),
                                          onChanged: (String? newValue) {
                                            setState(() {
                                              _selectedRemark = newValue;
                                              if (newValue != 'other') {
                                                salesmanPro.cancelRemarkController.text =
                                                    newValue ?? '';
                                              } else {
                                                salesmanPro.cancelRemarkController.clear();
                                              }
                                            });
                                          },
                                          validator: (value) {
                                            if (value == null || value.isEmpty) {
                                              return 'Please select Remarks';
                                            }
                                            return null;
                                          },
                                        ),
                                      ),
                                      if (_selectedRemark == 'other') ...[
                                        const SizedBox(height: 10),
                                        TextFormField_Widget(
                                          title: "Remarks",
                                          showMandatoryIcon: true,
                                          keyboardType: TextInputType.multiline,
                                          controller: salesmanPro.cancelRemarkController,
                                          titleColor: grey9B9B,
                                          validator: (value) {
                                            if (value == null || value.trim().isEmpty) {
                                              return 'Please enter Remarks';
                                            }
                                            return null;
                                          },
                                        ),
                                      ],
                                    ],
                                  );
                                }
                            ),
                            sizedBoxHT20,
                            const Divider(
                              color: Colors.grey,
                              height: 0.5,
                            ),
                            SizedBox(
                              height: 80,
                            )
                          ],
                        ),
                      ),
                    );
                  }
                  );
            }
            ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Consumer<ServiceAgreementProviderForSalesMan>(
              builder: (context86, provider,child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Cancel',
                      fontSize: font14,
                      onPressed: () {
                        SalesManProvider salesmanPro = Provider.of<SalesManProvider>(context,listen: false);
                        salesmanPro.clearLostControllers();
                        salesmanPro.clearReturnControllers();
                        salesmanPro.clearExtraAgreementControllers();
                        salesmanPro.clearCancelAgreement();
                        back(context);
                      },
                    ),
                  ),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Consumer<AuthProviderForSalesMan>(
                      builder: (context699,authPro,child) {
                        final salesmanPro =
                        Provider.of<SalesManProvider>(context,
                            listen: false);
                        return PrimaryButton_Widget(
                          text: 'Get OTP',
                          fontSize: font14,
                          onPressed: salesmanPro.isOtpLoading
                              ? null :()=>runOnce(() async
                          {

                            final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                            final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
                            final authPro = Provider.of<AuthProviderForSalesMan>(context, listen: false);
                            if (salesmanPro.cancelRemarkController.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    _selectedRemark == 'other'
                                        ? "Please enter Remarks"
                                        : "Please select Remarks",
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }
                            print("canceldfoc"+salesmanPro.cancelledFocBottles.toString());

                            String pOrderId = "";
                            if (task.docId.startsWith("PHORD")) {
                              pOrderId = task.docId;
                            } else if (task.enquiryId.startsWith("PHORD")) {
                              pOrderId = task.enquiryId;
                            }


                            if (pOrderId.isEmpty) {
                              try {
                                final pendingOrderSnap = await FirebaseFirestore.instance
                                    .collection("PHONE_ORDERS")
                                    .where("CUSTOMER_ID", isEqualTo: customerData.customerId)
                                    .where("PHONE_ORDER_STATUS", isEqualTo: "PENDING")
                                    .get();
                                if (pendingOrderSnap.docs.isNotEmpty) {
                                  pOrderId = pendingOrderSnap.docs.first.id;
                                }
                              } catch (e) {
                                debugPrint("Error checking pending phone order: $e");
                              }
                            }

                            final fromWhereToPass = pOrderId.isNotEmpty ? "PHONE_ORDER" : "SALES";

                            final service = AgreementServiceForLostAdjustment(salesmanPro, authPro, salesExPro,task.agreementId,task);
                            await service.handleAgreementForLostAdjustment(
                              context,
                              category: provider.serviceAgreementCategory,
                              customerData: customerData,
                              fromWhere: fromWhereToPass,
                              phoneOrderId: pOrderId,
                              fromShiftLocation: "fromShiftLocation",
                              callNextReplacement: callNextReplacement,
                            );

                          }
                          ),
                        //   onPressed: salesmanPro.isOtpLoading
                        // ? null :()=>runOnce(() async
                        //   {
                        //
                        //     final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                        //     final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
                        //     final authPro = Provider.of<AuthProviderForSalesMan>(context, listen: false);
                        //     print("canceldfoc"+salesmanPro.cancelledFocBottles.toString());
                        //     final service = AgreementServiceForLostAdjustment(salesmanPro, authPro, salesExPro,task.agreementId,task);
                        //     await service.handleAgreementForLostAdjustment(
                        //       context,
                        //       category: provider.serviceAgreementCategory,
                        //       customerData: customerData,
                        //       fromWhere: "SALES",
                        //       phoneOrderId: "phoneOrderId",
                        //       fromShiftLocation: "fromShiftLocation",
                        //       callNextReplacement: callNextReplacement,
                        //     );
                        //
                        //   }
                        //   ),
                          child: salesmanPro.isOtpLoading
                              ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          ): null,
                        );
                      }
                    ),
                  ),
        
                ],
              );
            }
          ),
        ),
      ),
    );
  }
}
