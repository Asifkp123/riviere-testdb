import 'package:flutter/cupertino.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/storeManagerProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/containerWidgets/fileed_emptyGallonBottlesWithBox_Widget.dart';
import '../../../../../Widgets/containerWidgets/petbottlesDropdownContainer.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class StockTranscferWithContinue2_ForStoreManager extends StatelessWidget {
  const StockTranscferWithContinue2_ForStoreManager({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Stock Transfer',
        onBackPressed: () {
          back(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
          child: Column(
            children: [
              Row(
                children: [
                  Text_Widget(
                    text: 'Route',
                    fontSize: font12,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                ],
              ),
              sizedBoxHT10,
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                height: height / 20,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  color: whiteFFFF,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Text_Widget(
                    text: 'Route-105',
                    fontSize: font14,
                    fontweight: wt400,
                    color: black1111,
                  ),
                ),
              ),
              sizedBoxHT15,
              _sectionHeader('Loading'),
              fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: greenFFBA,
                data1: '200',
                data2: 'filledGallonBottle.png',
                data3: '200',
                smallContainerColour: greenFFD9,
                imageicon_1: 'package-sent.png',
              ),
              sizedBoxHT10,
              fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: greenFFBA,
                data1: '200',
                data2: 'emptyGallonBottle.png',
                data3: '30',
                smallContainerColour: greenFFD9,
                imageicon_1: 'package-sent.png',
              ),
              sizedBoxHT10,
              _dropdownRow(
                context,
                'Pet Bottles',
                storeManagerProvider.isDropdownVisible,
                storeManagerProvider.toggleDropdown,
              ),
              if (storeManagerProvider.isDropdownVisible)
                petbottlesDropdownContainer(
                  data1: '2',
                  imageicon_1: 'package-sent.png',
                ),
              sizedBoxHT15,
              _sectionHeader('Unloading'),
              fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: redD0CA,
                data1: '200',
                data2: 'filledGallonBottle.png',
                data3: '200',
                smallContainerColour: redDFDB,
                imageicon_1: 'package-received.png',
              ),
              sizedBoxHT10,
              fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: redD0CA,
                data1: '30',
                data2: 'emptyGallonBottle.png',
                data3: '30',
                smallContainerColour: redDFDB,
                imageicon_1: 'package-received.png',
              ),
              sizedBoxHT10,
              _dropdownRow(
                context,
                'Pet Bottles',
                storeManagerProvider.isDropdownVisible2,
                storeManagerProvider.toggleDropdown2,
              ),
              if (storeManagerProvider.isDropdownVisible2)
                petbottlesDropdownContainer(
                  data1: '2',
                  imageicon_1: 'package-received.png',
                ),
              sizedBoxHT25,
              PrimaryButton_Widget(
                text: 'Continue',
                onPressed: () {},
                height: height / 18,
                width: 365,
              ),
              sizedBoxWT40,
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15, bottom: 15),
          child: Text_Widget(
            text: title,
            fontSize: font22,
            fontweight: wt500,
            color: black1111,
          ),
        ),
      ],
    );
  }

  Widget _dropdownRow(BuildContext context, String title, bool isVisible, VoidCallback toggle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(
            text: title,
            fontSize: font16,
            fontweight: wt400,
            color: black1111,
          ),
          InkWell(
            onTap: toggle,
            child: Icon(
              isVisible ? Icons.arrow_circle_up_rounded : Icons.arrow_circle_down_rounded,
              color: black1111,
              weight: 2,
            ),
          ),
        ],
      ),
    );
  }
}

