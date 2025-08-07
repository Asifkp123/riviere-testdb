import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsBottle.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/invoiceScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/coupenRedeemedContainer_widget.dart';
import 'package:riviere/Widgets/textWidget/TextLine_widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Widgets/TextFormField_Widget.dart';
// import '../../../../controllers/customerDetailScreenController.dart';

class SalesDetailsScreen_salesman extends StatelessWidget {
  const SalesDetailsScreen_salesman({super.key});
  @override
  Widget build(BuildContext context) {
    final salesDetailsProvider =
        Provider.of<SalesmenHomescreenProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final TextEditingController remarksController = TextEditingController();

    return Consumer<CustomerDetailsProvider>(
        builder: (context, value1, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          backgroundColor: whiteFFFF,
          title: 'Sales Detaiasasls',
          onBackPressed: () {
            Navigator.pop(context);
          },
          height: height / 12.7,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sizedBoxHT10,
                    Row(
                      children: [
                        Text_Widget(
                          text: 'Five Gallon Bottle  ',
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Icon(
                                CupertinoIcons.tag,
                                size: 24,
                                color: black0000,
                              ),
                              Text_Widget(
                                text: 'Deposit',
                                fontSize: font16,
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
                              InkWell(
                                onTap: salesDetailsProvider
                                    .decreaseDepositQuantity,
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
                                text: '${salesDetailsProvider.depositQuantity}',
                                fontSize: font22,
                                fontweight: wt500,
                              ),
                              InkWell(
                                onTap: salesDetailsProvider
                                    .increaseDepositQuantity,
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
                                size: 24,
                                color: black0000,
                              ),
                              Text_Widget(
                                text: 'Facility',
                                fontSize: font16,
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
                              InkWell(
                                onTap: salesDetailsProvider
                                    .decreaseFacilityQuantity,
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
                                    '${salesDetailsProvider.facilityQuantity}',
                                fontSize: font22,
                                fontweight: wt500,
                              ),
                              InkWell(
                                onTap: salesDetailsProvider
                                    .increaseFacilityQuantity,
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
                        Text_Widget(
                          text: '112.5 AED',
                          fontSize: font16,
                          fontweight: wt600,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    if (!value1.isButtonClicked && value1.currentIndexEnquiry == 1)
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 16, left: 16, right: 16),
                        child: PrimaryButton_Widget(
                            text: 'Add FOC +',
                            backgroundColor: blueF3FF,
                            textColor: blue3F9D,
                            height: 41,
                            width: width / 1.1,
                            fontweight: wt400,
                            onPressed: () {
                              value1.toggleButton();
                            }),
                      ),
                    if (value1.isButtonClicked &&
                        value1.currentIndexEnquiry == 1) ...[
                      Text_Widget(
                        text: 'FOC Bottles  ',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                      sizedBoxHT5,
                      Text_Widget(
                        text: 'No.of FOC Bottles  ',
                        fontSize: font11,
                        fontweight: wt400,
                        color: grey9B9B,
                      ),
                      sizedBoxHT10,
                      Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          sizedBoxWT10,
                          Text_Widget(
                            text: '${salesDetailsProvider.facilityQuantityFoc}',
                            fontSize: font22,
                            fontweight: wt500,
                          ),
                          Spacer(),
                          InkWell(
                            onTap: salesDetailsProvider
                                .decreaseFacilityQuantityFoc,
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
                          SizedBox(
                            width: width / 27.56,
                          ),
                          InkWell(
                            onTap: salesDetailsProvider
                                .increaseFacilityQuantityFoc,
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
                      sizedBoxHT20,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text_Widget(
                          text: 'Remarks  ',
                          fontSize: font11,
                          fontweight: wt400,
                          color: grey9B9B,
                        ),
                      ),
                      TextFormField(
                        controller: remarksController,
                        decoration: InputDecoration(
                          hintText: "Remarks",
                          hintStyle: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w400,
                            fontSize: 13,
                          ),
                          filled: true,
                          fillColor: Colors.grey.withOpacity(0.10),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide.none, // No border when focused
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 12, horizontal: 15),
                          // Drop shadow effect
                        ),
                        style: TextStyle(fontSize: 16),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Remarks';
                          }
                          return null;
                        },
                      ),
                      sizedBoxHT15,
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 7),
                        child: Row(
                          children: [
                            Expanded(
                              child: SecondaryButton_Widget(
                                text: "Cancel",
                                onPressed: () {
                                  back(context);
                                },
                              ),
                            ),
                            sizedBoxWT10,
                            Expanded(
                              child: PrimaryButton_Widget(
                                text: " Request Sent",
                                onPressed: () {
                                  back(context);
                                },
                              ),
                            )
                          ],
                        ),
                      ),
                    ]
                  ],
                ),
              ),
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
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
                                                .unSelect200ml();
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
                                            Consumer<
                                                    SalesmenHomescreenProvider>(
                                                builder:
                                                    (context, value, child) {
                                              return Text_Widget(
                                                text: value.sales220mlCount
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
                                                    .unSelect300ml();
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
                                                builder:
                                                    (context, value, child) {
                                              return Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceAround,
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
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Consumer<
                                                        SalesmenHomescreenProvider>(
                                                    builder: (context, value,
                                                        child) {
                                                  return InkWell(
                                                    onTap: value
                                                        .decrement300mlSale,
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
                                                    builder: (context, value,
                                                        child) {
                                                  return Text_Widget(
                                                    text: value.sales300mlCount
                                                        .toString(),
                                                    fontSize: font22,
                                                    fontweight: wt500,
                                                  );
                                                }),
                                                Consumer<
                                                        SalesmenHomescreenProvider>(
                                                    builder: (context, value,
                                                        child) {
                                                  return InkWell(
                                                    onTap: value
                                                        .increment300mlSale,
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
                                                onChanged:
                                                    value.setSelectedValue,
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
                                                onChanged:
                                                    value.setSelectedValue,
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
                                                onChanged:
                                                    value.setSelectedValue,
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
                                                salesDetailsProvider
                                                    .unSelect500ml();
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
                                                builder:
                                                    (context, value, child) {
                                              return Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceAround,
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
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Consumer<
                                                        SalesmenHomescreenProvider>(
                                                    builder: (context, value,
                                                        child) {
                                                  return InkWell(
                                                    onTap: value
                                                        .decrement500mlSale,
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
                                                    builder: (context, value,
                                                        child) {
                                                  return Text_Widget(
                                                    text: value.sales500mlCount
                                                        .toString(),
                                                    fontSize: font22,
                                                    fontweight: wt500,
                                                  );
                                                }),
                                                Consumer<
                                                        SalesmenHomescreenProvider>(
                                                    builder: (context, value,
                                                        child) {
                                                  return InkWell(
                                                    onTap: value
                                                        .increment500mlSale,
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
                                                onChanged:
                                                    value.setSelectedValue,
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
                                                onChanged:
                                                    value.setSelectedValue,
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
                                                onChanged:
                                                    value.setSelectedValue,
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
                                            salesDetailsProvider.unSelect1L();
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
                                            Consumer<
                                                    SalesmenHomescreenProvider>(
                                                builder:
                                                    (context, value, child) {
                                              return Text_Widget(
                                                text: value.sales1LCount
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
                    salesDetailsProvider.isHotCoolDispenser == true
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
                                                .unSelectHotCoolDispenser();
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
                                                    SalesmenHomescreenProvider>(
                                                builder:
                                                    (context, value, child) {
                                              return Text_Widget(
                                                text: value
                                                    .salesHotCoolDispenser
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
                                        // Transform.scale(
                                        //   scale: 1.3,
                                        //   child: Radio<String>(
                                        //     value: 'Monthly',
                                        //     activeColor: blue3F9D,
                                        //     groupValue: value.selectedValue,
                                        //     onChanged: value.setSelectedValue,
                                        //   ),
                                        // ),
                                        // Text_Widget(
                                        //   text: 'Monthly',
                                        //   fontSize: font14,
                                        //   fontweight: wt600,
                                        // ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            ),
                          )
                        : SizedBox(),
                    salesDetailsProvider.isBottleRak == true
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
                                                .unSelectBottleRak();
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
                                                    .decrementBottleRakSale,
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
                                                text: value.salesBottleRak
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
                                                    .incrementBottleRakSale,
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
                                        // Transform.scale(
                                        //   scale: 1.3,
                                        //   child: Radio<String>(
                                        //     value: 'Monthly',
                                        //     activeColor: blue3F9D,
                                        //     groupValue: value.selectedValue,
                                        //     onChanged: value.setSelectedValue,
                                        //   ),
                                        // ),
                                        // Text_Widget(
                                        //   text: 'Monthly',
                                        //   fontSize: font14,
                                        //   fontweight: wt600,
                                        // ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            ),
                          )
                        : SizedBox(),
                    salesDetailsProvider.isMiniWaterDispenser == true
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
                                                .unselectMiniWaterDispenser();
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
                                                    .decrementMiniWaterDispenserSale,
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
                                                    .salesMiniWaterDispenser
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
                                                    .incrementMiniWaterDispenserSale,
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
                                        // Transform.scale(
                                        //   scale: 1.3,
                                        //   child: Radio<String>(
                                        //     value: 'Monthly',
                                        //     activeColor: blue3F9D,
                                        //     groupValue: value.selectedValue,
                                        //     onChanged: value.setSelectedValue,
                                        //   ),
                                        // ),
                                        // Text_Widget(
                                        //   text: 'Monthly',
                                        //   fontSize: font14,
                                        //   fontweight: wt600,
                                        // ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            ),
                          )
                        : SizedBox(),
                    salesDetailsProvider.isManualPump == true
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
                                                .unselectManualPamp();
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
                                                    .decrementManualPampSale,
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
                                                text: value.salesManualPamp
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
                                                    .incrementManualPampSale,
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
                                        // Transform.scale(
                                        //   scale: 1.3,
                                        //   child: Radio<String>(
                                        //     value: 'Monthly',
                                        //     activeColor: blue3F9D,
                                        //     groupValue: value.selectedValue,
                                        //     onChanged: value.setSelectedValue,
                                        //   ),
                                        // ),
                                        // Text_Widget(
                                        //   text: 'Monthly',
                                        //   fontSize: font14,
                                        //   fontweight: wt600,
                                        // ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            ),
                          )
                        : SizedBox(),
                    salesDetailsProvider.isTissueDoubleply == true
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
                                                .unselectTissueDoublePly();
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
                                                    .decrementTissueDoublePlySale,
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
                                                text: value.salesTissueDoublePly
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
                                                    .incrementTissueDoublePlySale,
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
                                        // Transform.scale(
                                        //   scale: 1.3,
                                        //   child: Radio<String>(
                                        //     value: 'Monthly',
                                        //     activeColor: blue3F9D,
                                        //     groupValue: value.selectedValue,
                                        //     onChanged: value.setSelectedValue,
                                        //   ),
                                        // ),
                                        // Text_Widget(
                                        //   text: 'Monthly',
                                        //   fontSize: font14,
                                        //   fontweight: wt600,
                                        // ),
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
              ),

              ///add product
              Padding(
                padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
                child: PrimaryButton_Widget(
                    text: 'Add other product  +',
                    backgroundColor: blueF3FF,
                    textColor: blue3F9D,
                    height: 41,
                    width: width / 1.1,
                    fontweight: wt400,
                    onPressed: () {
                      // showAddOtherProductDialog2(context);
                      callNext(SalesDetailsBottle(), context);
                    }),
              ),

              ///coupons redeemed
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: CoupenRedeemedContainerWidget(),
              ),

              Consumer<SalesmenHomescreenProvider>(
                  builder: (context, value, child) {
                return GestureDetector(
                  onTap: () {
                    value.toggleDropDown();
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(8),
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Coupons",
                                fontSize: 16,
                                fontweight: FontWeight.w500,
                              ),
                              Icon(value.isDropdown
                                  ? Icons.keyboard_arrow_up
                                  : Icons.keyboard_arrow_down)
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                );
              }),

              ///coupons
              if (salesDetailsProvider.isDropdown!) ...[
                Container(
                  margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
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
                              salesDetailsProvider.toggleManualCoupon(index);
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
                Container(
                  margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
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
                              salesDetailsProvider.toggleDigitalCoupon(index);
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
                        CouponListWidget(context)
                      ],
                    ],
                  ),
                ),
              ],

              Container(
                margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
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
                          text: 'Payment Type',
                          fontSize: font16,
                          fontweight: wt500,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                    sizedBoxHT20,
                    Consumer<MainProvider>(builder: (context, value, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: <Widget>[
                          Transform.scale(
                            scale: 1.3,
                            child: Radio<String>(
                              value: 'Cash',
                              activeColor: blue8ED0,
                              groupValue: value.selectedValue,
                              onChanged: value.setSelectedValue,
                            ),
                          ),
                          Text_Widget(
                            text: 'Cash',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                          sizedBoxWT50,
                          Transform.scale(
                            scale: 1.3,
                            child: Radio<String>(
                              value: 'Card',
                              activeColor: blue8ED0,
                              groupValue: value.selectedValue,
                              onChanged: value.setSelectedValue,
                            ),
                          ),
                          Text_Widget(
                            text: 'Card',
                            fontSize: font14,
                            fontweight: wt600,
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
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
                          text: '112.5 AED',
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
                          text: 'water Dispenser',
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
                    const Divider(
                      color: grey9B9B,
                      thickness: 1,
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
              Padding(
                padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
                child: PrimaryButton_Widget(
                    text: 'Submit',
                    width: width / 1.1,
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => InvoiceScreen(),
                          ));
                    }),
              ),
              sizedBoxHT20,
            ],
          ),
        ),
      );
    });
  }
}

Widget CouponListWidget(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;

  return Container(
    margin: const EdgeInsets.symmetric(vertical: 8),
    width: width,
    decoration: BoxDecoration(
      color: Colors.white,
      image: const DecorationImage(
        image: AssetImage("assets/images/bg.png"),
        fit: BoxFit.cover,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Padding(
      padding:
          EdgeInsets.symmetric(horizontal: width / 30, vertical: height / 50),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sizedBoxHT10,
                Text_Widget(
                  text: "ID - 98754258",
                  fontSize: 14,
                  fontweight: FontWeight.w400,
                  color: black1111,
                ),
                sizedBoxHT5,
                Text_Widget(
                  text: "Coupon",
                  fontSize: 36,
                  fontweight: FontWeight.w600,
                  color: black1111,
                  textOverflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 3),
                Text_Widget(
                  text: "60 5gal Bottles",
                  fontSize: 16,
                  fontweight: FontWeight.w600,
                  color: black1111,
                  textOverflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text_Widget(
                  text: "58 Coupons (Save AED 57)",

                  fontSize: 10.5,
                  fontweight: FontWeight.w400,
                  color: Colors.black54,
                  // textOverflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          // Right Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.only(right: 30),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  decoration: BoxDecoration(
                    color: Color(0xffD64700),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "10 Bottles Free",
                      color: Colors.white,
                      fontSize: 12,
                      fontweight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "420 AED",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: blue3F9D,
                ),
              ),
              Text(
                "325 AED",
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: blue3F9D,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
