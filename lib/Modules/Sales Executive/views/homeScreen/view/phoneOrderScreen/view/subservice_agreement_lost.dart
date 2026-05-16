import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../Constants/my_functions.dart';
import '../../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../models/customerDetailsModel.dart';

class SubserviceAgreementLost extends StatelessWidget {
  final CustomerDetailsModel customerData;
  const SubserviceAgreementLost({super.key,required this.customerData});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
                          text: 'Facility ${customerData.fiveGallonBottle!.facility+customerData.approvedFocBottles}',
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
                    text: 'Lost Agreement',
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
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          "assets/images/water_bottle.png",
                          scale: 4,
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
                    width: width / 2.4,
                    child: Consumer<SalesManProvider>(
                        builder: (context34,salesmanPro,child) {
                        return Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: (){
                                salesmanPro.decrementLostAgreement(customerData);
                                salesmanPro.lostGrandTotal();
                                salesmanPro.lostTextController.text =
                                    salesmanPro.lostDepositQuantity.toString();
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
                            //   text: salesmanPro.lostDepositQuantity.toString(),
                            //   fontSize: font22,
                            //   fontweight: wt500,
                            // ),


                            sizedBoxWT10,
                            Container(
                              width: 80,
                              height: 30,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: TextFormField(
                                controller: salesmanPro.lostTextController,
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
                                    salesmanPro.setLostQtyDirectly(customerData, 0);
                                    return;
                                  }

                                  final int? typed = int.tryParse(value);
                                  if (typed == null || typed < 0) return;

                                  salesmanPro.setLostQtyDirectly(customerData, typed);
                                  salesmanPro.lostTextController.text =
                                      salesmanPro.lostDepositQuantity.toString();
                                },
                              ),
                            ),
                            sizedBoxWT10,
                            InkWell(
                              onTap:(){
                                salesmanPro.incrementLostAgreement(customerData.fiveGallonBottle!.deposit,customerData.fiveGallonBottle!.facility,customerData.approvedFocBottles
                                    ,customerData);
                                salesmanPro.lostGrandTotal();
                                salesmanPro.lostTextController.text =
                                    salesmanPro.lostDepositQuantity.toString();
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
                      }
                    ),
                  ),
                ],
              ),
              sizedBoxHT20,
              if (customerData.approvedFocBottles > 0)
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
                          text: 'FOC',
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: (){
                                salesmanPro.decrementLostFoc(customerData);
                                salesmanPro.lostGrandTotal();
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
                              text: salesmanPro.lostFocQuantity.toString(),
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            InkWell(
                              onTap: () {
                                if (salesmanPro.lostFocQuantity >= customerData.approvedFocBottles) {
                                  showSnackbar(context, 'Cannot exceed FOC limit of ${customerData.approvedFocBottles}');
                                  return;
                                }
                                salesmanPro.incrementLostFoc(
                                  customerData.approvedFocBottles,
                                  customerData,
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
                      }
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
                    color: Colors.black,
                  ),
                  Text_Widget(
                    text: '${(customerData.fiveGallonBottle!.depositPrice)*customerData.fiveGallonBottle!.deposit} AED',
                    fontSize: font12,
                    fontweight: wt400,
                    color: Colors.black,
                  ),
                ],
              ),
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Lost Charge',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
               Consumer<SalesManProvider>(
    builder: (context24,salesmanPro,child) {
    return Text_Widget(
    text: '${salesmanPro.lostFiveGallonTotalPrice} AED',
                      fontSize: font14,
                      fontweight: wt600,
                      color: Colors.red);}),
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
                  itemCount: salesmanPro.lostAccessoriesList
                      .where((e) => e.productName != "Tissue (5pcs)")
                      .length,
                  itemBuilder: (BuildContext context23,int index){
                    var item = salesmanPro.lostAccessoriesList
                        .where((e) => e.productName != "Tissue (5pcs)")
                        .toList()[index];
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
                                width: width / 2.5,
                                child: Consumer<SalesManProvider>(
                                    builder: (context32,salesManPro,child) {
                                      return Row(
                                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          InkWell(
                                            onTap: (){
                                              salesManPro.lostDecrementAccessoriesSale(item.productId,customerData,"Lost");
                                              salesManPro.lostGrandTotal();
                                              salesManPro.getLostAccessoriesController(item.productId).text =
                                                  salesManPro.lostAccessoriesList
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
                                          sizedBoxWT5,
                                          Container(
                                            width: 75,
                                            height: 30,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              border: Border.all(color: Colors.grey.shade300),
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            child: TextFormField(
                                              controller: salesManPro.getLostAccessoriesController(item.productId),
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
                                                  salesManPro.setLostAccessoriesQtyDirectly(item.productId, 0);
                                                  return;
                                                }

                                                final int? typed = int.tryParse(value);
                                                if (typed == null || typed < 0) return;

                                                salesManPro.setLostAccessoriesQtyDirectly(item.productId, typed);

                                                salesManPro.getLostAccessoriesController(item.productId).text =
                                                    salesManPro.lostAccessoriesList
                                                        .firstWhere((e) => e.productId == item.productId)
                                                        .salesCount
                                                        .toString();
                                              },
                                            ),
                                          ),
                                          sizedBoxWT5,
                                          Consumer<SalesManProvider>(
                                              builder: (context32,salesManPro,child) {
                                                return InkWell(
                                                  onTap: (){
                                                    salesManPro.incrementAccessoriesForLostAgreement(item.productId,customerData,"Lost");
                                                    salesManPro.lostGrandTotal();
                                                    salesManPro.getLostAccessoriesController(item.productId).text =
                                                        salesManPro.lostAccessoriesList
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

              sizedBoxHT5,
              Consumer<SalesManProvider>(
                  builder: (context34,salesmanPro,child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Five Gallon - Facility (${salesmanPro.fiveGallonLostFacility})',
                          fontSize: font12,
                          fontweight: wt400,
                          color: Colors.black,
                        ),
                        Text_Widget(
                          text: '${salesmanPro.fiveGallonLostFacility*customerData.fiveGallonBottle!.depositPrice} AED',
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
                        itemCount:salesExPro.getSelectedLostAgreementItems().length,
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context5,int index){
                          var item=salesExPro.getSelectedLostAgreementItems()[index];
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
                                fontSize: font13,
                              )
                            ],
                          );

                        });
                  }
              ),
              sizedBoxHT5,
              Consumer<SalesManProvider>(
                builder: (context34, salesmanPro, child) {
                  if (salesmanPro.lostFocQuantity == 0) return const SizedBox();
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'FOC Bottle (${salesmanPro.lostFocQuantity})',
                        fontSize: font12,
                        fontweight: wt400,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text: '${salesmanPro.lostFocQuantity * customerData.fiveGallonBottle!.depositPrice} AED',
                        fontSize: font12,
                        fontweight: wt400,
                        color: Colors.black,
                      ),
                    ],
                  );
                },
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
                    text: 'Total Lost Charge ',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                  Consumer<SalesManProvider>(
                      builder: (context24,salesmanPro,child) {
                      return Text_Widget(
                        text: '${salesmanPro.lostAgreementGrandTotal} AED',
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
    );
  }
}
