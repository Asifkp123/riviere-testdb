import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/view/StockTrandfer_StoreManager.dart';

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
import '../../../../Store Operator/stockTransfer3_ForStoreOperator.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Inventory/widgets/petbottlesDropdownContainer_sm.dart';
import '../../stockTransferScreen/view/stockTranscferWithContinue2_ForStoreManager.dart';
import '../../stockTransferScreen/view/stockTransfer3_ForStoreManager.dart';

class Route_ForStoreManager extends StatelessWidget {
  const Route_ForStoreManager({super.key});

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Route',
        onBackPressed: () {
          back(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 10, right: 260),
              child: Container(
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  color: whiteFFFF,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Text_Widget(
                    text: 'Route-105',
                    fontSize: font16,
                    fontweight: wt600,
                    color: black1111,
                  ),
                ),
              ),
            ),
            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, bottom: 15),
                  child: Text_Widget(
                    text: 'Loading',
                    fontSize: font22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: greenFFBA,
                data1: '200',
                data2: 'filledGallonBottle.png',
                data3: '200',
                smallContainerColour: greenFFD9,
                imageicon_1: 'package-sent.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: greenFFBA,
                data1: '200',
                data2: 'emptyGallonBottle.png',
                data3: '30',
                smallContainerColour: greenFFD9,
                imageicon_1: 'package-sent.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  InkWell(
                    onTap: storeManagerProvider.toggleDropdown,
                    child: storeManagerProvider.isDropdownVisible
                        ? Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: grey5454),
                      ),
                      child: const Icon(Icons.keyboard_arrow_up_rounded, color: black1111),
                    ):Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: grey5454),
                      ),
                      child: const Icon(Icons.keyboard_arrow_down, color: black1111),
                    )
                  ),
                ],
              ),
            ),
            if (storeManagerProvider.isDropdownVisible)
              const petbottlesDropdownContainer_sm(
                data1: '2',
                imageicon_1: 'assets/icons/package-sent.png', bgcolor: greenFFBA,
              ),
            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, bottom: 15),
                  child: Text_Widget(
                    text: 'Unloading',
                    fontSize: font22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: redD0CA,
                data1: '200',
                data2: 'filledGallonBottle.png',
                data3: '200',
                smallContainerColour: redDFDB,
                imageicon_1: 'package-sent.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: redD0CA,
                data1: '30',
                data2: 'emptyGallonBottle.png',
                data3: '30',
                smallContainerColour: redDFDB,
                imageicon_1: 'package-sent.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  InkWell(
                    onTap: storeManagerProvider.toggleDropdown2,
                    child:  storeManagerProvider.isDropdownVisible2 ? Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: grey5454),
                      ),
                      child: const Icon(Icons.keyboard_arrow_up_rounded, color: black1111),
                    ):Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: grey5454),
                      ),
                      child: const Icon(Icons.keyboard_arrow_down, color: black1111),
                  ),
                  ),
                ],
              ),
            ),
            if (storeManagerProvider.isDropdownVisible2)
              const petbottlesDropdownContainer_sm(
                data1: '2',
                imageicon_1: 'assets/icons/package-sent.png', bgcolor: greenFFBA,
              ),
            sizedBoxHT25,
            PrimaryButton_Widget(
              text: 'Continue',
              onPressed: () {
                // callNext(stockTransfer3_ForStoreManager(), context);
              },
              height: height / 18,
              width: 365,
            ),
            sizedBoxWT40,
          ],
        ),
      ),
    );
  }
}

