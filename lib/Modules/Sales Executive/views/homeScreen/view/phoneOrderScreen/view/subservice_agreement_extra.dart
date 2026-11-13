import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/serviceAgreementControllerForSE.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/showAddOtherProductsDialog.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../controller/salesExecutiveProvider.dart';
import '../../../../../models/customerDetailsModel.dart';
import 'dart:async';
class SubserviceAgreementExtra extends StatefulWidget {
  final CustomerDetailsModel customerData;
  final String? newfrom;
  const SubserviceAgreementExtra({super.key, required this.customerData, this.newfrom});

  @override
  State<SubserviceAgreementExtra> createState() => _SubserviceAgreementExtraState();
}

class _SubserviceAgreementExtraState extends State<SubserviceAgreementExtra> {
  Timer? _depositDebounce;
  Timer? _facilityDebounce;
  bool _isIncrementTapInProgress = false;
  bool _isFacilityTapInProgress = false;
  @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
  //     salesExPro.fetchWaterPriceByRegion(regionName: widget.customerData.region);
  //   });
  // }
  @override
  void dispose() {
    _depositDebounce?.cancel();
    _facilityDebounce?.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    var customerData = widget.customerData;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Consumer2<ServiceAgreementProviderForSE,SalesManProvider>(
        builder: (context1, value1, salesmanPro,child) {
          return SingleChildScrollView(
            child: Column(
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
                              sizedBoxWT8,
                              InkWell(
                                onTap: () {
                                },
                                child: Container(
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
                              ),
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
                            text: 'Extra Agreement',
                            fontSize: font15,
                            fontweight: wt500,
                            color: blue3F9D,
                          )
                        ],
                      ),
                      // sizedBoxHT20,
                      Consumer2<SalesExecutiveProvider, SalesManProvider>(
                        builder: (context, salesExPro, salesmanPro, child) {
                          if (salesExPro.availableDepositPrices.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return SizedBox(
                            width: double.infinity,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT8,
                                Text_Widget(
                                  text: 'Select Deposit Option',
                                  fontSize: font12,
                                  fontweight: wt600,
                                  color: grey5454,
                                ),
                                sizedBoxHT6,
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  physics: const BouncingScrollPhysics(),
                                  clipBehavior: Clip.none,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: salesExPro.availableDepositPrices.map((priceVal) {
                                      final isSelected = (salesExPro.fiveGallonBottlePrice == priceVal);
                                      final labelText =
                                          "${priceVal.toStringAsFixed(priceVal.truncateToDouble() == priceVal ? 0 : 2)} AED";
                                      return GestureDetector(
                                        onTap: () {
                                          salesExPro.selectDepositPrice(priceVal);
                                          salesmanPro.extraFiveGallonTotalPrice = salesmanPro.extraFiveGallonDepositQty * priceVal;
                                          salesmanPro.extraGrandTotal();
                                        },
                                        child: AnimatedContainer(
                                          duration: const Duration(milliseconds: 200),
                                          margin: const EdgeInsets.only(right: 8),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: isSelected ? const Color(0xFF2C3F9D) : const Color(0xFFF4F5F7),
                                            borderRadius: BorderRadius.circular(20),
                                            border: Border.all(
                                              color: isSelected
                                                  ? const Color(0xFF2C3F9D)
                                                  : const Color(0xFFE2E8F0),
                                              width: isSelected ? 1.5 : 1.0,
                                            ),
                                            boxShadow: isSelected
                                                ? [
                                              BoxShadow(
                                                color: const Color(0xFF2C3F9D).withValues(alpha: 0.25),
                                                blurRadius: 6,
                                                offset: const Offset(0, 2),
                                              )
                                            ]
                                                : null,
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                isSelected
                                                    ? Icons.check_circle_rounded
                                                    : Icons.radio_button_unchecked_rounded,
                                                size: 14,
                                                color: isSelected ? Colors.white : Colors.grey.shade500,
                                              ),
                                              const SizedBox(width: 5),
                                              Text(
                                                labelText,
                                                style: TextStyle(
                                                  color: isSelected ? Colors.white : const Color(0xFF2D3748),
                                                  fontSize: 12,
                                                  fontWeight: isSelected ? wt600 : wt500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ),
                                sizedBoxHT8,
                              ],
                            ),
                          );
                        },
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: width / 3.7,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Icon(
                                  CupertinoIcons.tag,
                                  size: 22,
                                  color: black0000,
                                ),
                                Text_Widget(
                                  text: 'Deposit',
                                  fontSize: font14,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 2.4,
                            child: Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Consumer<SalesManProvider>(
                                    builder: (context56, salesmanPro, child) {
                                      return InkWell(
                                        onTap: () async {
                                          await salesmanPro.decrementFiveGallonDeposit(context, customerData);
                                          salesmanPro.extraGrandTotal();
                                          salesmanPro.depositTextController.text =
                                              salesmanPro.extraFiveGallonDepositQty.toString();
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
                                      );
                                    }),
                                // Consumer<SalesManProvider>(
                                //     builder: (context16, salesmanPro, child) {
                                //       return Text_Widget(
                                //         text: salesmanPro.extraFiveGallonDepositQty.toString(),
                                //         fontSize: font22,
                                //         fontweight: wt500,
                                //       );
                                //     }),
                                sizedBoxWT10,
                                Consumer<SalesManProvider>(
                                    builder: (context16, salesmanPro, child) {
                                      return Container(
                                        width: 80,
                                        height: 30,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          border: Border.all(color: Colors.grey.shade300),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: TextFormField(
                                          controller: salesmanPro.depositTextController,
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          textInputAction: TextInputAction.done,
                                          decoration: const InputDecoration(
                                            border: InputBorder.none,
                                            contentPadding: EdgeInsets.zero,
                                            isDense: true,
                                          ),
                                          style: TextStyle(fontSize: font16, fontWeight: wt500),
                                          // onChanged: (value) async {
                                          //
                                          //     if (value.isEmpty) {
                                          //       await salesmanPro.setDepositQtyDirectly(context, customerData, 0);
                                          //       return;
                                          //     }
                                          //
                                          //     final int? typed = int.tryParse(value);
                                          //     if (typed == null || typed < 0) return;
                                          //
                                          //     await salesmanPro.setDepositQtyDirectly(context, customerData, typed);
                                          //     salesmanPro.depositTextController.text =
                                          //         salesmanPro.extraFiveGallonDepositQty.toString();
                                          // },
                                          onChanged: (value) {
                                            _depositDebounce?.cancel();
                                            _depositDebounce = Timer(const Duration(milliseconds: 500), () async {
                                              if (value.isEmpty) {
                                                await salesmanPro.setDepositQtyDirectly(context, customerData, 0);
                                                return;
                                              }
                                              final int? typed = int.tryParse(value);
                                              if (typed == null || typed < 0) return;
                                              await salesmanPro.setDepositQtyDirectly(context, customerData, typed, newfrom: widget.newfrom);
                                              salesmanPro.depositTextController.text =
                                                  salesmanPro.extraFiveGallonDepositQty.toString();
                                            });
                                          },
                                        ),
                                      );
                                    }),

                                sizedBoxWT10,
                                Consumer<SalesManProvider>(
                                    builder: (context56, salesmanPro, child) {
                                      return InkWell(
                                        // onTap: () async {
                                        //   await salesmanPro.incrementFiveGallonDeposit(context, customerData);
                                        //   salesmanPro.extraGrandTotal();
                                        //   salesmanPro.depositTextController.text =
                                        //       salesmanPro.extraFiveGallonDepositQty.toString();
                                        // },
                                        onTap: _isIncrementTapInProgress
                                            ? null
                                            : () async {
                                          setState(() {
                                            _isIncrementTapInProgress = true;
                                          });
                                          try {
                                            await salesmanPro.incrementFiveGallonDeposit(context, customerData, newfrom: widget.newfrom);
                                            salesmanPro.extraGrandTotal();
                                            salesmanPro.depositTextController.text =
                                                salesmanPro.extraFiveGallonDepositQty.toString();
                                          } finally {
                                            if (mounted) {
                                              setState(() {
                                                _isIncrementTapInProgress = false;
                                              });
                                            }
                                          }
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Icon(
                                  CupertinoIcons.tag,
                                  size: 22,
                                  color: black0000,
                                ),
                                Text_Widget(
                                  text: 'Facility',
                                  fontSize: font14,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: width / 2.4,
                            child: Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [

                                Consumer<SalesManProvider>(
                                    builder: (context76, salesmanPro, child) {
                                      return InkWell(
                                        onTap: () async {
                                          await salesmanPro.decrementFiveGallonFacility(context);
                                          salesmanPro.facilityTextController.text =
                                              salesmanPro.extraFiveGallonFacilityQty.toString();
                                        },
                                        child: const CircleAvatar(
                                          radius: 15,
                                          backgroundColor: blueF3FF,
                                          child: Icon(CupertinoIcons.minus, color: blue3F9D, size: 18),
                                        ),
                                      );
                                    }),


                                sizedBoxWT10,
                                Consumer<SalesManProvider>(
                                    builder: (context52, salesmanPro, child) {
                                      return Container(
                                        width: 80,
                                        height: 30,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          border: Border.all(color: Colors.grey.shade300),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: TextFormField(
                                          controller: salesmanPro.facilityTextController,
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          textInputAction: TextInputAction.done,
                                          decoration: const InputDecoration(
                                            border: InputBorder.none,
                                            contentPadding: EdgeInsets.zero,
                                            isDense: true,
                                          ),
                                          style: TextStyle(fontSize: font16, fontWeight: wt500),
                                          // onChanged: (value) async {
                                          //   if (value.isEmpty) {
                                          //     await salesmanPro.setFacilityQtyDirectly(context, 0);
                                          //     return;
                                          //   }
                                          //
                                          //   final int? typed = int.tryParse(value);
                                          //   if (typed == null || typed < 0) return;
                                          //
                                          //   await salesmanPro.setFacilityQtyDirectly(context, typed);
                                          //   salesmanPro.facilityTextController.text =
                                          //       salesmanPro.extraFiveGallonFacilityQty.toString();
                                          // },
                                          onChanged: (value) {
                                            _facilityDebounce?.cancel();
                                            _facilityDebounce = Timer(const Duration(milliseconds: 500), () async {
                                              if (value.isEmpty) {
                                                await salesmanPro.setFacilityQtyDirectly(context, 0);
                                                return;
                                              }

                                              final int? typed = int.tryParse(value);
                                              if (typed == null || typed < 0) return;

                                              await salesmanPro.setFacilityQtyDirectly(context, typed, newfrom: widget.newfrom);
                                              salesmanPro.facilityTextController.text =
                                                  salesmanPro.extraFiveGallonFacilityQty.toString();
                                            });
                                          },
                                        ),
                                      );
                                    }),
                                sizedBoxWT10,

                                Consumer<SalesManProvider>(
                                    builder: (context56, salesmanPro, child) {
                                      return InkWell(
                                        // onTap: () async {
                                        //   await salesmanPro.incrementFiveGallonFacility(context56);
                                        //   salesmanPro.facilityTextController.text =
                                        //       salesmanPro.extraFiveGallonFacilityQty.toString();
                                        // },
                                        onTap: _isFacilityTapInProgress
                                            ? null
                                            : () async {
                                          setState(() {
                                            _isFacilityTapInProgress = true;
                                          });
                                          try {
                                            await salesmanPro.incrementFiveGallonFacility(context56, newfrom: widget.newfrom);
                                            salesmanPro.facilityTextController.text =
                                                salesmanPro.extraFiveGallonFacilityQty.toString();
                                          } finally {
                                            if (mounted) {
                                              setState(() {
                                                _isFacilityTapInProgress = false;
                                              });
                                            }
                                          }
                                        },
                                        child: const CircleAvatar(
                                          radius: 15,
                                          backgroundColor: blueF3FF,
                                          child: Icon(CupertinoIcons.plus, color: blue3F9D, size: 18),
                                        ),
                                      );
                                    }),
                              ],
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
                            text: 'Total Price',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          Consumer<SalesManProvider>(
                            builder: (context57, salesmanPro, child) {
                              return Text_Widget(
                                text: '${salesmanPro.extraFiveGallonTotalPrice.toStringAsFixed(2)} AED',
                                fontSize: font16,
                                fontweight: wt600,
                                color: blue3F9D,
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,

                Consumer<SalesManProvider>(
                    builder: (context33,salesManPro,child) {
                      return ListView.builder(
                          itemCount:salesManPro.getSelectedExtraAgreementItems().length,
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context5,int index){
                            var item=salesManPro.getSelectedExtraAgreementItems()[index];
                            String saleType="";
                            int  quantity=0;
                            for (var product in customerData.products.values) {
                              if (item.productName == product.productName) {
                                saleType = product.plans;
                                quantity = product.quantity;
                                break; // Exit loop once match is found
                              }
                            }
                            // customerData.products.
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Container(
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
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                                  horizontal: 7, vertical: 6),
                                              decoration: BoxDecoration(
                                                color: greyF4F5,
                                                borderRadius: BorderRadius.circular(16),
                                              ),
                                              child: Text_Widget(
                                                text: 'Sale ${saleType=="Sale"?quantity:0}',
                                                fontSize: font11,
                                                color: Colors.black,
                                              ),
                                            ),
                                            sizedBoxWT5,
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 7, vertical: 6),
                                              decoration: BoxDecoration(
                                                color: greyF4F5,
                                                borderRadius: BorderRadius.circular(16),
                                              ),
                                              child: Text_Widget(
                                                text: 'Facility ${saleType!="Sale"?quantity:0}',
                                                fontSize: font11,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: width / 3.5,
                                          child: Consumer<MainProvider>(
                                              builder: (context, value, child) {
                                                return Row(
                                                  mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                                  children: [
                                                    const Icon(
                                                      CupertinoIcons.tag,
                                                      size: 24,
                                                      color: black0000,
                                                    ),
                                                    sizedBoxWT12,
                                                    Text_Widget(
                                                      text: item.plans,
                                                      fontSize: font16,
                                                      fontweight: wt600,
                                                    ),
                                                  ],
                                                );
                                              }),
                                        ),
                                        SizedBox(
                                          width: width / 2.4,
                                          child: Row(

                                            children: [
                                              Consumer2<SalesExecutiveProvider,SalesManProvider>(
                                                  builder: (context56, value,salesManPro, child) {
                                                    return InkWell(
                                                      onTap: (){
                                                        // SalesExecutiveProvider salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                                                        salesManPro.decrementExtraAccessoriesSale(context,item);
                                                        salesManPro.getExtraAccessoriesController(item.productId).text =
                                                            item.salesCount.toString();
                                                        // salesExPro.decrementProductQuantity(item);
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
                                                    );
                                                  }),
                                              // Text_Widget(
                                              //   text: item.salesCount.toString(),
                                              //   fontSize: font22,
                                              //   fontweight: wt500,
                                              // ),
                                              sizedBoxWT10,
                                              Container(
                                                width: 78,
                                                height: 30,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  border: Border.all(color: Colors.grey.shade300),
                                                  borderRadius: BorderRadius.circular(4),
                                                ),
                                                child: Consumer<SalesManProvider>(
                                                    builder: (context, salesManPro, child) {
                                                      return TextFormField(
                                                        controller: salesManPro.getExtraAccessoriesController(item.productId),
                                                        textAlign: TextAlign.center,
                                                        keyboardType: TextInputType.number,
                                                        textInputAction: TextInputAction.done,
                                                        decoration: const InputDecoration(
                                                          border: InputBorder.none,
                                                          contentPadding: EdgeInsets.zero,
                                                          isDense: true,
                                                        ),
                                                        style: TextStyle(fontSize: font16, fontWeight: wt500),
                                                        onChanged: (value) async {
                                                          if (value.isEmpty) {
                                                            final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                                                            salesExPro.clearLocalSerialNumbersForProduct(item.productId);
                                                            item.salesCount = 0;
                                                            salesManPro.extraGrandTotal();
                                                            salesManPro.notifyListeners();
                                                          }

                                                          final int? typed = int.tryParse(value);
                                                          if (typed == null || typed < 0) return;
                                                          if (typed == item.salesCount) return;
                                                          final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
                                                          await salesManPro.setExtraAccessoriesQtyDirectly(context, item, typed, salesExPro, newfrom: widget.newfrom);
                                                        },
                                                      );
                                                    }),
                                              ),
                                              sizedBoxWT10,
                                              Consumer2<SalesExecutiveProvider,SalesManProvider>(
                                                  builder: (context56, value,salesManPro, child) {
                                                    return InkWell(
                                                      onTap: salesManPro.isIncrementing
                                                          ? null
                                                          :() async {

                                                        // print("jdnfndsufnus  :${value.isShowingQRDialog}");
                                                        // salesManPro.incrementExtraAccessoriesSale(context,item,value);
                                                        // value.startQRScanningProcess(salesManPro.getSelectedExtraAgreementItems());
                                                        // Future.delayed(const Duration(milliseconds: 80), () {
                                                        //   value.showQRDialog(context,salesManPro.getSelectedExtraAgreementItems()).then((_) {
                                                        //   });
                                                        // });
                                                        await salesManPro.incrementExtraAccessoriesSale(
                                                          context,
                                                          item,
                                                          value,
                                                          customerData,
                                                          newfrom: widget.newfrom,
                                                        );
                                                        salesManPro.getExtraAccessoriesController(item.productId).text =
                                                            item.salesCount.toString();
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
                                          ),
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT20,
                                     Divider(
                                      color: Colors.grey.shade400,
                                      thickness: 0.8,
                                    ),
                                    Consumer2<SalesExecutiveProvider,SalesManProvider>(
                                        builder: (context58, value1,salesmanPro, child) {
                                          return SingleChildScrollView(
                                              scrollDirection: Axis.horizontal,
                                              child: Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: <Widget>[
                                              Transform.scale(
                                                scale: 1.3,
                                                child: Radio<String>(
                                                  value: 'EXCLUDING',
                                                  activeColor: blue3F9D,
                                                  groupValue: item.taxType,
                                                  onChanged: (String? value) {
                                                    salesmanPro.setExtraAccessoriesTaxType(item.productName, value!);
                                                  },
                                                ),
                                              ),
                                              Text_Widget(text: 'Excluding', fontSize: font14, fontweight: wt600),
                                              Transform.scale(
                                                scale: 1.3,
                                                child: Radio<String>(
                                                  value: 'INCLUDING',
                                                  activeColor: blue3F9D,
                                                  groupValue: item.taxType,
                                                  onChanged: (String? value) {
                                                    salesmanPro.setExtraAccessoriesTaxType(item.productName, value!);
                                                  },
                                                ),
                                              ),
                                              Text_Widget(text: 'Including', fontSize: font14, fontweight: wt600),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Sale',
                                                activeColor: blue3F9D,
                                                groupValue: item.plans,
                                                onChanged:(String? value){
                                                  salesmanPro.setExtraAccessoriesPaymentPlans(item.productName,value!);
                                                },
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Sale',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Transform.scale(
                                              scale: 1.3,
                                              child: Radio<String>(
                                                value: 'Facility',
                                                activeColor: blue3F9D,
                                                groupValue: item.plans,
                                                onChanged:(String? value){
                                                  salesmanPro.setExtraAccessoriesPaymentPlans(item.productName,value!);
                                                },
                                              ),
                                            ),
                                            Text_Widget(
                                              text: 'Facility',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),


                                            ],
                                          ));
                                        }),
                                     const Divider(
                                       color: grey9B9B,
                                       thickness: 0.85,
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: 'Total Price',
                                          fontSize: font14,
                                          fontweight: wt600,
                                        ),
                                        // Text_Widget(
                                        //   // text: '${toStringAsFixed(2)} AED',
                                        //   text: item.plans=="Sale"?
                                        //   '${(item.salesCount*item.price).toStringAsFixed(2)} AED':'0 AED',
                                        //   fontSize: font16,
                                        //   fontweight: wt600,
                                        //   color: blue3F9D,
                                        // ),
                                        Text_Widget(
                                          text: item.plans=="Sale"?
                                          '${(item.taxType == "EXCLUDING" ? item.salesCount*item.price*1.05 : item.salesCount*item.price).toStringAsFixed(2)} AED'
                                              :'0 AED',
                                          fontSize: font16,
                                          fontweight: wt600,
                                          color: blue3F9D,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );

                          });
                    }
                ),

                const SizedBox.shrink(),

                PrimaryButton_Widget(
                  text: 'Add Products +',
                  backgroundColor: blueF3FF,
                  textColor: blue3F9D,
                  width: width / 1.1,
                  fontweight: wt400,
                  onPressed: () {
                    showDialog(
                      barrierDismissible: false,
                        context: context,
                        builder: (BuildContext context58) {
                          return Dialog(
                              insetPadding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              child: ShowAddOtherProductDialogeForAddAccessories(customerData: customerData, newfrom: widget.newfrom,));
                        });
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
                            fontSize: font14,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Consumer<SalesManProvider>(
                          builder: (context23,salesManPro,child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Five Gallon - Deposit (${salesManPro.extraFiveGallonDepositQty})',
                                  fontSize: font13,
                                ),
                                Text_Widget(
                                  text: '${salesManPro.extraFiveGallonTotalPrice} AED',
                                  fontSize: font14,
                                )
                              ],
                            );
                          }
                      ),
                      sizedBoxHT5,
                      Consumer<SalesManProvider>(
                          builder: (context23,salesManPro,child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Five Gallon - Facility (${salesManPro.extraFiveGallonFacilityQty})',
                                  fontSize: font13,
                                ),
                                Text_Widget(
                                  text: '0 AED',
                                  fontSize: font14,
                                )
                              ],
                            );
                          }
                      ),
                      sizedBoxHT5,
                      Consumer<SalesManProvider>(
                          builder: (context33,salesManPro,child) {
                            return ListView.builder(
                                itemCount:salesManPro.getSelectedExtraAgreementItems().length,
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context5,int index){
                                  var item=salesManPro.getSelectedExtraAgreementItems()[index];
                                  return  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text_Widget(
                                          text: '${item.productName} - ${item.plans}(${item.salesCount})',
                                          fontSize: font13,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: '${item.plans=="Sale"?item.price*item.salesCount:0} AED',
                                        fontSize: font14,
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
                            text: 'Total ',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          Consumer2<SalesExecutiveProvider, SalesManProvider>(
                            builder: (context, salesEx, salesManPro, child) {
                              bool isExcludingTax = (customerData.customerTaxCategory == "EXCLUDING" ||
                                  (customerData.customerTaxCategory?.isEmpty ?? true)); // ← PUTHIYATHU: same check, existing pattern copy
                              double displayTotal = salesManPro.getExtraAgreementDisplayTotal(isExcludingTax); // ← PUTHIYATHU
                              return Text_Widget(
                                text: '${displayTotal.toStringAsFixed(2)} AED', // ← ithu maathram change: extraAgreementGrandTotal.toStringAsFixed → displayTotal
                                fontSize: font16,
                                fontweight: wt600,
                              );
                            },
                          ),
                          // Consumer2<SalesExecutiveProvider, SalesManProvider>(
                          //   builder: (context, salesEx, salesManPro, child) {
                          //     return Text_Widget(
                          //       text: '${salesManPro.extraAgreementGrandTotal.toStringAsFixed(2)} AED',  // Format to 2 decimal places
                          //       fontSize: font16,
                          //       fontweight: wt600,
                          //     );
                          //   },
                          // )

                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(
                  height: height*.08,
                ),
              ],
            ),
          );
        });
  }
}
