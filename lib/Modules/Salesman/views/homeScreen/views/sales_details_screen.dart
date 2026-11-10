import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
//import 'package:image/image.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/productDialogSalseMen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/invoiceScreen.dart';
import 'package:riviere/Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import 'package:riviere/Modules/Salesman/widgets/service_agreement_subscreen.dart';
import 'package:riviere/Widgets/textWidget/TextLine_widget.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/coupenRedeemedContainer_widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Driver/Dialogs/showAddOtherProductsDialog.dart';
import '../../../../Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/showCouponLeafScanDialog.dart';
import '../../../widgets/CouponListForPhoneOrderSalesDetails.dart';
import '../../../widgets/orderCancellation_ForSalesman.dart';
import '../../customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen_salesman.dart';

class SalesDetailsScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  SalesDetailsScreen(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Column(
              children: [
                SalesDetailsContainer_Widget(
                  customerData: CustomerDetailsModel.dummy(),
                  addedByPhone: addedByPhone,
                  addedById: addedById,
                  addedByName: addedByName,
                  viewFrom: '',
                ),
                sizedBoxHT10,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
                                Icon(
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
                                text: "${salesDetailsProvider.saleCount}",
                                fontSize: font22,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ],
                      ),
                      sizedBoxHT10,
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
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: salesDetailsProvider.decrementSale,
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
                                  text: '${salesDetailsProvider.saleCount!}' ??
                                      "5",
                                  fontSize: font22,
                                  fontweight: wt500,
                                ),
                                InkWell(
                                  onTap: salesDetailsProvider.incrementSale,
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
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT20,
                      Divider(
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
                          Text_Widget(
                            text: '32.5 AED',
                            fontSize: font16,
                            fontweight: wt600,
                            color: blue3F9D,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                sizedBoxHT16,
                salesDetailsProvider.is220mlServiceAgreeSelected == true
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
                                    text: '200 ml x 1 Carton',
                                    // text: '220 ml x 1 Carton',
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
                                            .unSelect220mlServiceAgree();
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
                                                .decrement220mlServiceAgreeSale,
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
                                            text: value.serviceAgreeCount
                                                .toString(),
                                            fontSize: font22,
                                            fontweight: wt500,
                                          );
                                        }),
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap: value.incrementServiceAgree,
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: <Widget>[
                                    Transform.scale(
                                      scale: 1.3,
                                      child: Radio<String>(
                                        value: 'One Time',
                                        activeColor: blue3F9D,
                                        groupValue: value.serviceAgreeValue,
                                        onChanged: value.setServiceAgreeValue,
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
                                        groupValue: value.serviceAgreeValue,
                                        onChanged: value.setServiceAgreeValue,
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
                                        groupValue: value.serviceAgreeValue,
                                        onChanged: value.setServiceAgreeValue,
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
                salesDetailsProvider.is300mlServiceAgreeSelected == true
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
                                        text: "330 ml x 24 Pcs",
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
                                                .unSelect300mlServiceAgree();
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
                                                    SalesmenHomescreenProvider>(
                                                builder:
                                                    (context, value, child) {
                                              return InkWell(
                                                onTap: value
                                                    .decrementServiceAgree300ml,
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
                                                    SalesmenHomescreenProvider>(
                                                builder:
                                                    (context, value, child) {
                                              return Text_Widget(
                                                text: value
                                                    .serviceAgree300mlCount
                                                    .toString(),
                                                fontSize: font22,
                                                fontweight: wt500,
                                              );
                                            }),
                                            Consumer<
                                                    SalesmenHomescreenProvider>(
                                                builder:
                                                    (context, value, child) {
                                              return InkWell(
                                                onTap: value
                                                    .incrementServiceAgree300ml,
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: <Widget>[
                                        Transform.scale(
                                          scale: 1.3,
                                          child: Radio<String>(
                                            value: 'One Time',
                                            activeColor: blue3F9D,
                                            groupValue:
                                                value.serviceAgree300mlValue,
                                            onChanged:
                                                value.setServiceAgree300mlValue,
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
                                            groupValue:
                                                value.serviceAgree300mlValue,
                                            onChanged:
                                                value.setServiceAgree300mlValue,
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
                                            groupValue:
                                                value.serviceAgree300mlValue,
                                            onChanged:
                                                value.setServiceAgree300mlValue,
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
                salesDetailsProvider.is500mlServiceAgreeSelected == true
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
                                            salesDetailsProvider
                                                .unSelect500mlServiceAgree();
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
                                                    SalesmenHomescreenProvider>(
                                                builder:
                                                    (context, value, child) {
                                              return InkWell(
                                                onTap: value
                                                    .decrementServiceAgree500ml,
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
                                                    SalesmenHomescreenProvider>(
                                                builder:
                                                    (context, value, child) {
                                              return Text_Widget(
                                                text: value
                                                    .serviceAgree500mlCount
                                                    .toString(),
                                                fontSize: font22,
                                                fontweight: wt500,
                                              );
                                            }),
                                            Consumer<
                                                    SalesmenHomescreenProvider>(
                                                builder:
                                                    (context, value, child) {
                                              return InkWell(
                                                onTap: value
                                                    .incrementServiceAgree500ml,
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: <Widget>[
                                        Transform.scale(
                                          scale: 1.3,
                                          child: Radio<String>(
                                            value: 'One Time',
                                            activeColor: blue3F9D,
                                            groupValue:
                                                value.serviceAgree500mlValue,
                                            onChanged:
                                                value.setServiceAgree500mlValue,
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
                                            groupValue:
                                                value.serviceAgree500mlValue,
                                            onChanged:
                                                value.setServiceAgree500mlValue,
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
                                            groupValue:
                                                value.serviceAgree500mlValue,
                                            onChanged:
                                                value.setServiceAgree500mlValue,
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
                salesDetailsProvider.is1LServiceAgreeSelected == true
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
                                        salesDetailsProvider
                                            .unSelect1LServiceAgree();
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
                                            onTap:
                                                value.decrementServiceAgree1L,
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
                                            text: value.serviceAgree1LCount
                                                .toString(),
                                            fontSize: font22,
                                            fontweight: wt500,
                                          );
                                        }),
                                        Consumer<SalesmenHomescreenProvider>(
                                            builder: (context, value, child) {
                                          return InkWell(
                                            onTap:
                                                value.incrementServiceAgree1L,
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: <Widget>[
                                    Transform.scale(
                                      scale: 1.3,
                                      child: Radio<String>(
                                        value: 'One Time',
                                        activeColor: blue3F9D,
                                        groupValue: value.serviceAgree1LValue,
                                        onChanged: value.setServiceAgree1LValue,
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
                                        groupValue: value.serviceAgree1LValue,
                                        onChanged: value.setServiceAgree1LValue,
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
                                        groupValue: value.serviceAgree1LValue,
                                        onChanged: value.setServiceAgree1LValue,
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

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    PrimaryButton_Widget(
                      text: 'Add other product +',
                      backgroundColor: blueF3FF,
                      textColor: blue3F9D,
                      width: width / 2.15,
                      fontweight: wt400,
                      fontSize: 11.66,
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return Dialog(
                              insetPadding:
                                  EdgeInsets.symmetric(horizontal: 15),
                              backgroundColor: Colors.transparent,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20.0),
                                child: Container(
                                  color: whiteF7F7,
                                  height: 420,
                                  child: SalesDetailsBottleServiceAgreement(),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ServiceAgreementSubscreen(),
                            ));
                      },
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                        decoration: BoxDecoration(
                          color: blue8ED0,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              'assets/icons/serviceAgreement_Icon.png',
                              height: 20,
                              width: 20,
                            ),
                            Text_Widget(
                              text: 'Service Agreements',
                              fontSize: 11.66,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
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
                                    CircleAvatar(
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
                CoupenRedeemedContainerWidget(),

                // dropdouwn Coupons......
                sizedBoxHT10,
                Column(
                  children: [
                    Consumer<SalesmenHomescreenProvider>(
                        builder: (context, value, child) {
                      return GestureDetector(
                        onTap: () {
                          value.toggleDropDownPh();
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 13, horizontal: 12),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: value.isDropdownPH
                                  ? BorderRadius.only(
                                      topLeft: Radius.circular(8),
                                      topRight: Radius.circular(8))
                                  : BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  "assets/icons/coupon-percent.png",
                                  height: 20,
                                  width: 20,
                                ),
                                sizedBoxWT5,
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: "Coupons",
                                        fontSize: 16,
                                        fontweight: FontWeight.w500,
                                      ),
                                      Icon(value.isDropdownPH
                                          ? Icons.keyboard_arrow_up
                                          : Icons.keyboard_arrow_down)
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    }),

                    ///coupons
                    if (salesDetailsProvider.isDropdownPH!) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 2, vertical: 0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 13),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text_Widget(
                                    text: 'Manual Coupons ',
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
                                  final isSelected = salesDetailsProvider
                                      .selectedManualCoupons
                                      .contains(index); //check if selected
                                  return GestureDetector(
                                    onTap: () {
                                      salesDetailsProvider
                                          .toggleManualCoupon(index);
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
                                          color:
                                              isSelected ? blueF3FF : whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(8),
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
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                image: const DecorationImage(
                                                  image: AssetImage(
                                                      'assets/coupen_Img.png'),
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
                                                    text: '425 AED',
                                                    fontSize: font12)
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
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 2, vertical: 0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 13),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(24),
                              bottomLeft: Radius.circular(24),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text_Widget(
                                    text: 'Digital Coupons ',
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
                                  final isSelected = salesDetailsProvider
                                      .selectedDigitalCoupons
                                      .contains(index);
                                  return GestureDetector(
                                    onTap: () {
                                      salesDetailsProvider
                                          .toggleDigitalCoupon(index);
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
                                          color:
                                              isSelected ? blueF3FF : whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(8),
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
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                image: const DecorationImage(
                                                  image: AssetImage(
                                                      'assets/coupen_Img.png'),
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
                                                    text: '425 AED',
                                                    fontSize: font12)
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
                              if (!salesDetailsProvider.isCouponGenerated)
                                PrimaryButton_Widget(
                                  text: "Generate Coupon",
                                  width: width,
                                  onPressed: () {
                                    salesDetailsProvider.generateCoupon();
                                  },
                                ),
                              if (salesDetailsProvider.isCouponGenerated) ...[
                                Divider(
                                  color: greyEBEB,
                                ),
                                Text_Widget(
                                  text: "Generated Coupon",
                                  fontSize: 12,
                                  fontweight: FontWeight.w600,
                                  color: grey5454,
                                  textAlign: TextAlign.center,
                                ),
                                CouponListWidgetPhoneOrderSalseDetailsSalseMen(
                                    context)
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                sizedBoxHT16,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 13, vertical: 13),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(23),
                  ),
                  child: Column(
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
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.2,
                                        child: Radio<String>(
                                          value: 'Cash',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Cash',
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.2,
                                        child: Radio<String>(
                                          value: 'Credit',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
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
                                ],
                              ),
                            ),
                            sizedBoxWT40,
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.2,
                                        child: Radio<String>(
                                          value: 'Card',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Card',
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: <Widget>[
                                      Transform.scale(
                                        scale: 1.2,
                                        child: Radio<String>(
                                          value: 'Coupon',
                                          activeColor: blue3F9D,
                                          groupValue: value.selectedValue,
                                          onChanged: value.setSelectedValue,
                                        ),
                                      ),
                                      Text_Widget(
                                        text: 'Coupon',
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: grey5454,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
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
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) => ShowCouponLeafScanDialog(
                                      customerData: CustomerDetailsModel.dummy(),
                                      fromWhere: 'SALESMAN',
                                    ),
                                  );
                                }),
                          ],
                        )
                      : SizedBox.shrink();
                }),
                Container(
                  margin: EdgeInsets.only(top: 16),
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
                            text: 'Order Summery ',
                            fontSize: font14,
                            fontweight: wt500,
                          ),
                        ],
                      ),
                      sizedBoxHT5,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Five Gallon Bottle ( 4 Item)',
                            fontSize: font14,
                          ),
                          Text_Widget(
                            text: '26 AED',
                            fontSize: font14,
                          ),
                        ],
                      ),
                      sizedBoxHT5,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Free of Cost ( 1 Item )',
                            fontSize: font14,
                          ),
                          Text_Widget(
                            text: '0 AED',
                            fontSize: font14,
                          ),
                        ],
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
                      sizedBoxHT5,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Mini Water Dispenser',
                            fontSize: font14,
                          ),
                          Text_Widget(
                            text: '50 AED',
                            fontSize: font14,
                          ),
                        ],
                      ),
                      sizedBoxHT5,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: '60 bottle + Cooler Coupon',
                            fontSize: font14,
                          ),
                          Text_Widget(
                            text: '420 AED',
                            fontSize: font14,
                          ),
                        ],
                      ),
                      sizedBoxHT5,
                      Divider(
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
                          Text_Widget(
                            text: '496 AED',
                            fontSize: font14,
                            fontweight: wt600,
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
                                    orderCancellation_ForSalesman(),
                              ));
                        }),
                    PrimaryButton_Widget(
                        text: 'Submit',
                        width: width / 2.2,
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => InvoiceScreen(),
                              ));
                        }),
                  ],
                ),
              ],
            ),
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

class SalesDetailsBottleServiceAgreement extends StatelessWidget {
  const SalesDetailsBottleServiceAgreement({super.key});

  @override
  Widget build(BuildContext context) {
    final homeProvider =
        Provider.of<SalesmenHomescreenProvider>(context, listen: false);

    List<String> petbottleimage = [
      'assets/petBottles/b330ml.png',
      'assets/petBottles/b330ml.png',
      "assets/petBottles/b500ml.png",
      "assets/petBottles/b1.5l.png"
    ];
    List<String> bottlename = [
      "200 ml x 1 Carton",
      "330 ml x 24 Pcs",
      "500 ml x 24 Pcs",
      "1.5 Ltr x 12 Pcs",
    ];
    List<String> bottleAmount = ["10", "10", "10", "10"];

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
                                text: 'Pet Bottles',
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
                        itemCount: bottlename.length,
                        shrinkWrap: true,
                        itemBuilder: (BuildContext context, int index) {
                          bool isSelected = saleValue
                              .selectedBottlesServiveAgree
                              .contains(index);
                          return InkWell(
                            onTap: () {
                              if (isSelected) {
                                saleValue.removeSelectedBottleServAgree(index);
                              } else {
                                if (bottlename[index] == "200 ml x 1 Carton") {
                                  print("200 ml x 1 Carton");
                                } else if (bottlename[index] ==
                                    "330 ml x 24 Pcs") {
                                  print("Clicked 330 ml x 24 Pcs");
                                } else if (bottlename[index] ==
                                    "500 ml x 24 Pcs") {
                                } else if (bottlename[index] ==
                                    "1.5 Ltr x 12 Pcs") {}
                                saleValue.addSelectedBottleServiceAgree(index);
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
                                    child: Image.asset(petbottleimage[index]),
                                  ),
                                  Text_Widget(
                                    text: bottlename[index],
                                    fontSize: font13,
                                  ),
                                  Spacer(),
                                  Text_Widget(
                                    text: '${bottleAmount[index]} AED',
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
                                    .selectedBottlesServiveAgree.isNotEmpty)
                                ? () {
                                    if (saleValue.selectedBottlesServiveAgree
                                        .contains(0)) {
                                      homeProvider.select220mlServiceAgree();
                                    }
                                    if (saleValue.selectedBottlesServiveAgree
                                        .contains(1)) {
                                      homeProvider.select300mlServiceAgree();
                                    }
                                    if (saleValue.selectedBottlesServiveAgree
                                        .contains(2)) {
                                      homeProvider.select500mlServiceAgree();
                                    }
                                    if (saleValue.selectedBottlesServiveAgree
                                        .contains(3)) {
                                      homeProvider.select1LServiceAgree();
                                    }
                                    saleValue.clearSelections();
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
