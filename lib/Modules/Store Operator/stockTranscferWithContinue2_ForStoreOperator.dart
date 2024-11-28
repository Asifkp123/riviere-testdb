import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer1_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer3_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/navBar_StoreOperator/navBar_storeOperator.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/fileed_emptyGallonBottlesWithBox_Widget.dart';
import '../../Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
import '../../Widgets/containerWidgets/petbottlesDropdownContainer.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class stockTranscferWithContinue2_ForStoreOperator extends StatefulWidget {
  const stockTranscferWithContinue2_ForStoreOperator({super.key});

  @override
  State<stockTranscferWithContinue2_ForStoreOperator> createState() =>
      _stockTranscferWithContinue2_ForStoreOperatorState();
}

class _stockTranscferWithContinue2_ForStoreOperatorState
    extends State<stockTranscferWithContinue2_ForStoreOperator> {
  bool _isDropdownVisible = false;

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible;
    });
  }

  bool _isDropdownVisible2 = false;

  void _toggleDropdown1() {
    setState(() {
      _isDropdownVisible2 = !_isDropdownVisible2;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      // appBar:Appbar_Widget(title: 'Stock Transfer',height: height/12.7,),
      appBar: Appbar_Widget(
        title: 'Stock Transfer',
        onBackPressed: () {
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (_) => NavBar_storeOparator()));
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 10),
              child: Row(
                children: [
                  Text_Widget(
                    text: 'Route',
                    fontSize: font12,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                ],
              ),
            ),
            sizedBoxHT5,
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              height: height / 20,
              width: width,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: whiteFFFF,
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Text_Widget(
                  text: 'Route-105',
                  fontSize: font14,
                  fontweight: wt400,
                  color: black1111,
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
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: greenFFBA,
                data1: '200',
                data2: 'filledGallonBottleNew.png',
                data3: '200',
                smallContainerColour: greenFFD9,
                imageicon_1: 'package-sent.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: greenFFBA,
                data1: '200',
                data2: 'emptyGallonBottleNew.png',
                data3: '30',
                smallContainerColour: greenFFD9,
                imageicon_1: 'package-sent.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20, top: 10),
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
                    onTap: _toggleDropdown,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          _isDropdownVisible
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: black1111,
                          weight: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (_isDropdownVisible)
              petbottlesDropdownContainer(
                imageBox: 'package-sent.png',
                backgroundColor: greenFFBA,
                icon: Icons.arrow_upward,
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
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: redD0CA,
                data1: '200',
                data2: 'filledGallonBottleNew.png',
                data3: '200',
                smallContainerColour: redDFDB,
                imageicon_1: 'package-received.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(
                backgroundColor: redD0CA,
                data1: '30',
                data2: 'emptyGallonBottleNew.png',
                data3: '30',
                smallContainerColour: redDFDB,
                imageicon_1: 'package-received.png',
              ),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(right: 20, left: 20, top: 10),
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
                    onTap: _toggleDropdown1,
                    child: CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 15,
                      child: Center(
                        child: Icon(
                          _isDropdownVisible2
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: black1111,
                          weight: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (_isDropdownVisible2)
              petbottlesDropdownContainer(
                imageBox: 'package-received.png',
                backgroundColor: redD0CA,
                icon: Icons.arrow_downward,
              ),
            sizedBoxHT25,
            PrimaryButton_Widget(
              text: 'Continue',
              onPressed: () {
                Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => stockTransfer3_ForStoreOperator()));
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
