import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:provider/provider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../controllers/authProviderForSalesMan.dart';
import '../../../controllers/salesManProvider.dart';
import '../../../controllers/salesmanHomeScreenController.dart';
import '../../../controllers/serviceAgreementController.dart';
import '../../homeScreen/AgreementOtpVerification_Salesman.dart';
import 'InvoiceForRetrun.dart';
import 'invoiveStandBySecond.dart';
import 'otpPageStandBySecond.dart';

// second screen agreement
class ServiceAgreementForReturnProduct extends StatelessWidget {
  final CustomerDetailsModel customerData;
  String addedById;
  String addedByName;
  String addedByPhone;
  String taskId;

   ServiceAgreementForReturnProduct({super.key,required this.addedById,required this.addedByName,
     required this.addedByPhone,required this.customerData,required this.taskId});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "Return Product",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body:SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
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

                      sizedBoxHT10,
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
                      sizedBoxHT10,
                      Row(
                        children: [
                          Text_Widget(
                            text: 'Return Product',
                            fontSize: font15,
                            fontweight: wt500,
                            color: blue3F9D,
                          )
                        ],
                      ),
                      sizedBoxHT20,
                      /// old
                      if (customerData.fiveGallonBottle.deposit > 0)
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
                                              customerData.fiveGallonBottle.depositPrice);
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
                                          border: Border.all(color: Colors.grey.shade300),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: TextFormField(
                                          controller: salesmanPro.returnDepositController,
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

                                            final maxDepositLimit = customerData.fiveGallonBottle.deposit;

                                            // Enforce max deposit limit
                                            if (newValue > maxDepositLimit) {
                                              newValue = maxDepositLimit;
                                              salesmanPro.returnDepositController.text = newValue.toString();
                                              salesmanPro.returnDepositController.selection = TextSelection.fromPosition(
                                                TextPosition(offset: salesmanPro.returnDepositController.text.length),
                                              );
                                            }

                                            final totalBottles = customerData.fiveGallonBottle.deposit +
                                                customerData.fiveGallonBottle.facility +
                                                customerData.approvedFocBottles;

                                            // ✅ Get latest facility value directly from controller
                                            final currentFacilityReturn = int.tryParse(salesmanPro.returnFacilityController.text) ?? 0;

                                            final totalReturnIfApplied = newValue + currentFacilityReturn;

                                            // ✅ Enforce “keep at least one bottle unreturned” rule
                                            // if ( totalReturnIfApplied > totalBottles - 1) {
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
                                              depositPrice: customerData.fiveGallonBottle.depositPrice,
                                              deposit: customerData.fiveGallonBottle.deposit,
                                              isShiftLocation: 'NO',
                                            );
                                          },

                                        ),
                                      ),

                                      /// --- Increment Button ---
                                      InkWell(
                                        onTap: () {
                                          int totalBottles = customerData.fiveGallonBottle.facility +
                                              customerData.approvedFocBottles + customerData.fiveGallonBottle.deposit;
                                          final maxDepositLimit = customerData.fiveGallonBottle.deposit;
                                          // if ((salesmanPro.fiveGallonReturnDeposit >= maxDepositLimit || salesmanPro.fiveGallonReturnQuantity >= totalBottles - 1)) {
                                          //   showSnackbar(context, 'You must keep at least one bottle unreturned.');
                                          //   return;
                                          // }
                                          salesmanPro.incrementDepositReturnQuantity(customerData.fiveGallonBottle.depositPrice);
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

                      if(customerData.fiveGallonBottle.deposit>0) sizedBoxHT20,

        // --- Facility Row ---
                      if (customerData.fiveGallonBottle.facility > 0)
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
                                          border: Border.all(color: Colors.grey.shade300),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: TextFormField(
                                          controller: salesmanPro.returnFacilityController,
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

                                            final maxFacilityLimit =
                                                customerData.fiveGallonBottle.facility + customerData.approvedFocBottles;

                                            // Enforce max facility limit
                                            if (newValue > maxFacilityLimit) {
                                              newValue = maxFacilityLimit;
                                              salesmanPro.returnFacilityController.text = newValue.toString();
                                              salesmanPro.returnFacilityController.selection = TextSelection.fromPosition(
                                                TextPosition(offset: salesmanPro.returnFacilityController.text.length),
                                              );
                                            }

                                            final totalBottles = customerData.fiveGallonBottle.deposit +
                                                customerData.fiveGallonBottle.facility +
                                                customerData.approvedFocBottles;

                                            // ✅ Get latest deposit value directly from controller (avoid stale provider value)
                                            final currentDepositReturn =
                                                int.tryParse(salesmanPro.returnDepositController.text) ?? 0;

                                            final totalReturnIfApplied = currentDepositReturn + newValue;

                                            // ✅ Enforce “keep at least one bottle unreturned” rule
                                            // if (totalReturnIfApplied > totalBottles - 1) {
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
                                              'NO',
                                            );
                                          },

                                        ),
                                      ),
                                      /// --- Increment Button ---
                                      InkWell(
                                        onTap: () {
                                          int totalBottles = customerData.fiveGallonBottle.facility +
                                              customerData.approvedFocBottles + customerData.fiveGallonBottle.deposit;
                                          final maxFacilityLimit = customerData.fiveGallonBottle.facility + customerData.approvedFocBottles;
                                          // if (
                                          //     (salesmanPro.fiveGallonReturnFacility >= maxFacilityLimit ||
                                          //         salesmanPro.fiveGallonReturnQuantity >= totalBottles - 1)) {
                                          //   showSnackbar(context, 'You must keep at least one bottle unreturned.');
                                          //   return;
                                          // }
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
                            text: '${(customerData.fiveGallonBottle.depositPrice)*customerData.fiveGallonBottle.deposit} AED',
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
                          builder: (context34,salesmanPro,child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Five Gallon - Deposit (${salesmanPro.fiveGallonReturnDeposit})',
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: Colors.black,
                                ),
                                Text_Widget(
                                  text: '${salesmanPro.fiveGallonReturnDeposit*customerData.fiveGallonBottle.depositPrice} AED',
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: Colors.black,
                                ),
                              ],
                            );
                          }
                      ),
                      sizedBoxHT10,
                      Consumer<SalesManProvider>(
                          builder: (context34,salesmanPro,child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Five Gallon - Facility (${salesmanPro.fiveGallonReturnFacility})',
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
                          }
                      ),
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
                              builder: (context24,salesmanPro,child) {
                                return Text_Widget(
                                  text: '${salesmanPro.returnFiveGallonTotalPrice} AED',
                                  fontSize: font13,
                                  fontweight: wt600,
                                  color: Colors.black,
                                );
                              }
                          ),
                        ],
                      ),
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
                          itemCount:salesmanPro.returnAccessoriesList.length,
                          itemBuilder: (BuildContext context23,int index){
                            var item = salesmanPro.returnAccessoriesList[index];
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
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  InkWell(
                                                    onTap: (){
                                                      salesManPro.returnDecrementAccessoriesSale(item.productId);
                                                      print('sales count is ${item.returnProductId}');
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
                                                  Consumer<SalesManProvider>(
                                                      builder: (context32,salesManPro,child) {
                                                        return InkWell(
                                                          onTap: (){
                                                            salesManPro.returnIncrementAccessoriesSale(item.productId);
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
                                                      }
                                                  ),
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
                          builder: (context34,salesmanPro,child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Five Gallon - Deposit (${salesmanPro.fiveGallonReturnDeposit})',
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: Colors.black,
                                ),
                                Text_Widget(
                                  text: '${salesmanPro.fiveGallonReturnDeposit*customerData.fiveGallonBottle.depositPrice} AED',
                                  fontSize: font12,
                                  fontweight: wt400,
                                  color: Colors.black,
                                ),
                              ],
                            );
                          }
                      ),
                      sizedBoxHT5,
                      Consumer<SalesManProvider>(
                          builder: (context34,salesmanPro,child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Five Gallon - Facility (${salesmanPro.fiveGallonReturnFacility})',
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
                          }
                      ),
                      sizedBoxHT5,
                      Consumer<SalesManProvider>(
                          builder: (context33,salesExPro,child) {
                            return ListView.builder(
                                itemCount:salesExPro.getSelectedReturnAgreementItems().length,
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context5,int index){
                                  var item=salesExPro.getSelectedReturnAgreementItems()[index];
                                  return  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: '${item.productName} - Facility(${item.salesCount})',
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
                          }
                      ),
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
                              builder: (context32,salesmanPro,child) {
                                return Text_Widget(
                                  text: '${salesmanPro.returnAgreementGrandTotal} AED',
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
                SizedBox(height: height*.1,)
              ],
            ),
          ),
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
                          salesmanPro.clearReturnControllers();
                          back(context);
                        },
                      ),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Consumer2<AuthProviderForSalesMan,SalesManProvider>(
                          builder: (context699,authPro,salesmanPro,child) {
                            return PrimaryButton_Widget(
                              text: 'Get OTP',
                              fontSize: font14,
                              onPressed: salesmanPro.isOtpLoading
                                  ? null :()=>runOnce(() async {
                                if(salesmanPro.fiveGallonReturnDeposit!=0|| salesmanPro.fiveGallonReturnFacility!=0||
                                    salesmanPro.getSelectedReturnAgreementItems().any((e) => e.salesCount!=0)){
                                  if (authPro.fixedOtpList.contains("8590022047")){
                                    callNextReplacement(AgreementOtpVerificationSalesManScreen(category:'RETURN', phoneNumber:"8590022047", customerDetailsModel: customerData,fromWhere: 'RETURN_PRODUCT', phoneOrderId: taskId, fromShiftLocation: '',), context);
                                  }else{
                                    salesmanPro.sendOTPForAgreement(context,customerData.customerPhone,'New',customerData,'RETURN_PRODUCT',taskId,'');
                                  }

                                }else{
                                  showSnackbar(context, "Please add the return agreement count");
                                }

                              }),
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

class OtpPageForRetrun extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  OtpPageForRetrun({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  final TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 56,
      height: 56,
      textStyle: const TextStyle(fontSize: 14, color: Colors.black),
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(234, 239, 243, 1)),
        borderRadius: BorderRadius.circular(20),
      ),
    );

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "OTP Verification",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              const SizedBox(height: 35),
              Container(
                padding: EdgeInsets.symmetric(horizontal: width / 30),
                child: Column(
                  children: const [
                    Text(
                      "Detecting OTP (29 s)",
                      style:
                          TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 25),
                    Text(
                      'We have sent a 6-digit password on your mobile number',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '+91 98765 43210',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12),
                    ),
                    SizedBox(height: 25),
                  ],
                ),
              ),
              Pinput(
                controller: otpController,
                length: 6,
                defaultPinTheme: defaultPinTheme.copyWith(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                focusedPinTheme: defaultPinTheme.copyWith(
                    decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: whiteFFFF,
                )),
                pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                showCursor: true,
              ),
              const SizedBox(height: 25),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Resend OTP',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blue,
                      decorationThickness: 2,
                      decorationStyle: TextDecorationStyle.solid,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 33, horizontal: 20),
        child: SizedBox(
          height: 52,
          child: ElevatedButton(
            onPressed: () {
              // _showCustomBottomSheetAndNavigate(context,customer);
            },
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: Color(0xff2C3F9D),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(34),
              ),
            ),
            child: const Text(
              "Verify",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}


