import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../models/customerDetailsModel.dart';

class SubserviceAgreementCancel extends StatelessWidget {
  final CustomerDetailsModel customerData;
  const SubserviceAgreementCancel({super.key,required this.customerData});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<ServiceAgreementProviderForSalesMan>(
        builder: (context1, value3, child) {
      return Consumer<SalesmenHomescreenProvider>(
          builder: (context48, value, child) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 const Text_Widget(text: "Lost",fontSize: 16,fontweight: FontWeight.w600,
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
            sizedBoxHT10,
            if (value3.lostIsExpanded)
              Column(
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
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        InkWell(
                                          onTap: (){

                                            salesmanPro.decrementLostQuantity(customerData);
                                            salesmanPro.cancelGrandTotal(customerData);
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
                                          text: salesmanPro.lostDepositQuantity.toString(),
                                          fontSize: font22,
                                          fontweight: wt500,
                                        ),
                                        InkWell(
                                          onTap:(){
                                            salesmanPro.incrementLostQuantity(customerData.fiveGallonBottle.deposit,customerData.fiveGallonBottle.facility,customerData.approvedFocBottles,customerData);
                                            salesmanPro.cancelGrandTotal(customerData);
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
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    InkWell(
                                                      onTap: (){
                                                        salesManPro.lostDecrementAccessoriesSale(item.productId,customerData,"Cancel");
                                                        salesManPro.cancelGrandTotal(customerData);
                                                        // salesmanPro.getSelectedCancelAgreementItems(customerData,item.productId);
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
                                                              salesManPro.lostIncrementAccessoriesSale(item.productId,customerData,"Cancel");
                                                              salesManPro.cancelGrandTotal(customerData);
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
                ],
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
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: (){
                                      salesmanPro.decrementCancelQuantity(customerData.fiveGallonBottle!.depositPrice);
                                      salesmanPro.cancelGrandTotal(customerData);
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
                                    text: salesmanPro.fiveGallonCancelQuantity.toString(),
                                    fontSize: font22,
                                    fontweight: wt500,
                                  ),
                                  InkWell(
                                    onTap: (){
                                      salesmanPro.incrementCancelQuantity(customerData.fiveGallonBottle.deposit,
                                          customerData.fiveGallonBottle.facility,customerData.approvedFocBottles,
                                          customerData.fiveGallonBottle.depositPrice);
                                      salesmanPro.cancelGrandTotal(customerData);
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
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  salesManPro.decrementCancelledAccessory(item);
                                                  salesManPro.cancelGrandTotal(customerData);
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
                                                        salesManPro.incrementCancelledAccessory(item,);
                                                        salesManPro.cancelGrandTotal(customerData);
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
                        fontSize: font18,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                  sizedBoxHT10,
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
                                    fontSize: font13,color: Colors.red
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
                            text: '${salesmanPro.cancelAgreementGrandTotal} AED',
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
            Consumer<SalesManProvider>(
              builder: (context43,salesmanPro,child) {
                return TextFormField_Widget(
                  title: "Remarks",
                  keyboardType: TextInputType.multiline,
                  controller:salesmanPro.cancelRemarkController,
                  titleColor: grey9B9B,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Remarks';
                    }
                    return null;
                  },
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
        );
      });
    });
  }
}
