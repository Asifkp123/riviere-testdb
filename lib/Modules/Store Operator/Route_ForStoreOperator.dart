import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer3_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/fileed_emptyGallonBottlesWithBox_Widget.dart';
import '../../Widgets/containerWidgets/petbottlesDropdownContainer.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Store Manager/views/stockTransferScreen/view/stockTransfer3_ForStoreManager.dart';

class Route_ForStoreOperator extends StatefulWidget {
  const Route_ForStoreOperator({super.key});

  @override
  State<Route_ForStoreOperator> createState() => _Route_ForStoreOperatorState();
}

class _Route_ForStoreOperatorState extends State<Route_ForStoreOperator> {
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
      appBar: Appbar_Widget(
        title: 'Route',
        onBackPressed: () {
          Navigator.pop(context);
        },
        // onBackPressed: () {
        //   Navigator.pushReplacement(context,
        //       MaterialPageRoute(builder: (_) => RouteScreen_StoreOperator()));
        // },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8, top: 10, right: 260),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Text_Widget(
                  text: 'Route -105',
                  fontSize: font16,
                  fontweight: wt600,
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
            Padding(
              padding: const EdgeInsets.only(right: 10,left: 10),
              child: PrimaryButton_Widget(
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
            ),
            sizedBoxWT40,
          ],
        ),
      ),
    );
  }
}
