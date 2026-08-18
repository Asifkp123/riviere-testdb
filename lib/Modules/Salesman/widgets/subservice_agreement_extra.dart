import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Driver/Dialogs/showAddOtherProductsDialog.dart';
import '../controllers/salesmanHomeScreenController.dart';
import '../controllers/serviceAgreementController.dart';
import '../controllers/salesManProvider.dart';
import '../views/customerScreen/views/customerAddEnquiryScreen/salesDetailsBottle.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';

class SubserviceAgreementExtra extends StatefulWidget {
  const SubserviceAgreementExtra({super.key});

  @override
  State<SubserviceAgreementExtra> createState() => _SubserviceAgreementExtraState();
}

class _SubserviceAgreementExtraState extends State<SubserviceAgreementExtra> {
  List<String> serviceimage = [
    'assets/hot&Cool Dispenser.png',
    "assets/images/bottle rak.png",
    "assets/miniwaterdispenser.png",
    "assets/manual pump.png",
    "assets/images/tissue1.png"
  ];

  List<String> servicename = [
    "Hot & Cool Dispenser",
    "Bottle Rak",
    "Mini Water Dispenser",
    "Manual Pump",
    "Tissue 1x5 150 Doubly ply"
  ];

  List<String> serviceprice = [
    "350 AED",
    "20 AED",
    "30 AED",
    "15 AED",
    "9 AED"
  ];

