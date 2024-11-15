import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer1_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer3_ForStoreOperator.dart';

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
  State<stockTranscferWithContinue2_ForStoreOperator> createState() => _stockTranscferWithContinue2_ForStoreOperatorState();
}

class _stockTranscferWithContinue2_ForStoreOperatorState extends State<stockTranscferWithContinue2_ForStoreOperator> {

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
        title: 'Stock Transfer',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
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
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(backgroundColor: greenFFBA, data1: '200', data2: 'filledGallonBottle.png', data3: '200', smallContainerColour: greenFFD9, imageicon_1: 'package-sent.png',),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: fileed_emptyGallonBottlesWithBox_Widget(backgroundColor: greenFFBA, data1: '200', data2: 'emptyGallonBottle.png', data3: '30', smallContainerColour: greenFFD9, imageicon_1: 'package-sent.png',),
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.only(right: 20,left: 20,top: 10),
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 25, bottom: 3, top: 10),
                          child: Text_Widget(
                            text: 'Route',
                            fontSize: font12,
                            fontweight: wt400,
                            color: grey5454,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: height / 20,
                      width: width / 1,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                        color: whiteFFFF,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 20, right: 10, top: 10, bottom: 10),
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
                    (
                        backgroundColor: greenFFBA,
                        data1: '200',
                        data2: 'filledGallonBottle.png',
                        data3: '200',
                        smallContainerColour: greenFFD9),
                    sizedBoxHT10,
                    fileed_emptyGallonBottlesWithBox_Widget(
                        backgroundColor: greenFFBA,
                        data1: '200',
                        data2: 'emptyGallonBottle.png',
                        data3: '30',
                        smallContainerColour: greenFFD9),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(text: "Pet Bottles", fontSize: font16,fontweight: wt400,color: black1111,),
                        Icon(Icons.arrow_drop_down_circle_outlined,color: black1111,weight: 2,)
                      ],

                    ),
                  ),
                  if(_isDropdownVisible)
                    petbottlesDropdownContainer(imageicon_1: 'package-sent.png', data1: '2',),

                  petbottlesDropdownContainer(backgroundColor: greenFFBA, data1: '2',),
                  sizedBoxHT15,
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15,bottom: 15),
                        child: Text_Widget(text: 'Unloading', fontSize: font22,fontweight: wt500,color: black1111,),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: fileed_emptyGallonBottlesWithBox_Widget(backgroundColor: redD0CA, data1: '200', data2: 'filledGallonBottle.png', data3: '200', smallContainerColour: redDFDB, imageicon_1: 'package-received.png',),
                  ),
                  sizedBoxHT10,
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 15),
                    child: fileed_emptyGallonBottlesWithBox_Widget(backgroundColor: redD0CA, data1: '30', data2: 'emptyGallonBottle.png', data3: '30', smallContainerColour: redDFDB, imageicon_1: 'package-received.png',),
                  ),
                  sizedBoxHT10,
                  Padding(
                    padding: const EdgeInsets.only(right: 20,left: 20,top: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Pet Bottles",
                          fontSize: font16,
                          fontweight: wt400,
                          color: black1111,
                        ),
                        Icon(
                          Icons.arrow_drop_down_circle_outlined,
                          color: black1111,
                          weight: 2,
                        ),
                      ],
                    ),
                    sizedBoxHT25,
                    PrimaryButton_Widget(
                      text: 'Continue',
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => stockTransfer3_ForStoreOperator(),
                            ));
                      },
                      height: height / 18,
                      width: 365,
                    ),
                    sizedBoxWT40,
                  ],
                ),
                  )if(_isDropdownVisible2)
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

