import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Salesman/pdfGenerate/invoicePdfForSalesMan.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesManProvider.dart';

  class ServiceAgreementForSalesMan extends StatelessWidget {
    String userId,userName,userPhone;
    ServiceAgreementForSalesMan({super.key,required this.userId,required this.userName,required this.userPhone,});

    @override
    Widget build(BuildContext context) {
      var height = MediaQuery.of(context).size.height;
      var width = MediaQuery.of(context).size.width;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 8),
        child: SingleChildScrollView(
          child: Column(children: [
            Consumer2<SalesManProvider,ServiceAgreementProviderForSalesMan>(
                builder: (context23,salesManPro,serviceProvider,child) {
                return InkWell(
                  onTap: () {
                    salesManPro.selectDateDialogue(
                      context: context,
                      lastDate: DateTime.now(),
                      firstDate: DateTime(2015),
                      initialDate:DateTime.now() ,
                      iconColor: blue3F9D,
                      onDateSelected: (DateTime selectedDate) async {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                        DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                        serviceProvider.fetchServiceAgreementsForSalesMan(userId,serviceProvider.selectedServiceCategory.toUpperCase(),firstDate,endDate);
                        serviceProvider.updateSelectDateExtra(selectedDate);
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: grey5454,
                        ),
                        const SizedBox(width: 8),
                        Consumer<ServiceAgreementProviderForSalesMan>(
                            builder: (context23,serviceProvider,child) {
                            return Text(serviceProvider.selectDateExtra);
                          }
                        ),
                      ],
                    ),
                  ),
                );
              }
            ),
            sizedBoxHT10,
            Consumer<ServiceAgreementProviderForSalesMan>(
                builder: (context57, provider, child) {
                  // var filteredItems = provider.serviceAgreementsBySalesMan
                  //     .where((item) =>
                  // item.products.values.any((e) => e.productCategory == "Accessories" && e.plans == "Facility") ||
                  //     (item.fiveGallonBottle.deposit != 0 || item.fiveGallonBottle.facility != 0)
                  // )
                  //     .toList();
                  var filteredItems = provider.serviceAgreementsBySalesMan
                      .where((item) =>
                  item.products.values.any((e) => e.productCategory == "Pet Bottles") ||
                      item.products.values.any((e) => e.productCategory == "Accessories" && (e.plans == "Facility" || e.plans == "Sale")) ||
                      (item.fiveGallonBottle.deposit != 0 || item.fiveGallonBottle.facility != 0
                          || item.fiveGallonBottle.mFocExtra != 0
                          || item.fiveGallonBottle.focExtra != 0
                      ) ||
                      item.focBottles != 0 ||
                      item.mfocBottles != 0
                  )
                      .toList();
                  return filteredItems.isNotEmpty?
                  ListView.builder(
                      itemCount: filteredItems.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context58, index) {
                    var item = filteredItems[index];
                    print("Filtered items count: ${filteredItems.length}");
                    for (var item in filteredItems) {
                      print("Item: ${item.agreementType} - has 5gal: ${item.fiveGallonBottle.deposit != 0}");
                    }print(item.productStatus);
                    bool showStandByLabel =
                        item.agreementType.toUpperCase() == "EXTRA" &&
                            (item.productStatus ?? "").toString().trim() == "Stand By";
                    return InkWell(
                      onTap: () {
                        // provider.toggleExtra(index);
                        int actualIndex = provider.serviceAgreementsBySalesMan.indexOf(item);
                        provider.toggleExtra(actualIndex);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        margin: const EdgeInsets.only(bottom: 15),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(7),
                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.2),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (showStandByLabel)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                      text: "Stand By ..",
                                      fontSize: font12h,
                                      fontweight: FontWeight.w500,
                                      color: Colors.black,
                                    ),
                                  ],
                                ),
                              ),
                            item.fiveGallonBottle.deposit!=0?
                            Row(

                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                    text: "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                    fontSize: font12h,
                                    fontweight: wt400,
                                    color: Colors.black),
                                Text_Widget(
                                     text:item.agreementType=="LOST"?'0 AED':
                                     "${item.fiveGallonBottle.deposit * (item.fiveGallonBottle.depositPrice > 0 ? item.fiveGallonBottle.depositPrice : 20.0)} AED",
                                     fontSize: font12h,
                                     fontweight: wt400,
                                     color: Colors.black),
                              ],
                            ):
                            item.fiveGallonBottle.focExtra!=0?
                            Row(

                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                    text: "Five Gallon - Facility (FOC) (${item.fiveGallonBottle.focExtra})",
                                    fontSize: font12h,
                                    fontweight: wt400,
                                    color: Colors.black),
                                Text_Widget(
                                    text:"0 AED",
                                    fontSize: font12h,
                                    fontweight: wt400,
                                    color: Colors.black),
                              ],
                            ):
                            item.fiveGallonBottle.mFocExtra!=0?
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                    text: "Five Gallon - Facility (M-FOC) (${item.fiveGallonBottle.mFocExtra})",
                                    fontSize: font12h,
                                    fontweight: wt400,
                                    color: Colors.black),
                                Text_Widget(
                                    text:"0 AED",
                                    fontSize: font12h,
                                    fontweight: wt400,
                                    color: Colors.black),
                              ],
                            )
                                :const SizedBox.shrink(),
                            item.fiveGallonBottle.facility!=0?  Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                  Text_Widget(
                                      text: item.agreementType == "LOST"
                                          ? (item.fiveGallonBottle.lostFiveGallon == item.fiveGallonBottle.facility
                                          ? "0 AED"
                                          : "${(item.fiveGallonBottle.facility - item.fiveGallonBottle.lostFiveGallon) * (item.fiveGallonBottle.depositPrice > 0 ? item.fiveGallonBottle.depositPrice : 20.0)} AED")
                                          : "0 AED",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black
                                  ),
                                ],
                              ),
                            ):const SizedBox.shrink(),
                            item.focBottles!=0?  Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: "Foc Bottle (${item.focBottles})",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                  Text_Widget(
                                      text: "0 AED",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                ],
                              ),
                            ):const SizedBox.shrink(),
                            item.mfocBottles!=0?  Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: "M-Foc Bottle (${item.mfocBottles})",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                  Text_Widget(
                                      text: "0 AED",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                ],
                              ),
                            ):const SizedBox.shrink(),
                            item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().isNotEmpty?
                            Padding(
                              padding: const EdgeInsets.only(top: 5),
                              child: ListView.builder(
                                  itemCount:item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context5,int index){
                                    var productItem=item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList()[index];
                                    return




                                      Padding(
                                      padding: const EdgeInsets.symmetric(vertical:2),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text_Widget(
                                            text: '${productItem.productName}(${productItem.quantity})',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black
                                          ),
                                          Text_Widget(
                                            text: '${productItem.price*productItem.quantity} AED',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black
                                          )
                                        ],
                                      ),
                                    );

                                  }),
                            ):const SizedBox.shrink(),
                            item.products.values.where((e)=>e.productCategory == "Accessories").toList().isNotEmpty?
                            ListView.builder(
                                itemCount: item.products.values.where((e)=>e.productCategory == "Accessories").toList().length,
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context5,int index){

                                  var accessoriesItem= item.products.values.where((e)=>e.productCategory == "Accessories").toList()[index];

                                  double itemPrice = accessoriesItem.price;
                                  bool isCouponProduct = accessoriesItem.productStatus == "COUPON_PRODUCT" ||
                                      (accessoriesItem.plans != null && accessoriesItem.plans!.toUpperCase() == "COUPON") ||
                                      (accessoriesItem.agreementType.isNotEmpty && accessoriesItem.agreementType.toUpperCase() == "COUPON");

                                  if (isCouponProduct) {
                                    double couponPrice = 0.0;
                                    if (accessoriesItem.couponPrice != null && accessoriesItem.couponPrice! > 0) {
                                      couponPrice = accessoriesItem.couponPrice!;
                                    }
                                    if (couponPrice == 0.0 && item.couponData.isNotEmpty) {
                                      for (var c in item.couponData) {
                                        if (c.productId == accessoriesItem.productId && c.price > 0) {
                                          couponPrice = c.price.toDouble();
                                          break;
                                        }
                                      }
                                      if (couponPrice == 0.0) {
                                        for (var c in item.couponData) {
                                          if (c.price > 0) {
                                            couponPrice = c.price.toDouble();
                                            break;
                                          }
                                        }
                                      }
                                      if (couponPrice == 0.0) {
                                        for (var c in item.couponData) {
                                          if (c.offerPrice > 0) {
                                            couponPrice = c.offerPrice.toDouble();
                                            break;
                                          }
                                        }
                                      }
                                    }
                                    if (couponPrice == 0.0 && accessoriesItem.originalPrice != null && accessoriesItem.originalPrice! > 0 && accessoriesItem.price > 0 && accessoriesItem.price < accessoriesItem.originalPrice!) {
                                      couponPrice = accessoriesItem.price;
                                    }

                                    if (couponPrice == 0.0) {
                                      double totalBill = item.totalPrice > 0 ? item.totalPrice : item.totalBillAmount;
                                      if (totalBill > 0) {
                                        double depositAmt = (item.fiveGallonBottle.deposit != 0 && item.agreementType != "LOST")
                                            ? (item.fiveGallonBottle.deposit * (item.fiveGallonBottle.depositPrice > 0 ? item.fiveGallonBottle.depositPrice : 20.0))
                                            : 0.0;
                                        double facilityAmt = (item.fiveGallonBottle.facility != 0 && item.agreementType != "LOST")
                                            ? (item.fiveGallonBottle.facility * (item.fiveGallonBottle.facilityPrice > 0 ? item.fiveGallonBottle.facilityPrice : 7.0))
                                            : 0.0;

                                        double otherSalesAmt = 0.0;
                                        item.products.forEach((key, p) {
                                          if (p != accessoriesItem) {
                                            bool pIsCoupon = p.productStatus == "COUPON_PRODUCT" ||
                                                (p.plans != null && p.plans!.toUpperCase() == "COUPON") ||
                                                (p.agreementType.isNotEmpty && p.agreementType.toUpperCase() == "COUPON");
                                            if (!pIsCoupon && (p.plans == "Sale" || p.price > 0)) {
                                              otherSalesAmt += (p.quantity - p.lostQuantity) * p.price;
                                            }
                                          }
                                        });

                                        double petBottleAmt = 0.0;
                                        if (item.petBottleProducts != null && item.petBottleProducts!.isNotEmpty) {
                                          item.petBottleProducts!.forEach((key, val) {
                                            if (val is Map) {
                                              double pPrice = (val['PRICE'] ?? val['price'] ?? 0).toDouble();
                                              int pQty = (val['QUANTITY'] ?? val['quantity'] ?? 0) as int;
                                              petBottleAmt += pPrice * pQty;
                                            }
                                          });
                                        }

                                        double netCoupon = totalBill - (depositAmt + facilityAmt + otherSalesAmt + petBottleAmt);
                                        if (netCoupon > 0) {
                                          couponPrice = netCoupon;
                                        }
                                      }
                                    }

                                    itemPrice = couponPrice;
                                  }

                                  double displayAmount = 0.0;
                                  if (accessoriesItem.agreementType == "LOST" && accessoriesItem.lostQuantity == accessoriesItem.quantity) {
                                    displayAmount = 0.0;
                                  } else if (accessoriesItem.plans == "Sale" ||
                                      accessoriesItem.plans == "Coupon" ||
                                      accessoriesItem.plans == "COUPON" ||
                                      accessoriesItem.productStatus == "COUPON_PRODUCT" ||
                                      accessoriesItem.agreementType == "LOST" ||
                                      isCouponProduct) {
                                    displayAmount = (accessoriesItem.quantity - accessoriesItem.lostQuantity) * itemPrice;
                                  } else {
                                    displayAmount = 0.0;
                                  }

                                  return accessoriesItem.quantity!=0?
                                    Padding(
                                    padding: const EdgeInsets.only(top: 5),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text_Widget(
                                            text: '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',
                                            fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black
                                          ),
                                        ),
                                        Text_Widget(
                                            text: '${displayAmount % 1 == 0 ? displayAmount.toInt() : displayAmount.toStringAsFixed(2)} AED',
                                            fontSize: font12h,
                                            fontweight: wt400,
                                            color: Colors.black
                                        )
                                      ],
                                    ),
                                  ):const SizedBox.shrink();

                                }):const SizedBox.shrink(),
                            // Expanded content
                            if (item.isExpanded )
                              Column(
                                children: [
                                  sizedBoxHT10,
                                  const Divider(
                                    color: Colors.grey,
                                    endIndent: 3,
                                    indent: 3,
                                    thickness: 0.5,
                                  ),
                                  Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/user 2.png",
                                        scale: 3,
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Text_Widget(
                                        text: item.customerName,
                                        fontSize: font12,
                                        color: Colors.black,
                                      )
                                    ],
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.call_outlined,
                                        size: 18,
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Text_Widget(
                                        text:item.customerPhone,
                                        fontSize: font12,
                                        color: Colors.black,
                                      )
                                    ],
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/corporate_fare.png",
                                        scale: 3,
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Text_Widget(
                                        text: "${item.buildingName} - ${item.buildingNumber}",
                                        fontSize: font12,
                                        color: Colors.black,
                                        fontweight: wt400,
                                      )
                                    ],
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/Frame 15893.png",
                                            scale: 4,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: item.route,
                                            fontSize: font12,
                                            color: Colors.black,
                                            fontweight: wt400,
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/iconservice.png",
                                            scale: 4,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: item.floor,
                                            fontSize: font12,
                                            color: Colors.black,
                                            fontweight: wt400,
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/bed.png",
                                            scale: 4,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: item.roomNumber.isNotEmpty?item.roomNumber:"",
                                            fontSize: font12,
                                            color: Colors.black,
                                            fontweight: wt400,
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT16,
                                  Consumer<ServiceAgreementProviderForSalesMan>(
                                    builder: (context54,serviceProvider,child) {

                                      return serviceProvider.isGeneratePdf?const Center(
                                        child: SizedBox(
                                            height: 18,
                                            width: 18,
                                            child: Center(child: CircularProgressIndicator(color: blue2C3F,))),
                                      ):
                                        InkWell(
                                        onTap: () async {
                                          serviceProvider.isLoadingPdf(true);
                                          await ServiceAgreementsPdfExportInDb.shareServiceAgreementPdf(
                                            agreementType:item.agreementType.isNotEmpty? item.agreementType[0] + item.agreementType.substring(1).toLowerCase():"",
                                            customerData: item,
                                             serviceProvider: serviceProvider,
                                            totalAmount: item.totalPrice,
                                            userPhone: userPhone,
                                              context: context
                                          );
                                        },
                                        child: Container(
                                          height: height / 19,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(
                                                color: Colors.black, width: 0.5),
                                          ),
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/images/export.png",
                                                scale: 3,
                                              ),
                                              const SizedBox(
                                                width: 7,
                                              ),
                                              Text_Widget(
                                                text: "Share Agreement",
                                                fontSize: 13,
                                                fontweight: wt500,
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    }
                                  )
                                ],
                              ),
                            sizedBoxHT10,
                            // InkWell(
                            //   onTap: () {
                            //     value.toggle();
                            //   },
                            //   child: Container(
                            //       margin: EdgeInsets.only(top: 8),
                            //       padding: const EdgeInsets.all(4),
                            //       width: width / 1.2,
                            //       alignment: Alignment.center,
                            //       decoration: BoxDecoration(
                            //         borderRadius: BorderRadius.circular(16),
                            //         color: whitebar,
                            //       ),
                            //       child: Text_Widget(
                            //         text: value.isExpanded
                            //             ? 'Show Less'
                            //             : 'Show More',
                            //         fontSize: font9,
                            //         color: Colors.black,
                            //         fontweight: wt500,
                            //       )),
                            // ),
                          ],
                        ),
                      ),
                    );
                  })
                  :Container(
                height: height/2,
                    alignment: Alignment.center,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                    const Text_Widget(text: "No Agreements Found!", fontSize: 13,fontweight: FontWeight.w500,),
                    sizedBoxHT5,
                    // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                    sizedBoxHT15,
                                  ],
                                ),
                  );
            }),
          ]),
        ),
      );
    }
  }




  /// for driv.........

