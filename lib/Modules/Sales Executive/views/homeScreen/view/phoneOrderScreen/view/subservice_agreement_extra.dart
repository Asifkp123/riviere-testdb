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

class SubserviceAgreementExtra extends StatelessWidget {
  final CustomerDetailsModel customerData;
  SubserviceAgreementExtra({super.key,required this.customerData});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<CreatephoneorderscreenProvider>(
        builder: (context, salesDetailsProvider, child) {
      return Consumer<ServiceAgreementProviderForSE>(
          builder: (context1, value1, child) {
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
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: greyF4F5,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text_Widget(
                                text: 'Deposit ${customerData.fiveGallonBottle!.deposit}',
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
                                text: 'Facility ${customerData.fiveGallonBottle!.deposit}',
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
                                text: 'Deposit',
                                fontSize: font14,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: width / 3.4,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Consumer<SalesManProvider>(
                                  builder: (context56, salesmanPro, child) {
                                return InkWell(
                                  onTap: salesmanPro.decrementFiveGallonDeposit,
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
                              Consumer<SalesManProvider>(
                                  builder: (context16, salesmanPro, child) {
                                return Text_Widget(
                                  text: salesmanPro.extraFiveGallonDepositQty.toString(),
                                  fontSize: font22,
                                  fontweight: wt500,
                                );
                              }),
                              Consumer<SalesManProvider>(
                                  builder: (context56, salesmanPro, child) {
                                return InkWell(
                                  onTap: salesmanPro.incrementFiveGallonDeposit,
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
                          width: width / 3.4,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Consumer<SalesManProvider>(
                                  builder: (context76, salesmanPro, child) {
                                return InkWell(
                                  onTap: salesmanPro.decrementFiveGallonFacility,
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
                              Consumer<SalesManProvider>(
                                  builder: (context52, salesmanPro, child) {
                                return Text_Widget(
                                  text: salesmanPro.extraFiveGallonFacilityQty.toString(),
                                  fontSize: font22,
                                  fontweight: wt500,
                                );
                              }),
                              Consumer<SalesManProvider>(
                                  builder: (context56, salesmanPro, child) {
                                return InkWell(
                                  onTap: salesmanPro.incrementFiveGallonFacility,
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

              Consumer<SalesExecutiveProvider>(
                  builder: (context33,salesExPro,child) {
                  return ListView.builder(
                    itemCount:salesExPro.accessoriesList.where((e) => e.isSelected).length,
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context5,int index){
                      var item=salesExPro.accessoriesList.where((e) => e.isSelected).toSet().toList()[index];
                      String saleType="";
                      int  quantity=0;
                      for (var product in customerData.products.values) {
                        if (item.productName == product.productName) {
                          saleType = product.plans;
                          quantity = product.salesCount;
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
                                SizedBox(
                                  width: width*.48,
                                  child: Text_Widget(
                                    text:item.productName,
                                    fontSize: font15,
                                    fontweight: wt500,
                                    color: blue3F9D,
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
                                  width: width / 3.7,
                                  child: Consumer<MainProvider>(
                                      builder: (context, value, child) {
                                        return Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                          children: [
                                            const Icon(
                                              CupertinoIcons.tag,
                                              size: 24,
                                              color: black0000,
                                            ),
                                            Text_Widget(
                                              text: "Sales",
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        );
                                      }),
                                ),
                                SizedBox(
                                  width: width / 3.4,
                                  child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Consumer<
                                          CreatephoneorderscreenProvider>(
                                          builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value
                                                  .decrementHotCoolDispenserSale,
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
                                      Consumer<
                                          CreatephoneorderscreenProvider>(
                                          builder: (context, value, child) {
                                            return Text_Widget(
                                              text: value.salesHotCoolDispenser
                                                  .toString(),
                                              fontSize: font22,
                                              fontweight: wt500,
                                            );
                                          }),
                                      Consumer<
                                          CreatephoneorderscreenProvider>(
                                          builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value
                                                  .incrementHotCoolDispenserSale,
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
                            const Divider(
                              color: grey9B9B,
                              thickness: 1,
                            ),
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                                  return Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Sale',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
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
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Facility',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  );
                                }),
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
                      context: context,
                      builder: (BuildContext context) {
                        return Dialog(
                            insetPadding: const EdgeInsets.symmetric(horizontal: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.0),
                            ),
                            child: const ShowAddOtherProductDialogeForAddAccessories());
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
                              fontSize: font14,
                            ),
                            Text_Widget(
                              text: '${salesManPro.extraFiveGallonTotalPrice} AED',
                              fontSize: font14,
                            )
                          ],
                        );
                      }
                    ),
                    sizedBoxHT10,
                    Consumer<SalesManProvider>(
                        builder: (context23,salesManPro,child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Five Gallon - Facility (${salesManPro.extraFiveGallonFacilityQty})',
                              fontSize: font14,
                            ),
                            Text_Widget(
                              text: '0 AED',
                              fontSize: font14,
                            )
                          ],
                        );
                      }
                    ),
                    sizedBoxHT10,
                    Consumer<SalesExecutiveProvider>(
                        builder: (context33,salesExPro,child) {
                          return ListView.builder(
                              itemCount:salesExPro.accessoriesList.where((e) => e.isSelected).length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context5,int index){
                                var item=salesExPro.accessoriesList.where((e) => e.isSelected).toSet().toList()[index];
                                return  Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Consumer<MainProvider>(builder: (context, value, child) {
                                      final productId = 'hot_cool_dispenser';
                                      final selectedType = value.getSelectedValue(productId);
                                      return Text_Widget(
                                        text: 'Hot & Cool Dispenser - $selectedType',
                                        fontSize: font14,
                                      );
                                    }),
                                    Consumer<MainProvider>(builder: (context, value, child) {
                                      final productId = 'hot_cool_dispenser';
                                      final totalSalePrice = value
                                          .getTotalSalePrice(productId)
                                          .toStringAsFixed(2);
                                      return Text_Widget(
                                        text: '$totalSalePrice AED',
                                        fontSize: font14,
                                      );
                                    }),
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
                        Consumer<MainProvider>(builder: (context, value, child) {
                          final productId =
                              'hot_cool_dispenser'; // Replace with dynamic productId
                          final totalSalePrice =
                              value.getTotalSalePrice(productId);
                          final totalFacilityPrice =
                              value.getTotalFacilityPrice(productId);
                          final total = totalSalePrice + totalFacilityPrice;
                          return Text_Widget(
                            text: '383.00 AED',
                            fontSize: font16,
                            fontweight: wt600,
                          );
                        }),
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
    });
  }
}
