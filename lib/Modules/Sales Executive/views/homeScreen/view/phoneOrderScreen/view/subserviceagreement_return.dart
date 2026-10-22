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
import 'package:riviere/Modules/Salesman/models/ticketPendingModel.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../../Constants/my_functions.dart';
import '../../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Driver/Provider/Driver_provider.dart';
import '../../../../../../Salesman/controllers/authProviderForSalesMan.dart';
import '../../../../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../../../../Salesman/services/agreement_service.dart';
import '../../../../../../Salesman/views/homeScreen/views/InvoiceScreen.dart';
import '../../../../../../Salesman/views/navBarScreen/navBarScreen.dart';
import '../../../../../controller/salesExecutiveProvider.dart';
import '../../../../../controller/serviceAgreementControllerForSE.dart';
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
                                              .fiveGallonBottle.facility
                                         ;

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
                if (customerData.approvedFocBottles > 0)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset("assets/images/water_bottle.png", scale: 4),
                            sizedBoxWT15,
                            Text_Widget(
                              text: 'FOC',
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
                                // Decrement
                                InkWell(
                                  onTap: () {
                                    salesmanPro.decrementFocReturnQuantity();
                                  },
                                  child: const CircleAvatar(
                                    radius: 15,
                                    backgroundColor: blueF3FF,
                                    child: Icon(CupertinoIcons.minus, color: blue3F9D, size: 18),
                                  ),
                                ),

                                // Editable field
                                Container(
                                  width: 80,
                                  height: 30,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey.shade300),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: TextFormField(
                                    controller: salesmanPro.returnFocController,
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
                                        salesmanPro.resetFoc();
                                        return;
                                      }
                                      if (newValue > customerData.approvedFocBottles) {
                                        newValue = customerData.approvedFocBottles;
                                        salesmanPro.returnFocController.text = newValue.toString();
                                        salesmanPro.returnFocController.selection =
                                            TextSelection.fromPosition(
                                              TextPosition(offset: salesmanPro.returnFocController.text.length),
                                            );
                                      }
                                      salesmanPro.updateFocReturnQuantity(
                                        newValue,
                                        customerData.approvedFocBottles,
                                      );
                                    },
                                  ),
                                ),

                                // Increment
                                InkWell(
                                  onTap: () {
                                    if (salesmanPro.fiveGallonReturnFoc >= customerData.approvedFocBottles) {
                                      showSnackbar(context, 'Cannot exceed FOC limit of ${customerData.approvedFocBottles}');
                                      return;
                                    }
                                    salesmanPro.incrementFocReturnQuantity(customerData.approvedFocBottles);
                                  },
                                  child: const CircleAvatar(
                                    radius: 15,
                                    backgroundColor: blueF3FF,
                                    child: Icon(CupertinoIcons.plus, color: blue3F9D, size: 18),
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
                              width: width / 2.4,
                              child: Consumer<SalesManProvider>(
                                  builder: (context32, salesManPro, child) {
                                return Row(

                                  children: [
                                    InkWell(
                                      onTap: () {
                                        salesManPro.returnDecrementAccessoriesSale(item.productId);
                                        print('sales count is ${item.returnProductId}');
                                        salesManPro.getReturnAccessoriesController(item.productId).text =
                                            salesManPro.returnAccessoriesList
                                                .firstWhere((e) => e.productId == item.productId)
                                                .salesCount
                                                .toString();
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
                                    // Text_Widget(
                                    //   text: item.salesCount.toString(),
                                    //   fontSize: font22,
                                    //   fontweight: wt500,
                                    // ),
                                    sizedBoxWT10,
                                    Container(
                                      width: 75,
                                      height: 30,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey.shade300),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: TextFormField(
                                        controller: salesManPro.getReturnAccessoriesController(item.productId),
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        textInputAction: TextInputAction.done,
                                        decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          contentPadding: EdgeInsets.zero,
                                          isDense: true,
                                        ),
                                        style: TextStyle(fontSize: font16, fontWeight: wt500),
                                        onChanged: (value) {
                                          if (value.isEmpty) {
                                            salesManPro.setReturnAccessoriesQtyDirectly(item.productId, 0);
                                            return;
                                          }

                                          final int? typed = int.tryParse(value);
                                          if (typed == null || typed < 0) return;

                                          salesManPro.setReturnAccessoriesQtyDirectly(item.productId, typed);


                                          salesManPro.getReturnAccessoriesController(item.productId).text =
                                              salesManPro.returnAccessoriesList
                                                  .firstWhere((e) => e.productId == item.productId)
                                                  .salesCount
                                                  .toString();
                                        },
                                      ),
                                    ),

                                    sizedBoxWT10,
                                    Consumer<SalesManProvider>(builder:
                                        (context32, salesManPro, child) {
                                      return InkWell(
                                        onTap: () {
                                          salesManPro
                                              .returnIncrementAccessoriesSale(
                                                  item.productId);
                                          salesManPro.getReturnAccessoriesController(item.productId).text =
                                              salesManPro.returnAccessoriesList
                                                  .firstWhere((e) => e.productId == item.productId)
                                                  .salesCount
                                                  .toString();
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
class SubServiceAgreementReturnForTak extends StatefulWidget {
  final CustomerDetailsModel customerData;
  final TicketModelSm task;
  final String taskId;
  String fromShiftLocation;
  SubServiceAgreementReturnForTak(
      {super.key, required this.customerData, required this.fromShiftLocation,required this.taskId,required this.task});

  @override
  State<SubServiceAgreementReturnForTak> createState() => _SubServiceAgreementReturnForTakState();
}
class _SubServiceAgreementReturnForTakState extends State<SubServiceAgreementReturnForTak> {
  @override
  Widget build(BuildContext context) {
    print("fromShiftLocation ${widget.fromShiftLocation}");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<ServiceAgreementProviderForSalesMan>(
        builder: (context1, value1, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Product Return", height: height / 15,onBackPressed: (){
         back(context);
        },),
        body:  SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10,),
              child: Column(
                children: [
                  sizedBoxHT10,
                  Consumer<SalesManProvider>(
                      builder: (context23,smPro,child) {
                        return  smPro.returnProductList.isNotEmpty?
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ListView.builder(
                            itemCount: smPro.returnProductList.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final product = smPro.returnProductList[index];
                              return   product['returnCount']>0?Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                                  child:
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded( // Prevent overflow
                                        flex: 2,
                                        child: Text_Widget(
                                          text: product['name'],
                                          fontSize: font13,
                                          fontweight: wt500,
                                          color: Colors.black,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: product['returnCount'].toString(),
                                        fontSize: font15,
                                        fontweight: wt500,
                                        color: Colors.black,
                                        textAlign: TextAlign.right,
                                      ),
                                    ],
                                  )
                              ):const SizedBox.shrink();
          
                            },
                          ),
                        ):const SizedBox.shrink();
                      }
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
                        if (widget.fromShiftLocation == "YES")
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
                                          text: widget.customerData.classification,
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
                                    'Deposit ${widget.customerData.fiveGallonBottle.deposit}',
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
                                    'Facility ${widget.customerData.fiveGallonBottle.facility + widget.customerData.approvedFocBottles}',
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
                        if (widget.customerData.fiveGallonBottle.deposit > 0)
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
                                                widget.customerData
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
                                                  widget.customerData.fiveGallonBottle.deposit;
          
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
          
                                              final totalBottles = widget.customerData
                                                  .fiveGallonBottle.deposit +
                                                  widget.customerData
                                                      .fiveGallonBottle.facility +
                                                  widget.customerData.approvedFocBottles;
          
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
                                                depositPrice: widget.customerData
                                                    .fiveGallonBottle.depositPrice,
                                                deposit: widget.customerData
                                                    .fiveGallonBottle.deposit,
                                                isShiftLocation: widget.fromShiftLocation,
                                              );
                                            },
                                          ),
                                        ),
          
                                        /// --- Increment Button ---
                                        InkWell(
                                          onTap: () {
                                            int totalBottles = widget.customerData
                                                .fiveGallonBottle.facility +
                                                widget.customerData.approvedFocBottles +
                                                widget.customerData.fiveGallonBottle.deposit;
                                            final maxDepositLimit = widget.customerData.fiveGallonBottle.deposit;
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
                                                widget.customerData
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
          
                        if (widget.customerData.fiveGallonBottle.deposit > 0) sizedBoxHT20,
          
                        // --- Facility Row ---
                        if (widget.customerData.fiveGallonBottle.facility > 0)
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
                                              widget.customerData.fiveGallonBottle.facility,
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
          
                                              final maxFacilityLimit = widget.customerData
                                                  .fiveGallonBottle.facility +
                                                  widget.customerData.approvedFocBottles;
          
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
          
                                              final totalBottles = widget.customerData
                                                  .fiveGallonBottle.deposit +
                                                  widget.customerData
                                                      .fiveGallonBottle.facility +
                                                  widget.customerData.approvedFocBottles;
          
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
                                                widget.customerData.fiveGallonBottle.facility,
                                                widget.fromShiftLocation,
                                              );
                                            },
                                          ),
                                        ),
          
                                        /// --- Increment Button ---
                                        InkWell(
                                          onTap: () {
                                            int totalBottles = widget.customerData
                                                .fiveGallonBottle.facility +
                                                widget.customerData.approvedFocBottles +
                                                widget.customerData.fiveGallonBottle.deposit;
                                            final maxFacilityLimit =
                                                widget.customerData.fiveGallonBottle.facility +
                                                    widget.customerData.approvedFocBottles;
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
                                              widget.customerData.fiveGallonBottle.facility,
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
                              '${(widget.customerData.fiveGallonBottle.depositPrice) * widget.customerData.fiveGallonBottle.deposit} AED',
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
                                    '${salesmanPro.fiveGallonReturnDeposit * widget.customerData.fiveGallonBottle.depositPrice} AED',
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
                                    '${salesmanPro.fiveGallonReturnDeposit * widget.customerData.fiveGallonBottle.depositPrice} AED',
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
                      // Consumer<SalesManProvider>(
                      //   builder: (context,salesmanPro,child) {
                      //     return PrimaryButton_Widget(
                      //       text: salesmanPro.isProcessing ? 'Processing...' : 'Submit',
                      //       width: width,
                      //       onPressed: salesmanPro.isProcessing ? null : () => salesmanPro.saleRunOnce(() async {
                      //         // Direct call to handleSale - same as your existing code
                      //         await handleSale(context);
                      //       }),
                      //     );
                      //   }
                      // ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: height * .1,
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar:  SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Consumer<SalesManProvider>(
              builder: (context699, salesmanPro, child) {
                return PrimaryButton_Widget(
                  text: salesmanPro.isProcessing ? 'Processing...' : 'Submit',
                  fontSize: font14,
                  onPressed: salesmanPro.isProcessing
                      ? null
                      : () => salesmanPro.saleRunOnce(() async {
                    if (salesmanPro.fiveGallonReturnDeposit == 0 &&
                        salesmanPro.fiveGallonReturnFacility == 0 &&
                        !salesmanPro.getSelectedReturnAgreementItems()
                            .any((e) => e.salesCount != 0)) {
                      showSnackbar(context, "Please add the return agreement count");
                      return;
                    }
                    await _handleReturnAgreementSubmit(context);
                  }),
                  child: salesmanPro.isProcessing
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                      : null,
                );
              },
            ),
          ),
        ),
      );
    });
  }

  Future<void> _handleReturnAgreementSubmit(BuildContext context) async {

    final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
    final agreementPro = Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false);
    print("Deposit Return Count: ${salesmanPro.fiveGallonReturnDeposit}");
    print("Facility Return Count: ${salesmanPro.fiveGallonReturnFacility}");
    agreementPro.serviceAgreementCategory = "Return";
    salesmanPro.notifyAgreementPdf(true);
    print("entered to Return Agreement");

    salesmanPro.selectedSaleAgreements.add(AgreementType.returnAgreement);
    salesmanPro.returnGrandTotal();
    // salesmanPro.setAgreements(
    //   widget.customerData,
    //   widget.customerData.dsrBottles,
    //   salesmanPro.selectedSaleAgreements,
    // );
    salesmanPro.returnDsrCt.text = (salesmanPro.fiveGallonReturnDeposit + salesmanPro.fiveGallonReturnFacility).toString();
    salesmanPro.dsrReturnCount =
        salesmanPro.fiveGallonReturnDeposit + salesmanPro.fiveGallonReturnFacility;
    salesmanPro.salesDetailsGrandTotalSum(widget.customerData);
    agreementPro.isGeneratePdf = false;

    final prefs = await SharedPreferences.getInstance();
    final staffRouteId = prefs.getStringList('routeId');
    final route = prefs.getString('route');
    final userId = prefs.getString('userId');
    final regionId = prefs.getString('regionId');
    final number = prefs.getString('phoneNumber');
    final jobrole = prefs.getString('job_role');
    final key = DateTime.now().microsecondsSinceEpoch.toString();
    print("asignedroute"+widget.task.assignedRoute);
    print("callT"+widget.task.callType);
    try {
      await salesmanPro.addDailySales(
        context,
        widget.customerData,
        key,
        "SALES",
        "",
        widget.fromShiftLocation,
        callType: widget.task.callType,
        ticketData: widget.task,
      );
    } catch (e) {
      print("DEBUG: Sale failed in return: $e");
      return;
    }
    if (widget.taskId != null && widget.taskId!.isNotEmpty) {
      await salesmanPro.updateTaskStatus(widget.taskId!,widget.task.callType,);
      salesmanPro.removeTaskFromList(widget.taskId!);
      await salesmanPro.fetchAssignedPendingTasks(
        regionId!,
        route!,
        'SALESMAN',
        userId!,
      );
    }

    _showReturnSuccessDialog(context);
    final categoryProvider = Provider.of<SalesmenHomescreenProvider>(context, listen: false);
    categoryProvider.selectCategory("Pending");
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pop(context);
      back(context);
      callNextReplacement(
        InvoiceScreenForSalesMan(
          customerData: widget.customerData,
          billId: key,
          totalAmount: salesmanPro.salesDetailsGrandTotal,
          userPhone: number.toString(),
          fromWhere: "SALE",
          userDesignation: jobrole.toString(),
        ),
        context,
      );
    });

    salesmanPro.isResendOtpLoader(false);
  }

  void _showReturnSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                " assets/images/Comfirm_Successfull-ezgif.com-gif-to-webp-converter.webp",
                scale: 7,
              ),
              const Text(
                'Return Agreement Submitted',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Consumer<SalesManProvider>(
                  builder: (context23, salesmanPro, child) {
                    return Text_Widget(
                      text: 'Deposit Return: ${salesmanPro.fiveGallonReturnDeposit}',
                      fontSize: 13,
                      fontweight: FontWeight.w600,
                      color: black1111,
                      textAlign: TextAlign.center,
                    );
                  }
              ),
              const SizedBox(height: 5),
              Consumer<SalesManProvider>(
                  builder: (context23, salesmanPro, child) {
                    return Text_Widget(
                      text: 'Facility Return: ${salesmanPro.fiveGallonReturnFacility}',
                      fontSize: 13,
                      fontweight: FontWeight.w600,
                      color: black1111,
                      textAlign: TextAlign.center,
                    );
                  }
              ),
              const SizedBox(height: 10),
              const Text_Widget(
                text: 'Return agreement has been saved successfully.',
                fontSize: 11,
                fontweight: FontWeight.w400,
                color: grey5454,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                " assets/images/Comfirm_Successfull-ezgif.com-gif-to-webp-converter.webp",
                scale: 7,
              ),
              const Text(
                'Successfully Delivered ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),

              Consumer<SalesManProvider>(
                  builder: (context23,salesmanPro,child) {
                    return  Text_Widget(
                      text: 'Sale Bottle Count: ${salesmanPro.dsrSaleCount+salesmanPro.soldFocBottles} ',
                      fontSize: 13,
                      fontweight: FontWeight.w600,
                      color: black1111,
                      textAlign: TextAlign.center,
                    );
                  }
              ),
              const SizedBox(height: 5),
              Consumer<SalesManProvider>(
                  builder: (context23,salesmanPro,child) {
                    return  Text_Widget(
                      text: 'Return Bottle Count: ${salesmanPro.returnDsrCt.text} ',
                      fontSize: 13,
                      fontweight: FontWeight.w600,
                      color: black1111,
                      textAlign: TextAlign.center,
                    );
                  }
              ),
              const SizedBox(height: 10),
              const Text_Widget(
                text: 'Please verify that the payment has been received.',
                fontSize: 11,
                fontweight: FontWeight.w400,
                color: grey5454,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

            ],
          ),
        );
      },
    );
  }
}