class ServiceAgreementForDriver extends StatelessWidget {
  String userId,userName,userPhone;
  ServiceAgreementForDriver({super.key,required this.userId,required this.userName,required this.userPhone,});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 8),
      child: SingleChildScrollView(
        child: Column(children: [
          Consumer2<SalesManProvider,ServiceAgreementProviderForSalesMan>(
              builder: (context23,salesManPro,serviceProvider,child) {
                return InkWell(
                  onTap: () {
                    salesManPro.selectDateDialogue(
                      context: context,
                      lastDate: DateTime.now(),
                      firstDate: DateTime(2015),
                      initialDate:DateTime.now() ,
                      iconColor: blue3F9D,
                      onDateSelected: (DateTime selectedDate) async {
                        DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                        DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                        serviceProvider.fetchServiceAgreementsForSalesMan(userId,serviceProvider.selectedServiceCategory.toUpperCase(),firstDate,endDate);
                        serviceProvider.updateSelectDateExtra(selectedDate);

                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: grey5454,
                        ),
                        const SizedBox(width: 8),
                        Consumer<ServiceAgreementProviderForSalesMan>(
                            builder: (context23,serviceProvider,child) {
                              return Text(serviceProvider.selectDateExtra);
                            }
                        ),
                      ],
                    ),
                  ),
                );
              }
          ),
          sizedBoxHT10,
          Consumer<ServiceAgreementProviderForSalesMan>(
              builder: (context57, provider, child) {
                var filteredItems = provider.serviceAgreementsBySalesMan
                    .where((item) =>
                item.products.values.any((e) => e.productCategory == "Pet Bottles") ||
                    item.products.values.any((e) => e.productCategory == "Accessories" && (e.plans == "Facility" || e.plans == "Sale")) ||
                    (item.fiveGallonBottle.deposit != 0 || item.fiveGallonBottle.facility != 0
                        || item.fiveGallonBottle.mFocExtra != 0
                        || item.fiveGallonBottle.focExtra != 0
                    ) ||
                    item.focBottles != 0 ||
                    item.mfocBottles != 0
                )
                    .toList();
                return filteredItems.isNotEmpty?
                ListView.builder(
                    itemCount: filteredItems.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context58, index) {
                      var item = filteredItems[index];
                      return InkWell(
                        onTap: () {
                          // provider.toggleExtra(index);
                          int actualIndex = provider.serviceAgreementsBySalesMan.indexOf(item);
                          provider.toggleExtra(actualIndex);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          margin: const EdgeInsets.only(bottom: 15),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(7),
                            boxShadow: [
                              BoxShadow(
                                color: grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              item.fiveGallonBottle.deposit!=0?  Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                  Text_Widget(
                                      text:item.agreementType=="LOST"?'0 AED':
                                      "${item.fiveGallonBottle.deposit * (item.fiveGallonBottle.depositPrice > 0 ? item.fiveGallonBottle.depositPrice : 20.0)} AED",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black),
                                ],
                              ):const SizedBox.shrink(),
                              item.fiveGallonBottle.facility!=0?  Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text: "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                    Text_Widget(
                                        text: item.agreementType == "LOST"
                                            ? "${item.fiveGallonBottle.facility * (item.fiveGallonBottle.depositPrice > 0 ? item.fiveGallonBottle.depositPrice : 20.0)} AED"
                                            : "0 AED",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                  ],
                                ),
                              ):const SizedBox.shrink(),
                              item.focBottles!=0?  Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text: "Foc Bottle (${item.focBottles})",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                    Text_Widget(
                                        text: "0 AED",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                  ],
                                ),
                              ):const SizedBox.shrink(),
                              item.mfocBottles!=0?  Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                        text: "M-Foc Bottle (${item.mfocBottles})",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                    Text_Widget(
                                        text: "0 AED",
                                        fontSize: font12h,
                                        fontweight: wt400,
                                        color: Colors.black),
                                  ],
                                ),
                              ):const SizedBox.shrink(),
                              item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().isNotEmpty?
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: ListView.builder(
                                    itemCount:item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().length,
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemBuilder: (BuildContext context5,int index){
                                      var productItem=item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList()[index];
                                      return  Padding(
                                        padding: const EdgeInsets.symmetric(vertical:2),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                                text: '${productItem.productName}(${productItem.quantity})',
                                                fontSize: font12h,
                                                fontweight: wt400,
                                                color: Colors.black
                                            ),
                                            Text_Widget(
                                                text: '${productItem.price*productItem.quantity} AED',
                                                fontSize: font12h,
                                                fontweight: wt400,
                                                color: Colors.black
                                            )
                                          ],
                                        ),
                                      );

                                    }),
                              ):const SizedBox.shrink(),
                              item.products.values.where((e)=>e.productCategory == "Accessories").toList().isNotEmpty?
                              ListView.builder(
                                  itemCount: item.products.values.where((e)=>e.productCategory == "Accessories").toList().length,
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context5,int index){
                                     var accessoriesItem= item.products.values.where((e)=>e.productCategory == "Accessories").toList()[index];

                                      double itemPrice = accessoriesItem.price;
                                      bool isCouponProduct = accessoriesItem.productStatus == "COUPON_PRODUCT" ||
                                          (accessoriesItem.plans != null && accessoriesItem.plans!.toUpperCase() == "COUPON") ||
                                          (accessoriesItem.agreementType.isNotEmpty && accessoriesItem.agreementType.toUpperCase() == "COUPON");

                                      if (isCouponProduct) {
                                        double couponPrice = 0.0;
                                        if (accessoriesItem.couponPrice != null && accessoriesItem.couponPrice! > 0) {
                                          couponPrice = accessoriesItem.couponPrice!;
                                        }
                                        if (couponPrice == 0.0 && item.couponData.isNotEmpty) {
                                          for (var c in item.couponData) {
                                            if (c.productId == accessoriesItem.productId && c.price > 0) {
                                              couponPrice = c.price.toDouble();
                                              break;
                                            }
                                          }
                                          if (couponPrice == 0.0) {
                                            for (var c in item.couponData) {
                                              if (c.price > 0) {
                                                couponPrice = c.price.toDouble();
                                                break;
                                              }
                                            }
                                          }
                                          if (couponPrice == 0.0) {
                                            for (var c in item.couponData) {
                                              if (c.offerPrice > 0) {
                                                couponPrice = c.offerPrice.toDouble();
                                                break;
                                              }
                                            }
                                          }
                                        }
                                        if (couponPrice == 0.0 && accessoriesItem.originalPrice != null && accessoriesItem.originalPrice! > 0 && accessoriesItem.price > 0 && accessoriesItem.price < accessoriesItem.originalPrice!) {
                                          couponPrice = accessoriesItem.price;
                                        }

                                        if (couponPrice == 0.0) {
                                          double totalBill = item.totalPrice > 0 ? item.totalPrice : item.totalBillAmount;
                                          if (totalBill > 0) {
                                            double depositAmt = (item.fiveGallonBottle.deposit != 0 && item.agreementType != "LOST")
                                                ? (item.fiveGallonBottle.deposit * (item.fiveGallonBottle.depositPrice > 0 ? item.fiveGallonBottle.depositPrice : 20.0))
                                                : 0.0;
                                            double facilityAmt = (item.fiveGallonBottle.facility != 0 && item.agreementType != "LOST")
                                                ? (item.fiveGallonBottle.facility * (item.fiveGallonBottle.facilityPrice > 0 ? item.fiveGallonBottle.facilityPrice : 7.0))
                                                : 0.0;

                                            double otherSalesAmt = 0.0;
                                            item.products.forEach((key, p) {
                                              if (p != accessoriesItem) {
                                                bool pIsCoupon = p.productStatus == "COUPON_PRODUCT" ||
                                                    (p.plans != null && p.plans!.toUpperCase() == "COUPON") ||
                                                    (p.agreementType.isNotEmpty && p.agreementType.toUpperCase() == "COUPON");
                                                if (!pIsCoupon && (p.plans == "Sale" || p.price > 0)) {
                                                  otherSalesAmt += (p.quantity - p.lostQuantity) * p.price;
                                                }
                                              }
                                            });

                                            double petBottleAmt = 0.0;
                                            if (item.petBottleProducts != null && item.petBottleProducts!.isNotEmpty) {
                                              item.petBottleProducts!.forEach((key, val) {
                                                if (val is Map) {
                                                  double pPrice = (val['PRICE'] ?? val['price'] ?? 0).toDouble();
                                                  int pQty = (val['QUANTITY'] ?? val['quantity'] ?? 0) as int;
                                                  petBottleAmt += pPrice * pQty;
                                                }
                                              });
                                            }

                                            double netCoupon = totalBill - (depositAmt + facilityAmt + otherSalesAmt + petBottleAmt);
                                            if (netCoupon > 0) {
                                              couponPrice = netCoupon;
                                            }
                                          }
                                        }

                                        itemPrice = couponPrice;
                                      }

                                      double displayAmount = 0.0;
                                      if (accessoriesItem.agreementType == "LOST" && accessoriesItem.lostQuantity == accessoriesItem.quantity) {
                                        displayAmount = 0.0;
                                      } else if (accessoriesItem.plans == "Sale" ||
                                          accessoriesItem.plans == "Coupon" ||
                                          accessoriesItem.plans == "COUPON" ||
                                          accessoriesItem.productStatus == "COUPON_PRODUCT" ||
                                          accessoriesItem.agreementType == "LOST" ||
                                          isCouponProduct) {
                                        displayAmount = (accessoriesItem.quantity - accessoriesItem.lostQuantity) * itemPrice;
                                      } else {
                                        displayAmount = 0.0;
                                      }

                                     return  accessoriesItem.quantity!=0?
                                     Padding(
                                       padding: const EdgeInsets.only(top: 5),
                                       child: Row(
                                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                         children: [
                                           Expanded(
                                             child: Text_Widget(
                                                 text: '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',
                                                 fontSize: font12h,
                                                 fontweight: wt400,
                                                 color: Colors.black
                                             ),
                                           ),
                                           Text_Widget(
                                               text: '${displayAmount % 1 == 0 ? displayAmount.toInt() : displayAmount.toStringAsFixed(2)} AED',
                                               fontSize: font12h,
                                               fontweight: wt400,
                                               color: Colors.black
                                           )
                                         ],
                                       ),
                                     ):const SizedBox.shrink();
                                  }):const SizedBox.shrink(),
                              // Expanded content
                              if (item.isExpanded )
                                Column(
                                  children: [
                                    sizedBoxHT10,
                                    const Divider(
                                      color: Colors.grey,
                                      endIndent: 3,
                                      indent: 3,
                                      thickness: 0.5,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/user 2.png",
                                          scale: 3,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.customerName,
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.call_outlined,
                                          size: 18,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text:item.customerPhone,
                                          fontSize: font12,
                                          color: Colors.black,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/corporate_fare.png",
                                          scale: 3,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "${item.buildingName} - ${item.buildingNumber}",
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/Frame 15893.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: item.route,
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/iconservice.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: item.floor,
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/bed.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 5,
                                            ),
                                            Text_Widget(
                                              text: item.roomNumber.isNotEmpty?item.roomNumber:"",
                                              fontSize: font12,
                                              color: Colors.black,
                                              fontweight: wt400,
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT16,
                                    Consumer<ServiceAgreementProviderForSalesMan>(
                                        builder: (context54,serviceProvider,child) {

                                          return serviceProvider.isGeneratePdf?Center(
                                            child: const SizedBox(
                                                height: 18,
                                                width: 18,
                                                child: Center(child: CircularProgressIndicator(color: blue2C3F,))),
                                          ):
                                          InkWell(
                                            onTap: () async {
                                              serviceProvider.isLoadingPdf(true);
                                              await ServiceAgreementsPdfExportInDb.shareServiceAgreementPdf(
                                                  agreementType:item.agreementType.isNotEmpty? item.agreementType[0] + item.agreementType.substring(1).toLowerCase():"",
                                                  customerData: item,
                                                  serviceProvider: serviceProvider,
                                                  totalAmount: item.totalPrice,
                                                  userPhone: userPhone,
                                                  context: context
                                              );
                                            },
                                            child: Container(
                                              height: height / 19,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius: BorderRadius.circular(10),
                                                border: Border.all(
                                                    color: Colors.black, width: 0.5),
                                              ),
                                              child:Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Image.asset(
                                                    "assets/images/export.png",
                                                    scale: 3,
                                                  ),
                                                  const SizedBox(
                                                    width: 7,
                                                  ),
                                                  Text_Widget(
                                                    text: "Share Agreement",
                                                    fontSize: 13,
                                                    fontweight: wt500,
                                                  )
                                                ],
                                              ),
                                            ),
                                          );
                                        }
                                    )
                                  ],
                                ),
                              sizedBoxHT10,
                              // InkWell(
                              //   onTap: () {
                              //     value.toggle();
                              //   },
                              //   child: Container(
                              //       margin: EdgeInsets.only(top: 8),
                              //       padding: const EdgeInsets.all(4),
                              //       width: width / 1.2,
                              //       alignment: Alignment.center,
                              //       decoration: BoxDecoration(
                              //         borderRadius: BorderRadius.circular(16),
                              //         color: whitebar,
                              //       ),
                              //       child: Text_Widget(
                              //         text: value.isExpanded
                              //             ? 'Show Less'
                              //             : 'Show More',
                              //         fontSize: font9,
                              //         color: Colors.black,
                              //         fontweight: wt500,
                              //       )),
                              // ),
                            ],
                          ),
                        ),
                      );
                    })
                    :Container(
                  height: height/2,
                  alignment: Alignment.center,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text_Widget(text: "No Agreements Found!", fontSize: 13,fontweight: FontWeight.w500,),
                      sizedBoxHT5,
                      // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                      sizedBoxHT15,
                    ],
                  ),
                );
              }),
        ]),
      ),
    );
  }
}
