import 'package:flutter/cupertino.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/containerWidgets/fileed_emptyGallonBottlesWithBox_Widget.dart';
import '../../../../../Widgets/containerWidgets/petbottlesDropdownContainer.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class stockTranscferWithContinue2_ForStoreManager extends StatefulWidget {
  const stockTranscferWithContinue2_ForStoreManager({super.key});

  @override
  State<stockTranscferWithContinue2_ForStoreManager> createState() => _stockTranscferWithContinue2_ForStoreManagerState();
}

class _stockTranscferWithContinue2_ForStoreManagerState extends State<stockTranscferWithContinue2_ForStoreManager> {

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
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar:Appbar_Widget(title: 'Stock Transfer', onBackPressed: () {  }, height: height/12.7,),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 25,bottom: 3,top: 10),
                  child: Text_Widget(text: 'Route', fontSize: font12,fontweight: wt400,color: grey5454,),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(left: 15,right: 15,),
              height: height/20,
              width: width/1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: whiteFFFF,
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 20,right: 10,top: 10,bottom: 10),
                child: Text_Widget(text: 'Route-105', fontSize: font14,fontweight: wt400,color: black1111,),
              ),
            ),
            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15,bottom: 15),
                  child: Text_Widget(text: 'Loading', fontSize: font22,fontweight: wt500,color: black1111,),
                ),
              ],
            ),
            fileed_emptyGallonBottlesWithBox_Widget(backgroundColor: greenFFBA, data1: '200', data2: 'filledGallonBottle.png', data3: '200', smallContainerColour: greenFFD9, imageicon_1: 'package-sent.png',),
            sizedBoxHT10,
            fileed_emptyGallonBottlesWithBox_Widget(backgroundColor: greenFFBA, data1: '200', data2: 'emptyGallonBottle.png', data3: '30', smallContainerColour: greenFFD9, imageicon_1: 'package-sent.png',),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(right: 20,left: 20,top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(text: "Pet Bottles", fontSize: font16,fontweight: wt400,color: black1111,),
                  InkWell(
                    onTap: _toggleDropdown,
                    child: Icon(
                      _isDropdownVisible
                          ? Icons.arrow_circle_up_rounded
                          : Icons.arrow_circle_down_rounded,
                      color: black1111,weight: 2,
                    ),

                  ),

                ],

              ),

            ),
            if(_isDropdownVisible)
              petbottlesDropdownContainer(data1: '2',imageicon_1: 'package-sent.png',),

            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15,bottom: 15),
                  child: Text_Widget(text: 'Unloading', fontSize: font22,fontweight: wt500,color: black1111,),
                ),
              ],
            ),
            fileed_emptyGallonBottlesWithBox_Widget(backgroundColor: redD0CA, data1: '200', data2: 'filledGallonBottle.png', data3: '200', smallContainerColour: redDFDB, imageicon_1: 'package-received.png',),
            sizedBoxHT10,
            fileed_emptyGallonBottlesWithBox_Widget(backgroundColor: redD0CA, data1: '30', data2: 'emptyGallonBottle.png', data3: '30', smallContainerColour: redDFDB, imageicon_1: 'package-received.png',),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(right: 20,left: 20,top: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(text: "Pet Bottles", fontSize: font16,fontweight: wt400,color: black1111,),
                  InkWell(
                    onTap: _toggleDropdown1,
                    child: Icon(
                      _isDropdownVisible2
                          ? Icons.arrow_circle_up_rounded
                          : Icons.arrow_circle_down_rounded,
                      color: black1111,weight: 2,
                    ),

                  ),
                ],
              ),
            ),
            if(_isDropdownVisible2)
              petbottlesDropdownContainer(data1: '2',imageicon_1: 'package-received.png',),

            sizedBoxHT25,
            PrimaryButton_Widget(text: 'Continue', onPressed: () {  },height: height/18,width: 365,),
            sizedBoxWT40,
          ],
        ),
      ),
    );
  }
}
