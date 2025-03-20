import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/InvoiceScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/orderCancellation_ForSalesman.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/service_agreement_subscreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/showAddOtherProductsDialog.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/coupenRedeemedContainer_widget.dart';
import 'package:riviere/Widgets/textWidget/TextLine_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../models/customerDetailsModel.dart';

class SalesDetailsScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final CustomerDetailsModel customerData;
  SalesDetailsScreen({super.key, required this.customerData,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final salesDetailProvider = Provider.of<SalesExecutiveProvider>(context);
    final salesDetailsProvider = Provider.of<CreatephoneorderscreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sales Details',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Column(
            children: [
              SalesDetailsContainer_Widget(customerData: customerData,addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,),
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
                      children: [
                        Text_Widget(
                          text: 'Five Gallon Bottle ',
                          fontSize: font16,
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
                            children: [
                              const Icon(
                                CupertinoIcons.tag,
                                size: 24,
                                color: black0000,
                              ),
                              sizedBoxWT20,
                              Text_Widget(
                                text: 'Sale',
                                fontSize: font16,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Text_Widget(
                              text: customerData.requiredBottles.toString(),
                              // text: "${salesDetailsProvider.saleCount}",
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              CupertinoIcons.tag,
                              size: 24,
                              color: black0000,
                            ),
                            sizedBoxWT20,
                            Text_Widget(
                              text: 'Return',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 107,
                          child: Consumer<SalesManProvider>(
                            builder: (context34,salesManPro,child) {
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: salesManPro.decrementSale,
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
                                    text:
                                        '${salesManPro.saleCount}',
                                    fontSize: font22,
                                    fontweight: wt500,
                                  ),
                                  InkWell(
                                    onTap: salesManPro.incrementSale,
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
                      thickness: 1,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Total Price',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Consumer2<SalesManProvider,SalesExecutiveProvider>(
                          builder: (context23,salesManPro,saleExPro,child) {
                            return Text_Widget(
                              text: "20 AED",
                              fontSize: font16,
                              fontweight: wt600,
                              color: blue3F9D,
                            );
                          }
                        ),
                      ],
                    )
                  ],
                ),
              ),
              sizedBoxHT16,
              salesDetailsProvider.is220mlselected == true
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: '220 ml x 1 Carton',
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
                                      salesDetailsProvider.unSelect200ml();
                                    },
                                    icon: Icon(Icons.close))
                              ],
                            ),
                            sizedBoxHT20,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                      Consumer<CreatephoneorderscreenProvider>(
                                          builder: (context, value, child) {
                                        return InkWell(
                                          onTap: value.decrement220mlSale,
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
                                      Consumer<CreatephoneorderscreenProvider>(
                                          builder: (context, value, child) {
                                        return Text_Widget(
                                          text:
                                              value.sales220mlCount.toString(),
                                          fontSize: font22,
                                          fontweight: wt500,
                                        );
                                      }),
                                      Consumer<CreatephoneorderscreenProvider>(
                                          builder: (context, value, child) {
                                        return InkWell(
                                          onTap: value.increment220mlSale,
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
                                builder: (context58, value, child) {
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: <Widget>[
                                  Transform.scale(
                                    scale: 1.25,
                                    child: Radio<String>(
                                      value: 'One Time',
                                      activeColor: blue3F9D,
                                      groupValue: value.selectedValue,
                                      onChanged: value.setSelectedValue,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: 'One Time',
                                    fontSize: font13,
                                    fontweight: wt600,
                                  ),
                                  Transform.scale(
                                    scale: 1.25,
                                    child: Radio<String>(
                                      value: 'Weekly',
                                      activeColor: blue3F9D,
                                      groupValue: value.selectedValue,
                                      onChanged: value.setSelectedValue,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: 'Weekly',
                                    fontSize: font13,
                                    fontweight: wt600,
                                  ),
                                  Transform.scale(
                                    scale: 1.25,
                                    child: Radio<String>(
                                      value: 'Monthly',
                                      activeColor: blue3F9D,
                                      groupValue: value.selectedValue,
                                      onChanged: value.setSelectedValue,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: 'Monthly',
                                    fontSize: font13,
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
              salesDetailsProvider.is300mlselected == true
                  ? Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Stack(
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: '330 ml x 24 Pcs',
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
                                          salesDetailsProvider.unSelect300ml();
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
                                          Consumer<
                                                  CreatephoneorderscreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value.decrement300mlSale,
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
                                              text: value.sales300mlCount
                                                  .toString(),
                                              fontSize: font22,
                                              fontweight: wt500,
                                            );
                                          }),
                                          Consumer<
                                                  CreatephoneorderscreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value.increment300mlSale,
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'One Time',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'One Time',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Weekly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Weekly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Monthly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Monthly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  : SizedBox(),
              salesDetailsProvider.is500mlselected == true
                  ? Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Stack(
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: '500 ml x 24 Pcs',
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
                                          salesDetailsProvider.unSelect500ml();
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
                                          Consumer<
                                                  CreatephoneorderscreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value.decrement500mlSale,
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
                                              text: value.sales500mlCount
                                                  .toString(),
                                              fontSize: font22,
                                              fontweight: wt500,
                                            );
                                          }),
                                          Consumer<
                                                  CreatephoneorderscreenProvider>(
                                              builder: (context, value, child) {
                                            return InkWell(
                                              onTap: value.increment500mlSale,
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'One Time',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'One Time',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Weekly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Weekly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                      Transform.scale(
                                        scale: 1.3,
                                        child: Radio<String>(
                                          value: 'Monthly',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Monthly',
                                        fontSize: font14,
                                        fontweight: wt600,
                                      ),
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  : SizedBox(),
              salesDetailsProvider.is1Lselected == true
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: '1.5 Ltr x 12 Pcs',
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
                                      salesDetailsProvider.unSelect1L();
                                    },
                                    icon: Icon(Icons.close))
                              ],
                            ),
                            sizedBoxHT20,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                      Consumer<CreatephoneorderscreenProvider>(
                                          builder: (context, value, child) {
                                        return InkWell(
                                          onTap: value.decrement1LSale,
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
                                      Consumer<CreatephoneorderscreenProvider>(
                                          builder: (context, value, child) {
                                        return Text_Widget(
                                          text: value.sales1LCount.toString(),
                                          fontSize: font22,
                                          fontweight: wt500,
                                        );
                                      }),
                                      Consumer<CreatephoneorderscreenProvider>(
                                          builder: (context, value, child) {
                                        return InkWell(
                                          onTap: value.increment1LSale,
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: <Widget>[
                                  Transform.scale(
                                    scale: 1.3,
                                    child: Radio<String>(
                                      value: 'One Time',
                                      activeColor: blue3F9D,
                                      groupValue: value.selectedValue,
                                      onChanged: value.setSelectedValue,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: 'One Time',
                                    fontSize: font14,
                                    fontweight: wt600,
                                  ),
                                  Transform.scale(
                                    scale: 1.3,
                                    child: Radio<String>(
                                      value: 'Weekly',
                                      activeColor: blue3F9D,
                                      groupValue: value.selectedValue,
                                      onChanged: value.setSelectedValue,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: 'Weekly',
                                    fontSize: font14,
                                    fontweight: wt600,
                                  ),
                                  Transform.scale(
                                    scale: 1.3,
                                    child: Radio<String>(
                                      value: 'Monthly',
                                      activeColor: blue3F9D,
                                      groupValue: value.selectedValue,
                                      onChanged: value.setSelectedValue,
                                    ),
                                  ),
                                  Text_Widget(
                                    text: 'Monthly',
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
              SizedBox(
                height: 45,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: PrimaryButton_Widget(
                          text: 'Add other product +',
                          backgroundColor: blueF3FF,
                          textColor: blue3F9D,
                          width: width / 2.15,
                          height: 50,
                          fontweight: wt400,
                          fontSize: font13,
                          onPressed: () {
                            showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return Dialog(
                                      insetPadding:
                                          EdgeInsets.symmetric(horizontal: 15),
                                      // backgroundColor: whiteF7F7,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20.0),
                                      ),
                                      child: ShowAddOtherProductDialoge());
                                });
                          }),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: Consumer<SalesManProvider>(
                        builder: (context23,salesmanPro,child) {
                          return InkWell(
                            onTap: () {
                              salesmanPro.setReturnAccessoriesList(customerData);
                              salesmanPro.clearExtraAgreementControllers();
                              salesmanPro.clearReturnControllers();
                              callNext(ServiceAgreementSubscreen(customerData: customerData,), context);
                            },
                            child: PrimaryButtonWithIcon_Widget(
                                text: 'Service Agreements',
                                image: 'assets/icons/serviceAgreement_Icon.png',
                                backgroundColor: blue8ED0,
                                fontSize: font12,
                                fontweight: wt400,
                                width: width / 2.5,
                                height: 50,
                                onPressed: () {}),
                          );
                        }
                      ),
                    ),
                  ],
                ),
              ),
              salesDetailsProvider.showServiveAgreementUpdate == true
                  ? Column(
                      children: [
                        sizedBoxHT15,
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 11, vertical: 23),
                          decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(24)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "Service Agreement",
                                    fontSize: 15,
                                    color: blue3F9D,
                                    fontweight: wt500,
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 11, vertical: 6),
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: blue3F9D, width: 0.5),
                                        borderRadius:
                                            BorderRadius.circular(11)),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/pdf_Img.png",
                                          scale: 2.3,
                                        ),
                                        sizedBoxWT3,
                                        Text_Widget(
                                          text: "Download PDF",
                                          fontSize: 15,
                                          color: blue3F9D,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                children: [
                                  Text_Widget(
                                    text: "Existing Agreement Upgraded",
                                    fontSize: 13,
                                    color: black0000,
                                    fontweight: wt400,
                                  ),
                                  sizedBoxWT5,
                                  const CircleAvatar(
                                    radius: 7,
                                    backgroundColor: greenE100,
                                    child: Center(
                                      child: Icon(
                                        Icons.check,
                                        size: 10,
                                        color: whiteFFFF,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  : SizedBox(),
              const CoupenRedeemedContainerWidget(),
              sizedBoxHT16,
              Container(
                // margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Coupons ',
                          fontSize: font16,
                          fontweight: wt500,
                          color: blue3F9D,
                        )
                      ],
                    ),
                    GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: 4,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 0,
                        crossAxisSpacing: 0,
                      ),
                      itemBuilder: (context, index) {
                        final isSelected = salesDetailProvider
                            .selectedManualCoupons
                            .contains(index); //check if selected
                        return GestureDetector(
                          onTap: () {
                            salesDetailProvider.toggleManualCoupon(index);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 8),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(26),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: isSelected ? blueF3FF : whiteFFFF,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: isSelected
                                        ? blue8ED0
                                        : Colors.transparent),
                                boxShadow: const [
                                  BoxShadow(
                                    color: grey0D0D,
                                    blurRadius: 1,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: height / 13,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      image: const DecorationImage(
                                        image:
                                            AssetImage('assets/coupen_Img.png'),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  sizedBoxHT3,
                                  Row(
                                    children: [
                                      Text_Widget(
                                          text: '60 bottle + Cooler',
                                          fontSize: font12),
                                    ],
                                  ),
                                  sizedBoxHT3,
                                  Row(
                                    children: [
                                      Text_Widget(
                                        text: '420 AED',
                                        fontSize: font12,
                                        fontweight: wt500,
                                      ),
                                      sizedBoxWT5,
                                      TextLine_Widget(
                                          text: '425 AED', fontSize: font12)
                                    ],
                                  ),
                                  sizedBoxHT3,
                                  Row(
                                    children: [
                                      Text_Widget(
                                        text: '10 Gallon Free',
                                        fontSize: font10,
                                        color: greenC759,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              sizedBoxHT16,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(23),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Payment Type ',
                          fontSize: font16,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    Consumer<MainProvider>(builder: (context55, value, child) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Consumer<SalesManProvider>(
                            builder: (context32,salesmanPro,child) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.2,
                                        child: Radio<String>(
                                          value: 'Cash',
                                          activeColor: blue8ED0,
                                          groupValue: salesmanPro.selectedSalePaymentType,
                                          onChanged: salesmanPro.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Cash',
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: grey5454,
                                      ),
                                      sizedBoxWT20,
                                      Transform.scale(
                                        scale: 1.2,
                                        child: Radio<String>(
                                          value: 'Credit',
                                          activeColor: blue8ED0,
                                          groupValue: salesmanPro.selectedSalePaymentType,
                                          onChanged: salesmanPro.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Credit',
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                Row(
                                 children: [
                                   Transform.scale(
                                     scale: 1.2,
                                     child: Radio<String>(
                                       value: 'Card',
                                       activeColor: blue8ED0,
                                       groupValue: salesmanPro.selectedSalePaymentType,
                                       onChanged: salesmanPro.setSelectedValue,
                                     ),
                                   ),
                                   Text_Widget(
                                     text: 'Card',
                                     fontSize: font14,
                                     fontweight: wt600,
                                     color: grey5454,
                                   ),
                                   sizedBoxWT20,
                                   Transform.scale(
                                     scale: 1.2,
                                     child: Radio<String>(
                                       value: 'Coupon',
                                       activeColor: blue8ED0,
                                       groupValue: salesmanPro.selectedSalePaymentType,
                                       onChanged: salesmanPro.setSelectedValue,
                                     ),
                                   ),
                                   Text_Widget(
                                     text: 'Coupon',
                                     fontSize: font14,
                                     fontweight: wt600,
                                     color: grey5454,
                                   ),
                                 ],
                               )
                                ],
                              );
                            }
                          ),

                        ],
                      );
                    }),
                  ],
                ),
              ),
              Consumer<MainProvider>(builder: (context, value, child) {
                return value.selectedValue == 'Coupon'
                    ? Column(
                        children: [
                          sizedBoxHT20,
                          PrimaryButtonWithIcon_Widget(
                              text: 'Scan Barcode and Redeem',
                              image: 'assets/icons/barcodeAndRedeem_Icon.png',
                              iconColor: blue3F9D,
                              textColor: blue3F9D,
                              backgroundColor: blueF3FF,
                              fontSize: font12,
                              fontweight: wt400,
                              width: width / 1.1,
                              onPressed: () {}),
                        ],
                      )
                    : const SizedBox.shrink();
              }),
              Container(
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    sizedBoxHT3,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Order Summary ',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    Consumer<SalesManProvider>(
                      builder: (context12,salesManPro,child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Water (${salesManPro.saleCount} Item)',
                              fontSize: font14,
                            ),
                            Text_Widget(
                              text:"${customerData.customerPrice*salesManPro.saleCount} AED",
                              fontSize: font14,
                            ),
                          ],
                        );
                      }
                    ),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius: BorderRadius.circular(26)),
                          child: Text_Widget(
                            text: 'Other Items',
                            fontSize: font10,
                            color: blue3F9D,
                          ),
                        ),
                      ],
                    ),
                    Consumer<SalesManProvider>(
                        builder: (context23,salesManPro,child) {
                          return salesManPro.extraFiveGallonDepositQty!=0?
                            Row(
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
                          ):const SizedBox.shrink();
                        }
                    ),
                    sizedBoxHT10,
                    Consumer<SalesManProvider>(
                        builder: (context23,salesManPro,child) {
                          return salesManPro.extraFiveGallonFacilityQty!=0?
                            Row(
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
                          ):const SizedBox.shrink();
                        }
                    ),
                    sizedBoxHT10,
                    Consumer<SalesExecutiveProvider>(
                        builder: (context33,salesExPro,child) {
                          return ListView.builder(
                              itemCount:salesExPro.extraAgreementAccessoriesList.where((e) => e.isSelected).length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context5,int index){
                                var item=salesExPro.extraAgreementAccessoriesList.where((e) => e.isSelected).toSet().toList()[index];
                                return  Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text_Widget(
                                      text: '${item.productName} - ${item.plans}(${item.salesCount})',
                                      fontSize: font14,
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
                      thickness: 1,
                    ),
                    sizedBoxHT3,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: 'Total',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        Consumer2<SalesManProvider,SalesExecutiveProvider>(
                          builder: (context23,saleManPro,saleExPro,child) {
                            return Text_Widget(
                             text: "${customerData.customerPrice*saleManPro.saleCount+saleExPro.extraAgreementAccessoriesList
                                  .where((product) => product.isSelected)
                                  .map((item) => item.price * item.salesCount)
                                  .fold(0.0, (total, price) => total + price)} AED",                              fontSize: font14,
                              fontweight: wt600,
                            );
                          }
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SecondaryButton_Widget(
                      width: width / 2.2,
                      text: 'Cancel Order',
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  orderCancellation_ForSaleExecutive(),
                            ));
                      }),
                  Consumer2<SalesManProvider,SalesExecutiveProvider>(
                    builder: (context32,salesManProvider,salesExPro,child) {
                      return PrimaryButton_Widget(
                          text: 'Submit',
                          width: width / 2.2,
                          onPressed: () {
                            if(salesManProvider.selectedSalePaymentType.isNotEmpty){
                              salesManProvider.extraGrandTotal();
                              salesManProvider.addDailySales(customerData,'9876543210','Fazil','8590022047');
                              callNextReplacement(InvoiceScreenSE(), context);
                            }else{
                              salesExPro.showSnackbar(context, "Please select payment type");
                            }
                          });
                    }
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible:
          false, // Prevents closing the dialog by tapping outside
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            color: whiteF7F7,
            width: 400,
            padding: EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  "assets/images/Comfirm_Successfull.gif",
                  scale: 7,
                ),
                Text(
                  'Successfully Delivered ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 10),
                Text_Widget(
                  text: 'Please Confirm Payment Received ',
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  '196.5 AED',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 29,
                  ),
                ),
                SizedBox(height: 7),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Share Invoice',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                          text: 'Confirm',
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
