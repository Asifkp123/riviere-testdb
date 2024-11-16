import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/fileed_emptyGallonBottles_Widget.dart';
import '../../Widgets/containerWidgets/petbottlesDropdownContainer.dart';
import '../../Widgets/containerWidgets/petbottlesDropdownContainerTransfer.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'TransferPreviewScreen.dart';

class Transfer extends StatefulWidget {
  const Transfer({super.key});

  @override
  State<Transfer> createState() => _TransferState();
}

class _TransferState extends State<Transfer> {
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
      appBar:Appbar_Widget(title: 'Transfer', onBackPressed: () {
        Navigator.pop(context);
      }, height: height/12.7,),
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15,bottom: 5),
                  child: Text_Widget(text: 'Transfer to', fontSize: font12,fontweight: wt400,color: grey5454,),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
               ElevatedButton(
                   onPressed: (){},
                    style: ElevatedButton.styleFrom(
                        backgroundColor: blue8ED0,
                        textStyle: GoogleFonts.poppins(color: whiteFFFF,fontSize: font14,fontWeight: wt600),
                        fixedSize: Size(width/2.3, height/25),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)
                      ),
                    ),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.start,
                     children: [
                       Image.asset("assets/icons/route-03.png",color: whiteFFFF,),
                       sizedBoxWT10,
                       Text_Widget(text: 'Route', fontSize: font14,fontweight: wt600,color: whiteFFFF,),
                     ],
                   ),
               ),
                ElevatedButton(
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                      backgroundColor: whiteFFFF,
                      textStyle: GoogleFonts.poppins(color: grey5454,fontSize: font14,fontWeight: wt400),
                      fixedSize: Size(width/2.3, height/25),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset("assets/icons/warehouse.png",),
                      sizedBoxWT10,
                      Text_Widget(text: 'Warehouse', fontSize: font14,fontweight: wt400,color: grey5454,),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 25,bottom: 3,top: 10),
                  child: Text_Widget(text: 'Select Route', fontSize: font12,fontweight: wt400,color: grey5454,),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(left: 15,right: 15,),
              height: height/20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: whiteFFFF,
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(text: 'Route-102', fontSize: font14,fontweight: wt400,color: black1111,),
                    Icon(Icons.keyboard_arrow_down_sharp,color: black1111,),

                  ],
                ),
              ),
            ),
            sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15,bottom: 15),
                  child: Text_Widget(text: 'Transfer To : Route 102', fontSize: font22,fontweight: wt500,color: black1111,),
                ),
              ],
            ),
            fileed_emptyGallonBottles_Widget(backgroundColor: greenFFBA, data1: '20', data2: 'filledGallonBottle.png',),
            sizedBoxHT10,
            fileed_emptyGallonBottles_Widget(backgroundColor: greenFFBA, data1: '0', data2: 'emptyGallonBottle.png'),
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
              petbottlesDropdownContainerTransfer(data1: '2', imageicon_1: 'package-sent.png',),
            sizedBoxHT25,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15,bottom: 15),
                  child: Text_Widget(text: 'Transfer From : Route 102', fontSize: font22,fontweight: wt500,color: black1111,),
                ),
              ],
            ),
            fileed_emptyGallonBottles_Widget(backgroundColor: redD0CA, data1: '0', data2: 'filledGallonBottle.png',),
            sizedBoxHT10,
            fileed_emptyGallonBottles_Widget(backgroundColor: redD0CA, data1: '20', data2: 'emptyGallonBottle.png'),
            Padding(
              padding: const EdgeInsets.all(20),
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
              petbottlesDropdownContainerTransfer(data1: '2', imageicon_1: 'package-sent.png'),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
              child: PrimaryButton_Widget(text: 'Continue', onPressed: () {
                // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => TransferPreviewScreen()));
              },height: height/18,width: 365,),
            ),
            sizedBoxWT40,
          ],
        ),
      ),
    );
  }
}