  int saleCount = 0;
  int paidBottlesFOC = 0;
  bool isExpanded = false;
  bool isclicked = false;
  bool isDialogVisible = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final salesExPro = Provider.of<SalesExecutiveProvider>(context, listen: false);
      salesExPro.fetchWaterPriceByRegion();
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesmenHomescreenProvider>(
        builder: (context, salesDetailsProvider, child) {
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
                                    text: 'Residence Customer',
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
                              text: 'Deposit 3',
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
                              text: 'Facility 2',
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
                            Consumer3<MainProvider, SalesManProvider, SalesExecutiveProvider>(
                                builder: (context, mainValue, salesManPro, salesExPro, child) {
                              return InkWell(
                                onTap: () async {
                                  if (mainValue.depositQuantity > 0) {
                                    mainValue.decrementDeposit();
                                    // Sync to SalesManProvider
                                    salesManPro.extraFiveGallonDepositQty = mainValue.depositQuantity;
                                    // Calculate price using selected deposit price
                                    salesManPro.extraFiveGallonTotalPrice = mainValue.depositQuantity * salesExPro.fiveGallonBottlePrice;
                                    // Recalculate grand total
                                    salesManPro.extraGrandTotal();
                                  }
                                },
                                child: CircleAvatar(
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
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return Text_Widget(
                                text: value.depositQuantity.toString(),
                                fontSize: font22,
                                fontweight: wt500,
                              );
                            }),
                            Consumer3<MainProvider, SalesManProvider, SalesExecutiveProvider>(
                                builder: (context, mainValue, salesManPro, salesExPro, child) {
                              return InkWell(
                                onTap: () async {
                                  mainValue.incrementDeposit();
                                  // Sync to SalesManProvider
                                  salesManPro.extraFiveGallonDepositQty = mainValue.depositQuantity;
                                  // Calculate price using selected deposit price
                                  salesManPro.extraFiveGallonTotalPrice = mainValue.depositQuantity * salesExPro.fiveGallonBottlePrice;
                                  // Recalculate grand total
                                  salesManPro.extraGrandTotal();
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
                  Consumer2<SalesExecutiveProvider, SalesManProvider>(
                    builder: (context, salesExPro, salesManPro, child) {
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
                                      salesManPro.extraFiveGallonTotalPrice = (salesManPro.extraFiveGallonDepositQty * priceVal).toDouble();
                                      salesManPro.extraGrandTotal();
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
                            Consumer2<MainProvider, SalesManProvider>(
                                builder: (context, mainValue, salesManPro, child) {
                              return InkWell(
                                onTap: () {
                                  if (mainValue.facilityQuantity > 0) {
                                    mainValue.decrementFacility();
                                    // Sync to SalesManProvider
                                    salesManPro.extraFiveGallonFacilityQty = mainValue.facilityQuantity;
                                    // Recalculate grand total
                                    salesManPro.extraGrandTotal();
                                  }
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
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return Text_Widget(
                                text: value.facilityQuantity.toString(),
                                fontSize: font22,
                                fontweight: wt500,
                              );
                            }),
                            Consumer2<MainProvider, SalesManProvider>(
                                builder: (context, mainValue, salesManPro, child) {
                              return InkWell(
                                onTap: () {
                                  mainValue.incrementFacility();
                                  // Sync to SalesManProvider
                                  salesManPro.extraFiveGallonFacilityQty = mainValue.facilityQuantity;
                                  // Recalculate grand total
                                  salesManPro.extraGrandTotal();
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
                      Consumer2<SalesExecutiveProvider, SalesManProvider>(
                        builder: (context, salesExPro, salesManPro, child) {
                          double calcTotal = (salesManPro.extraFiveGallonDepositQty * salesExPro.fiveGallonBottlePrice) + (salesManPro.extraFiveGallonFacilityQty * salesExPro.regionWaterPrice);
                          return Text_Widget(
                            text: '${calcTotal.toStringAsFixed(2)} AED',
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

            /// visible container
            ///
            sizedBoxHT10,
            Column(
              children: [
                salesDetailsProvider.isHotCoolDispenserSaleSelected == true
                    ? Padding(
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
                                  Text_Widget(
                                    text: 'Hot & Cool Dispenser',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  Spacer(),
                                  Text_Widget(
                                    text: '3 AED',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        salesDetailsProvider
                                            .unSelectHotCoolDispenserSale();
                                      },
                                      icon: Icon(Icons.close))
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
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value
                                                .decrementHotCoolDispenserSaleCount,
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
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return Text_Widget(
                                            text: value
                                                .salesHotCoolDispenserSaleCount
                                                .toString(),
                                            fontSize: font22,
                                            fontweight: wt500,
                                          );
                                        }),
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value
                                                .incrementHotCoolDispenserSaleCount,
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
                              Consumer<SalesmenHomescreenProvider>(
                                  builder: (context, value, child) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: <Widget>[
                                    Transform.scale(
                                      scale: 1.3,
                                      child: Radio<String>(
                                        value: 'Sale',
                                        activeColor: blue3F9D,
                                        groupValue: value.hotCoolDispenserValue,
                                        onChanged:
                                            value.setHotCoolDispenserValue,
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
                                        groupValue: value.hotCoolDispenserValue,
                                        onChanged:
                                            value.setHotCoolDispenserValue,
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
                      )
                    : SizedBox(),
                salesDetailsProvider.isBottleRakSaleSelected == true
                    ? Padding(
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
                                  Text_Widget(
                                    text: 'Bottle Rak',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  Spacer(),
                                  Text_Widget(
                                    text: '3 AED',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        salesDetailsProvider
                                            .unSelectBottleRakSale();
                                      },
                                      icon: Icon(Icons.close))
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
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value
                                                .decrementBottleRakSaleCount,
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
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return Text_Widget(
                                            text: value.salesBottleRakSaleCount
                                                .toString(),
                                            fontSize: font22,
                                            fontweight: wt500,
                                          );
                                        }),
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value
                                                .incrementBottleRakSaleCount,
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
                              Consumer<SalesmenHomescreenProvider>(
                                  builder: (context, value, child) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: <Widget>[
                                    Transform.scale(
                                      scale: 1.3,
                                      child: Radio<String>(
                                        value: 'Sale',
                                        activeColor: blue3F9D,
                                        groupValue: value.bottleRackValue,
                                        onChanged: value.setBottleRackValue,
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
                                        groupValue: value.bottleRackValue,
                                        onChanged: value.setBottleRackValue,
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
                      )
                    : SizedBox(),
                salesDetailsProvider.isMiniWaterDispenserSaleSelected == true
                    ? Padding(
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
                                  Text_Widget(
                                    text: 'Mini Water Dispenser',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  Spacer(),
                                  Text_Widget(
                                    text: '3 AED',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        salesDetailsProvider
                                            .unSelectMiniWaterDispenserSale();
                                      },
                                      icon: Icon(Icons.close))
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
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value
                                                .decrementMiniWaterDispenserSaleCount,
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
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return Text_Widget(
                                            text: value
                                                .salesMiniWaterDispenserSaleCount
                                                .toString(),
                                            fontSize: font22,
                                            fontweight: wt500,
                                          );
                                        }),
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value
                                                .incrementMiniWaterDispenserSaleCount,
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
                              Consumer<SalesmenHomescreenProvider>(
                                  builder: (context, value, child) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: <Widget>[
                                    Transform.scale(
                                      scale: 1.3,
                                      child: Radio<String>(
                                        value: 'Sale',
                                        activeColor: blue3F9D,
                                        groupValue:
                                            value.miniWaterDispenserValue,
                                        onChanged:
                                            value.setMiniWaterDispenserValue,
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
                                        groupValue:
                                            value.miniWaterDispenserValue,
                                        onChanged:
                                            value.setMiniWaterDispenserValue,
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
                      )
                    : SizedBox(),
                salesDetailsProvider.isManualPumpSaleSelected == true
                    ? Padding(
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
                                  Text_Widget(
                                    text: 'Manual Pump',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  Spacer(),
                                  Text_Widget(
                                    text: '3 AED',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        salesDetailsProvider
                                            .unSelectManualPumpSale();
                                      },
                                      icon: Icon(Icons.close))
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
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value
                                                .decrementManualPumpSaleCount,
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
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return Text_Widget(
                                            text: value.salesManualPumpSaleCount
                                                .toString(),
                                            fontSize: font22,
                                            fontweight: wt500,
                                          );
                                        }),
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value
                                                .incrementManualPumpSaleCount,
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
                              Consumer<SalesmenHomescreenProvider>(
                                  builder: (context, value, child) {
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: <Widget>[
                                    Transform.scale(
                                      scale: 1.3,
                                      child: Radio<String>(
                                        value: 'Sale',
                                        activeColor: blue3F9D,
                                        groupValue: value.manualPumpValue,
                                        onChanged: value.setManualPumpValue,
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
                                        groupValue: value.manualPumpValue,
                                        onChanged: value.setManualPumpValue,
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
                      )
                    : SizedBox(),
                salesDetailsProvider.isTissueDoubleplySaleSelected == true
                    ? Padding(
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
                                  Text_Widget(
                                    text: 'Tissue 1*5 150 double ply',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  Spacer(),
                                  Text_Widget(
                                    text: '3 AED',
                                    fontSize: font16,
                                    fontweight: wt500,
                                    color: blue3F9D,
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        salesDetailsProvider
                                            .unSelectTissueDoubleplySale();
                                      },
                                      icon: Icon(Icons.close))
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
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value
                                                .decrementTissueDoubleplySaleCount,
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
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return Text_Widget(
                                            text: value
                                                .salesTissueDoubleplySaleCount
                                                .toString(),
                                            fontSize: font22,
                                            fontweight: wt500,
                                          );
                                        }),
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value
                                                .incrementTissueDoubleplySaleCount,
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
                      )
                    : SizedBox(),
              ],
            ),
            SizedBox.shrink(),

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
                      insetPadding: EdgeInsets.symmetric(horizontal: 15),
                      backgroundColor: Colors.transparent,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20.0),
                        child: Container(
                          color: whiteF7F7,
                          height: 500,
                          child: SalesDetailsBottleServiceAgreement(),
                        ),
                      ),
                    );
                  },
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
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Five Gallon - Deposit',
                        fontSize: font14,
                      ),
                      Consumer<MainProvider>(builder: (context, value, child) {
                        final depositTotal = (value.depositQuantity * value.depositPrice);
                        return Text_Widget(
                          text: '${depositTotal.toStringAsFixed(2)} AED',
                          fontSize: font14,
                        );
                      }),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Five Gallon - Facility',
                        fontSize: font14,
                      ),
                      Consumer<MainProvider>(builder: (context, value, child) {
                        final facilityTotal = (value.facilityQuantity * value.facilityPrice);
                        return Text_Widget(
                          text: '${facilityTotal.toStringAsFixed(2)} AED',
                          fontSize: font14,
                        );
                      }),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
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
                      Consumer2<MainProvider, SalesManProvider>(builder: (context, mainValue, salesManPro, child) {
                        // Five Gallon totals (deposit + facility)
                        final fiveGallonTotal = (mainValue.depositQuantity * mainValue.depositPrice) + 
                                               (mainValue.facilityQuantity * mainValue.facilityPrice);
                        
                        // All accessory products totals - only include products with count > 0
                        final List<String> productIds = [
                          'hot_cool_dispenser',
                          'bottle_rak',
                          'mini_water_dispenser',
                          'manual_pump',
                          'tissue'
                        ];
                        
                        double accessoriesTotal = 0.0;
                        for (String productId in productIds) {
                          // Only add if product has a count > 0
                          if (mainValue.getCount(productId) > 0) {
                            accessoriesTotal += mainValue.getTotalSalePrice(productId) + 
                                               mainValue.getTotalFacilityPrice(productId);
                          }
                        }
                        
                        // Grand total
                        final grandTotal = fiveGallonTotal + accessoriesTotal;
                        
                        return Text_Widget(
                          text: '${grandTotal.toStringAsFixed(2)} AED',
                          fontSize: font16,
                          fontweight: wt600,
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 50,
            ),
          ],
        );
      });
    });
  }
}

class SalesDetailsBottleServiceAgreement extends StatelessWidget {
  const SalesDetailsBottleServiceAgreement({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider =
        Provider.of<SalesmenHomescreenProvider>(context, listen: false);
    List<String> productimage = [
      'assets/hot&Cool Dispenser.png',
      "assets/images/bottle rak.png",
      "assets/miniwaterdispenser.png",
      "assets/manual pump.png",
      "assets/Tissue.png"
    ];
    List<String> productAmount = ["350", "20", "30", "15", "9"];
    List<String> productename = [
      "Hot & Cool Dispenser",
      "Bottle Rak",
      "Mini Water Dispenser",
      "Manual Pump",
      "Tissue 1*5 150 double ply"
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Stack(
        children: [
          Consumer<SalesmenHomescreenProvider>(
            builder: (context, saleValue, child) {
              return Container(
                width: 500,
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: whiteF7F7,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Pet Bottles Section
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Row(
                            children: [
                              Text_Widget(
                                text: 'Accessories',
                                fontSize: font12,
                                color: grey5454,
                              ),
                              Spacer(),
                              IconButton(
                                  onPressed: () {
                                    back(context);
                                  },
                                  icon: Icon(Icons.close,
                                      color: Colors.black, size: 16))
                            ],
                          ),
                        ),
                      ),
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: productename.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          bool isSelected = saleValue
                              .selectedAccessoriesServiceAgree
                              .contains(index);
                          return InkWell(
                            onTap: () {
                              if (isSelected) {
                                saleValue
                                    .removeSelectedAccessoryServiceAgree(index);
                              } else {
                                saleValue
                                    .addSelectedAccessoryServiceAgree(index);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 10),
                              margin: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 5),
                              width: width / 1.1,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: isSelected ? blueF3FF : whiteFFFF,
                                border: isSelected
                                    ? Border.all(color: blue3F9D, width: 1)
                                    : null,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    height: height / 19,
                                    width: width / 8,
                                    margin: EdgeInsets.only(right: 10),
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: grey0D0D,
                                          blurRadius: 1,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                      color: whiteFFFF,
                                    ),
                                    child: Image.asset(productimage[index]),
                                  ),
                                  Text_Widget(
                                    text: productename[index],
                                    fontSize: font13,
                                  ),
                                  Spacer(),
                                  Text_Widget(
                                    text: '${productAmount[index]} AED',
                                    fontSize: font13,
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      sizedBoxHT5,
                      SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 27),
                          child: PrimaryButton_Widget(
                            text: "Continue",
                            onPressed: (saleValue
                                    .selectedAccessoriesServiceAgree.isNotEmpty)
                                ? () {
                                    if (saleValue
                                        .selectedAccessoriesServiceAgree
                                        .contains(0)) {
                                      homeProvider.selectHotCoolDispenserSale();
                                    }
                                    if (saleValue
                                        .selectedAccessoriesServiceAgree
                                        .contains(1)) {
                                      homeProvider.selectBottleRakSale();
                                    }
                                    if (saleValue
                                        .selectedAccessoriesServiceAgree
                                        .contains(2)) {
                                      homeProvider
                                          .selectMiniWaterDispenserSale();
                                    }
                                    if (saleValue
                                        .selectedAccessoriesServiceAgree
                                        .contains(3)) {
                                      homeProvider.selectManualPumpSale();
                                    }

                                    if (saleValue
                                        .selectedAccessoriesServiceAgree
                                        .contains(4)) {
                                      homeProvider.selectTissueDoubleplySale();
                                    }
                                    saleValue.clearSelectionsAccessoryAgree();
                                    Navigator.pop(context);
                                  }
                                : () {}, // Disable button if nothing is selected
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      // bottomNavigationBar: Consumer<SalesmenHomescreenController>(
      //   builder: (context, saleValue, child) {
      //     return Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 45,vertical: 8),
      //       child: PrimaryButton_Widget(
      //         text: "Continue",
      //         onPressed: (saleValue.selectedBottles.isNotEmpty || saleValue.selectedAccessories.isNotEmpty)
      //             ? () {
      //           saleValue.clearSelections();
      //           Navigator.pop(context);
      //         }
      //             : () {}, // Disable button if nothing is selected
      //       ),
      //     );
      //   },
      // ),
    );
  }
}
