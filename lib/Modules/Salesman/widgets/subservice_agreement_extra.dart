import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Driver/Dialogs/showAddOtherProductsDialog.dart';

class SubserviceAgreementExtra extends StatefulWidget {
  SubserviceAgreementExtra({super.key});

  @override
  State<SubserviceAgreementExtra> createState() =>
      _SubserviceAgreementExtraState();
}

class _SubserviceAgreementExtraState extends State<SubserviceAgreementExtra> {
  List<String> serviceimage = [
    'assets/hot&Cool Dispenser.png',
    "assets/images/cooler.png",
    "assets/images/bottle rak.png",
    "assets/miniwaterdispenser.png",
    "assets/manual pump.png"
  ];
  List<String> servicename = [
    "Hot & Cool Dispenser",
    "Cooler",
    "Bottle Rak",
    "Mini Water Dispenser",
    "Manual Pump"
  ];
  int saleCount = 0;
  int paidBottlesFOC = 0;
  bool isExpanded = false;
  bool isclicked = false;
  int visibleContainerCount = 0;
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
                        Consumer<MainProvider>(
                            builder: (context, value, child) {
                          return InkWell(
                            onTap: value.decrementDeposit,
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
                        Consumer<MainProvider>(
                            builder: (context, value, child) {
                          return InkWell(
                            onTap: value.incrementDeposit,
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
                        Consumer<MainProvider>(
                            builder: (context, value, child) {
                          print("dj soubin sahir" +
                              value.facilityQuantity.toString());
                          return InkWell(
                            onTap: value.decrementFacility,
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
                        Consumer<MainProvider>(
                            builder: (context, value, child) {
                          return InkWell(
                            onTap: value.incrementFacility,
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Total Prize',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                  Text_Widget(
                    text: '26.5 AED',
                    fontSize: font16,
                    fontweight: wt600,
                    color: blue3F9D,
                  ),
                ],
              ),
            ],
          ),
        ),
        sizedBoxHT10,
        if (visibleContainerCount > 0)
          Visibility(
            visible: visibleContainerCount >= 1,
            child: Container(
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Hot & Cool Dispenser',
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
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return InkWell(
                                onTap: value.decrementSale,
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
                                text: value.saleCount.toString(),
                                fontSize: font22,
                                fontweight: wt500,
                              );
                            }),
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return InkWell(
                                onTap: value.incrementSale,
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
                  Consumer<MainProvider>(builder: (context, value, child) {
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
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Deposit',
                            activeColor: blue3F9D,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Deposit',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        sizedBoxHT10,
        if (visibleContainerCount > 1)
          Visibility(
            visible: visibleContainerCount >= 2,
            child: Container(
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: 'Cooler',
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
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return InkWell(
                                onTap: value.decrementSale,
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
                            Text_Widget(
                              text: '$saleCount',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return InkWell(
                                onTap: value.incrementSale,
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
                  Consumer<MainProvider>(builder: (context, value, child) {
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
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Deposit',
                            activeColor: blue3F9D,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Deposit',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        sizedBoxHT10,
        if (visibleContainerCount > 2)
          Visibility(
            visible: visibleContainerCount >= 3,
            child: Container(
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "Bottle Rack",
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
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return InkWell(
                                onTap: value.decrementSale,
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
                            Text_Widget(
                              text: '$saleCount',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return InkWell(
                                onTap: value.incrementSale,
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
                  Consumer<MainProvider>(builder: (context, value, child) {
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
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Deposit',
                            activeColor: blue3F9D,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Deposit',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        sizedBoxHT10,
        if (visibleContainerCount > 3)
          Visibility(
            visible: visibleContainerCount >= 4,
            child: Container(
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "Mini Water Dispenser",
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
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return InkWell(
                                onTap: value.decrementSale,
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
                            Text_Widget(
                              text: '$saleCount',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return InkWell(
                                onTap: value.incrementSale,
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
                  Consumer<MainProvider>(builder: (context, value, child) {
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
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Deposit',
                            activeColor: blue3F9D,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Deposit',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        sizedBoxHT15,
        if (visibleContainerCount > 4)
          Visibility(
            visible: visibleContainerCount >= 5,
            child: Container(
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "Manual Pumb",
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
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return InkWell(
                                onTap: value.decrementSale,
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
                            Text_Widget(
                              text: '$saleCount',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return InkWell(
                                onTap: value.incrementSale,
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
                  Consumer<MainProvider>(builder: (context, value, child) {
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
                        Transform.scale(
                          scale: 1.3,
                          child: Radio<String>(
                            value: 'Deposit',
                            activeColor: blue3F9D,
                            groupValue: value.selectedValue,
                            onChanged: value.setSelectedValue,
                          ),
                        ),
                        Text_Widget(
                          text: 'Deposit',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          ),
        PrimaryButton_Widget(
            text: 'Add Products +',
            backgroundColor: blueF3FF,
            textColor: blue3F9D,
            height: 41,
            width: width / 1.1,
            fontweight: wt400,
            onPressed: () {
              showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return Dialog(
                      insetPadding: EdgeInsets.symmetric(horizontal: 15),
                      backgroundColor: whiteF7F7,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Container(
                        width: width,
                        decoration: BoxDecoration(
                          color: whiteF7F7,
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 10),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text_Widget(
                                    text: 'Accessories',
                                    fontSize: font12,
                                    color: grey5454,
                                    fontweight: FontWeight.w400,
                                  ),
                                ),
                              ),
                              ListView.builder(
                                  itemCount: serviceimage.length,
                                  shrinkWrap: true,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return InkWell(
                                      onTap: () {
                                        setState(() {
                                          if (visibleContainerCount < 4) {
                                            visibleContainerCount++;
                                          }
                                        });
                                        Navigator.pop(context);
                                      },
                                      child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10, horizontal: 10),
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 19, vertical: 9),
                                          width: width / 1.1,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: whiteFFFF,
                                          ),
                                          child: Row(
                                            children: [
                                              Container(
                                                  height: height / 19,
                                                  width: width / 8,
                                                  margin: EdgeInsets.only(
                                                      right: 10),
                                                  padding: EdgeInsets.all(6),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    boxShadow: const [
                                                      BoxShadow(
                                                        color: grey0D0D,
                                                        blurRadius: 1,
                                                        spreadRadius: 1,
                                                      ),
                                                    ],
                                                    color: whiteFFFF,
                                                  ),
                                                  child: Image.asset(
                                                      serviceimage[index])
                                                  //
                                                  // Image(
                                                  //   height: 30,
                                                  //   width: 30,
                                                  //   image: AssetImage(
                                                  //     serviceimage[index],
                                                  //   ),
                                                  //   fit: BoxFit.cover,
                                                  // ),
                                                  ),
                                              Text_Widget(
                                                text: servicename[index],
                                                fontSize: font12,
                                              ),
                                              Spacer(),
                                              Text_Widget(
                                                text: '0000 AED',
                                                fontSize: font12,
                                              )
                                            ],
                                          )),
                                    );
                                  }),
                            ],
                          ),
                        ),
                      ),
                    );
                  });
            }),
        sizedBoxHT15,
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
                    text: 'Summery',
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
                    text: 'Five Gallon Bottle',
                    fontSize: font14,
                  ),
                  Text_Widget(
                    text: '26 AED',
                    fontSize: font14,
                  ),
                ],
              ),
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Facility',
                    fontSize: font14,
                  ),
                  Text_Widget(
                    text: '0 AED',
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
                    text: '26 AED',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(
          height: 50,
        ),
      ],
    );
  }
}
