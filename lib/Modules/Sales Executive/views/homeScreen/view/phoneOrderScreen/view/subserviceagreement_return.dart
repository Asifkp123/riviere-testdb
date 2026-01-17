import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../Constants/my_functions.dart';
import '../../../../../controller/salesExecutiveProvider.dart';
import '../../../../../models/customerDetailsModel.dart';

class SubServiceAgreementReturn extends StatelessWidget {
  final CustomerDetailsModel customerData;
  String fromShiftLocation;
  SubServiceAgreementReturn(
      {super.key, required this.customerData, required this.fromShiftLocation});

  @override
  Widget build(BuildContext context) {
    print("fromShiftLocation $fromShiftLocation");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<ServiceAgreementProviderForSalesMan>(
        builder: (context1, value1, child) {
      return Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (fromShiftLocation == "YES")
                  Consumer<SalesExecutiveProvider>(
                    builder: (context45, value, child) {
                      return Row(
                        children: [
                          Transform.scale(
                            scale: 0.9,
                            child: Checkbox(
                              value: true,
                              onChanged: (bool? value1) {},
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    4.0), // Optional, for rounded edges
                              ),
                              activeColor: blue3F9D, // Color when selected
                              checkColor:
                                  Colors.white, // Color of the checkmark
                              side: const BorderSide(
                                  color:
                                      grey9F9F), // Border color when unselected
                            ),
                          ),
                          Text('Shift Customer',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                color: black0000,
                                fontWeight: wt500,
                                fontSize: font14,
                              ))),
                        ],
                      );
                    },
                  ),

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
                            text:
                                'Deposit ${customerData.fiveGallonBottle.deposit}',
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
                            text:
                                'Facility ${customerData.fiveGallonBottle.facility + customerData.approvedFocBottles}',
                            fontSize: font12,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                sizedBoxHT10,
                Row(
                  children: [
                    Text_Widget(
                      text: 'Return Agreement',
                      fontSize: font15,
                      fontweight: wt500,
                      color: blue3F9D,
                    )
                  ],
                ),
                sizedBoxHT20,
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     SizedBox(
                //       width: width / 3.7,
                //       child: Row(
                //         mainAxisAlignment: MainAxisAlignment.start,
                //         children: [
                //           Image.asset(
                //             "assets/images/water_bottle.png",
                //             scale: 4,
                //           ),
                //           sizedBoxWT20,
                //           Text_Widget(
                //             text: 'Return',
                //             fontSize: font14,
                //             fontweight: wt600,
                //           ),
                //         ],
                //       ),
                //     ),
                //     SizedBox(
                //       width: width / 3.4,
                //       child: Consumer<SalesManProvider>(
                //         builder: (context34,salesmanPro,child) {
                //           return Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             children: [
                //               InkWell(
                //                 onTap: (){
                //                   salesmanPro.decrementReturnQuantity(customerData.fiveGallonBottle!.depositPrice);
                //                 },
                //                 child: const CircleAvatar(
                //                   radius: 15,
                //                   backgroundColor: blueF3FF,
                //                   child: Icon(
                //                     CupertinoIcons.minus,
                //                     color: blue3F9D,
                //                     size: 18,
                //                   ),
                //                 ),
                //               ),
                //               Text_Widget(
                //                 text: salesmanPro.fiveGallonReturnQuantity.toString(),
                //                 fontSize: font22,
                //                 fontweight: wt500,
                //               ),
                //               InkWell(
                //                 onTap: (){
                //                   int totalBottles = customerData.fiveGallonBottle.deposit + customerData.fiveGallonBottle.facility+customerData.approvedFocBottles;
                //                   if (salesmanPro.fiveGallonReturnQuantity >= totalBottles - 1) {
                //                     showSnackbar(
                //                       context,
                //                       'You cannot return complete DSR bottles using the return agreement option. Please use the cancel option to return complete DSR bottles.',
                //                     );
                //                     return;
                //                   }
                //
                //                   if ((totalBottles-salesmanPro.fiveGallonReturnQuantity)<1) {
                //                     showSnackbar(
                //                       context,
                //                       'You to return complete DSR bottles.',
                //                       // 'You cannot return complete DSR bottles using the return agreement option. Please use the cancel option to return complete DSR bottles.',
                //                     );
                //                     return;
                //                   }
                //
                //                   salesmanPro.incrementReturnQuantity(customerData.fiveGallonBottle.deposit,
                //                       customerData.fiveGallonBottle.facility,customerData.approvedFocBottles,
                //                       customerData.fiveGallonBottle.depositPrice);
                //                 },
                //                 child: const CircleAvatar(
                //                   radius: 15,
                //                   backgroundColor: blueF3FF,
                //                   child: Icon(
                //                     CupertinoIcons.plus,
                //                     color: blue3F9D,
                //                     size: 18,
                //                   ),
                //                 ),
                //               ),
                //             ],
                //           );
                //         }
                //       ),
                //     ),
                //   ],
                // ),

                // --- Deposit Row ---
                if (customerData.fiveGallonBottle.deposit > 0)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset("assets/images/water_bottle.png",
                                scale: 4),
                            sizedBoxWT15,
                            Text_Widget(
                              text: 'Deposit ',
                              fontSize: font14,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Consumer<SalesManProvider>(
                          builder: (context, salesmanPro, child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                /// --- Decrement Button ---
                                InkWell(
                                  onTap: () {
                                    salesmanPro.decrementDepositReturnQuantity(
                                        customerData
                                            .fiveGallonBottle.depositPrice);
                                  },
                                  child: const CircleAvatar(
                                    radius: 15,
                                    backgroundColor: blueF3FF,
                                    child: Icon(
                                      CupertinoIcons.minus,
                                      color: blue3F9D,
                                      size: 18,
                                    ),
                                  ),
                                ),

                                /// --- Editable Quantity Field ---
                                Container(
                                  width: 80,
                                  height: 30,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: TextFormField(
                                    controller:
                                        salesmanPro.returnDepositController,
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(
                                      isDense: true,
                                      contentPadding: EdgeInsets.zero,
                                      border: InputBorder.none,
                                    ),
                                    onChanged: (value) {
                                      int? newValue = int.tryParse(value);

                                      if (newValue == null) {
                                        salesmanPro.resetDeposit();
                                        return;
                                      }

                                      final maxDepositLimit =
                                          customerData.fiveGallonBottle.deposit;

                                      // Enforce max deposit limit
                                      if (newValue > maxDepositLimit) {
                                        newValue = maxDepositLimit;
                                        salesmanPro.returnDepositController
                                            .text = newValue.toString();
                                        salesmanPro.returnDepositController
                                                .selection =
                                            TextSelection.fromPosition(
                                          TextPosition(
                                              offset: salesmanPro
                                                  .returnDepositController
                                                  .text
                                                  .length),
                                        );
                                      }

                                      final totalBottles = customerData
                                              .fiveGallonBottle.deposit +
                                          customerData
                                              .fiveGallonBottle.facility +
                                          customerData.approvedFocBottles;

                                      // ✅ Get latest facility value directly from controller
                                      final currentFacilityReturn =
                                          int.tryParse(salesmanPro
                                                  .returnFacilityController
                                                  .text) ??
                                              0;

                                      final totalReturnIfApplied =
                                          newValue + currentFacilityReturn;

                                      // ✅ Enforce “keep at least one bottle unreturned” rule
                                      // if (fromShiftLocation == "NO" && totalReturnIfApplied > totalBottles - 1) {
                                      //   showSnackbar(context, 'You must keep at least one bottle unreturned.');
                                      //   // revert to old valid value
                                      //   salesmanPro.returnDepositController.text =
                                      //       salesmanPro.fiveGallonReturnDeposit.toString();
                                      //   salesmanPro.returnDepositController.selection = TextSelection.fromPosition(
                                      //     TextPosition(offset: salesmanPro.returnDepositController.text.length),
                                      //   );
                                      //   return;
                                      // }

                                      // ✅ Update provider with new valid value
                                      salesmanPro.updateDepositReturnQuantity(
                                        newQuantity: newValue,
                                        depositPrice: customerData
                                            .fiveGallonBottle.depositPrice,
                                        deposit: customerData
                                            .fiveGallonBottle.deposit,
                                        isShiftLocation: fromShiftLocation,
                                      );
                                    },
                                  ),
                                ),

                                /// --- Increment Button ---
                                InkWell(
                                  onTap: () {
                                    int totalBottles = customerData
                                            .fiveGallonBottle.facility +
                                        customerData.approvedFocBottles +
                                        customerData.fiveGallonBottle.deposit;
                                    final maxDepositLimit = customerData.fiveGallonBottle.deposit;
                                    // if (fromShiftLocation != "YES" &&
                                    //     (salesmanPro.fiveGallonReturnDeposit >=
                                    //             maxDepositLimit ||
                                    //         salesmanPro
                                    //                 .fiveGallonReturnQuantity >=
                                    //             totalBottles - 1)) {
                                    //   showSnackbar(context,
                                    //       'You must keep at least one bottle unreturned.');
                                    //   return;
                                    // }


                                    if (salesmanPro.fiveGallonReturnDeposit >= maxDepositLimit) {
                                      showSnackbar(context, 'Cannot exceed deposit limit of $maxDepositLimit');
                                      return;
                                    }
                                    salesmanPro.incrementDepositReturnQuantity(
                                        customerData
                                            .fiveGallonBottle.depositPrice);
                                  },
                                  child: const CircleAvatar(
                                    radius: 15,
                                    backgroundColor: blueF3FF,
                                    child: Icon(
                                      CupertinoIcons.plus,
                                      color: blue3F9D,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                if (customerData.fiveGallonBottle.deposit > 0) sizedBoxHT20,

// --- Facility Row ---
                if (customerData.fiveGallonBottle.facility > 0)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset("assets/images/water_bottle.png",
                                scale: 4),
                            sizedBoxWT15,
                            Text_Widget(
                              text: 'Facility ',
                              fontSize: font14,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Consumer<SalesManProvider>(
                          builder: (context, salesmanPro, child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                /// --- Decrement Button ---
                                InkWell(
                                  onTap: () {
                                    salesmanPro.decrementFacilityReturnQuantity(
                                      customerData.fiveGallonBottle.facility,
                                      customerData.approvedFocBottles,
                                    );
                                  },
                                  child: const CircleAvatar(
                                    radius: 15,
                                    backgroundColor: blueF3FF,
                                    child: Icon(
                                      CupertinoIcons.minus,
                                      color: blue3F9D,
                                      size: 18,
                                    ),
                                  ),
                                ),

                                /// --- Editable Quantity Field ---
                                Container(
                                  width: 80,
                                  height: 30,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    border:
                                        Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: TextFormField(
                                    controller:
                                        salesmanPro.returnFacilityController,
                                    textAlign: TextAlign.center,
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(
                                      isDense: true,
                                      contentPadding: EdgeInsets.zero,
                                      border: InputBorder.none,
                                    ),
                                    onChanged: (value) {
                                      int? newValue = int.tryParse(value);

                                      if (newValue == null) {
                                        salesmanPro.resetFacility();
                                        return;
                                      }

                                      final maxFacilityLimit = customerData
                                              .fiveGallonBottle.facility +
                                          customerData.approvedFocBottles;

                                      // Enforce max facility limit
                                      if (newValue > maxFacilityLimit) {
                                        newValue = maxFacilityLimit;
                                        salesmanPro.returnFacilityController
                                            .text = newValue.toString();
                                        salesmanPro.returnFacilityController
                                                .selection =
                                            TextSelection.fromPosition(
                                          TextPosition(
                                              offset: salesmanPro
                                                  .returnFacilityController
                                                  .text
                                                  .length),
                                        );
                                      }

                                      final totalBottles = customerData
                                              .fiveGallonBottle.deposit +
                                          customerData
                                              .fiveGallonBottle.facility +
                                          customerData.approvedFocBottles;

                                      // ✅ Get latest deposit value directly from controller (avoid stale provider value)
                                      final currentDepositReturn = int.tryParse(
                                              salesmanPro
                                                  .returnDepositController
                                                  .text) ??
                                          0;

                                      final totalReturnIfApplied =
                                          currentDepositReturn + newValue;

                                      // ✅ Enforce “keep at least one bottle unreturned” rule
                                      // if (fromShiftLocation == "NO" && totalReturnIfApplied > totalBottles - 1) {
                                      //   showSnackbar(context, 'You must keep at least one bottle unreturned.');
                                      //
                                      //   // revert to old valid value
                                      //   salesmanPro.returnFacilityController.text =
                                      //       salesmanPro.fiveGallonReturnFacility.toString();
                                      //   salesmanPro.returnFacilityController.selection = TextSelection.fromPosition(
                                      //     TextPosition(offset: salesmanPro.returnFacilityController.text.length),
                                      //   );
                                      //   return;
                                      // }

                                      // ✅ Update provider with new valid value
                                      salesmanPro.updateFacilityReturnQuantity(
                                        newValue,
                                        customerData.fiveGallonBottle.facility,
                                        customerData.approvedFocBottles,
                                        fromShiftLocation,
                                      );
                                    },
                                  ),
                                ),

                                /// --- Increment Button ---
                                InkWell(
                                  onTap: () {
                                    int totalBottles = customerData
                                            .fiveGallonBottle.facility +
                                        customerData.approvedFocBottles +
                                        customerData.fiveGallonBottle.deposit;
                                    final maxFacilityLimit =
                                        customerData.fiveGallonBottle.facility +
                                            customerData.approvedFocBottles;
                                    // if (fromShiftLocation != "YES" && (salesmanPro.fiveGallonReturnFacility >= maxFacilityLimit || salesmanPro
                                    //                 .fiveGallonReturnQuantity >=
                                    //             totalBottles - 1)) {
                                    //   showSnackbar(context,
                                    //       'You must keep at least one bottle unreturned.');
                                    //   return;
                                    // }
                                    if (salesmanPro.fiveGallonReturnFacility >= maxFacilityLimit) {
                                      showSnackbar(context, 'Cannot exceed facility limit of $maxFacilityLimit');
                                      return;
                                    }
                                    salesmanPro.incrementFacilityReturnQuantity(
                                      customerData.fiveGallonBottle.facility,
                                      customerData.approvedFocBottles,
                                    );
                                  },
                                  child: const CircleAvatar(
                                    radius: 15,
                                    backgroundColor: blueF3FF,
                                    child: Icon(
                                      CupertinoIcons.plus,
                                      color: blue3F9D,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                sizedBoxHT20,
                const Divider(
                  color: grey9B9B,
                  thickness: 0.45,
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
                      text:
                          '${(customerData.fiveGallonBottle.depositPrice) * customerData.fiveGallonBottle.deposit} AED',
                      fontSize: font12,
                      fontweight: wt400,
                      color: blue3F9D,
                    ),
                  ],
                ),
                sizedBoxHT10,
                const Divider(
                  color: grey9B9B,
                  thickness: 0.45,
                ),
                sizedBoxHT10,
                Consumer<SalesManProvider>(
                    builder: (context34, salesmanPro, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text:
                            'Five Gallon - Deposit (${salesmanPro.fiveGallonReturnDeposit})',
                        fontSize: font12,
                        fontweight: wt400,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text:
                            '${salesmanPro.fiveGallonReturnDeposit * customerData.fiveGallonBottle.depositPrice} AED',
                        fontSize: font12,
                        fontweight: wt400,
                        color: Colors.black,
                      ),
                    ],
                  );
                }),
                sizedBoxHT10,
                Consumer<SalesManProvider>(
                    builder: (context34, salesmanPro, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text:
                            'Five Gallon - Facility (${salesmanPro.fiveGallonReturnFacility})',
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
                  );
                }),
                sizedBoxHT10,
                const Divider(
                  color: grey9B9B,
                  thickness: 0.45,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'Return Amount',
                      fontSize: font13,
                      fontweight: wt600,
                    ),
                    Consumer<SalesManProvider>(
                        builder: (context24, salesmanPro, child) {
                      return Text_Widget(
                        text: '${salesmanPro.returnFiveGallonTotalPrice} AED',
                        fontSize: font13,
                        fontweight: wt600,
                        color: Colors.black,
                      );
                    }),
                  ],
                ),
                sizedBoxHT10
              ],
            ),
          ),
          sizedBoxHT10,
          Consumer<SalesManProvider>(builder: (context34, salesmanPro, child) {
            return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: salesmanPro.returnAccessoriesList.length,
                itemBuilder: (BuildContext context23, int index) {
                  var item = salesmanPro.returnAccessoriesList[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 7),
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
                                    text:
                                        'Sale ${item.plans == "Sale" ? item.quantity : 0}',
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
                                    text:
                                        'Facility ${item.plans != "Sale" ? item.quantity : 0}',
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
                                  builder: (context32, salesManPro, child) {
                                return Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        salesManPro
                                            .returnDecrementAccessoriesSale(
                                                item.productId);
                                        print(
                                            'sales count is ${item.returnProductId}');
                                      },
                                      child: const CircleAvatar(
                                        radius: 15,
                                        backgroundColor: blueF3FF,
                                        child: Icon(
                                          CupertinoIcons.minus,
                                          color: blue3F9D,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                    Text_Widget(
                                      text: item.salesCount.toString(),
                                      fontSize: font22,
                                      fontweight: wt500,
                                    ),
                                    Consumer<SalesManProvider>(builder:
                                        (context32, salesManPro, child) {
                                      return InkWell(
                                        onTap: () {
                                          salesManPro
                                              .returnIncrementAccessoriesSale(
                                                  item.productId);
                                        },
                                        child: const CircleAvatar(
                                          radius: 15,
                                          backgroundColor: blueF3FF,
                                          child: Icon(
                                            CupertinoIcons.plus,
                                            color: blue3F9D,
                                            size: 18,
                                          ),
                                        ),
                                      );
                                    }),
                                  ],
                                );
                              }),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                      ],
                    ),
                  );
                });
          }),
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
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  ],
                ),
                sizedBoxHT10,
                Consumer<SalesManProvider>(
                    builder: (context34, salesmanPro, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text:
                            'Five Gallon - Deposit (${salesmanPro.fiveGallonReturnDeposit})',
                        fontSize: font12,
                        fontweight: wt400,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text:
                            '${salesmanPro.fiveGallonReturnDeposit * customerData.fiveGallonBottle.depositPrice} AED',
                        fontSize: font12,
                        fontweight: wt400,
                        color: Colors.black,
                      ),
                    ],
                  );
                }),
                sizedBoxHT5,
                Consumer<SalesManProvider>(
                    builder: (context34, salesmanPro, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text:
                            'Five Gallon - Facility (${salesmanPro.fiveGallonReturnFacility})',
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
                  );
                }),
                sizedBoxHT5,
                Consumer<SalesManProvider>(
                    builder: (context33, salesExPro, child) {
                  return ListView.builder(
                      itemCount:
                          salesExPro.getSelectedReturnAgreementItems().length,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context5, int index) {
                        var item =
                            salesExPro.getSelectedReturnAgreementItems()[index];
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text:
                                  '${item.productName} - Facility(${item.salesCount})',
                              fontSize: font12,
                            ),
                            Text_Widget(
                              // text: '${item.price*item.saleCount} AED',
                              text: '0 AED',
                              fontSize: font12,
                            )
                          ],
                        );
                      });
                }),
                sizedBoxHT5,
                const Divider(
                  color: grey9B9B,
                  thickness: 0.45,
                ),
                sizedBoxHT3,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: 'Total Return Amount ',
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                    Consumer<SalesManProvider>(
                        builder: (context32, salesmanPro, child) {
                      return Text_Widget(
                        text: '${salesmanPro.returnAgreementGrandTotal} AED',
                        fontSize: font14,
                        fontweight: wt600,
                      );
                    }),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(
            height: height * .1,
          )
        ],
      );
    });
  }
}
