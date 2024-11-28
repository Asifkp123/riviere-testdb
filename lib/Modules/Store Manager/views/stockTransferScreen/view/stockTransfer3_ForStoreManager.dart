import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../../Widgets/TransferPreviewChart_Widget.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/containerWidgets/capacity100Container_Widget.dart';
import '../../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

// ignore: camel_case_types
class stockTransfer3_ForStoreManager extends StatelessWidget {
  const stockTransfer3_ForStoreManager({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar:Appbar_Widget(title: 'Stock Transfer', onBackPressed: () {  back(context);}, height: height/12.7,),
      body: Column(
        children:[
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(10),
                    child: StockTransferContainer_Widget(
                      title: 'Loaded',
                      filledCount: 10,
                      emptyCount: 20,
                      backgroundColor: green80FFBA,
                      items: [
                        {'label': 'Cooler', 'count': '3'},
                        {'label': 'Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                      ],
                      icon: CupertinoIcons.arrow_up_circle_fill,color: greenA140,),

                  ),
                  sizedBoxHT5,
                  // Transfer Preview text
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15,bottom: 15),
                        child: Text_Widget(text: 'Transfer Preview', fontSize: font16,fontweight: wt600,color: black1111,),
                      ),
                    ],
                  ),
                  const Capacuty100_Container(
                    backgroundColor: whiteFFFF,
                  ),
                  const TransferpreviewchartWidget(),
                  sizedBoxHT10,
                  // Products
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15,top: 5,bottom: 15),
                        child: Text_Widget(text: 'Products', fontSize: font16,fontweight: wt600,color: black1111,),
                      ),
                    ],
                  ),
                  ListView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                            padding: const EdgeInsets.only(top: 10,left: 10,right: 10,),
                            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                            ),

                            child:
                            Row(
                              children: [
                                Container(
                                  height:height/19,
                                  width: width/8,
                                  margin: const EdgeInsets.only(right: 10),
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: const [BoxShadow(
                                      color:grey0D0D,
                                      blurRadius:1,
                                      spreadRadius: 1,
                                    ),] ,
                                    color:whiteFFFF,
                                  ),
                                  child: const Image(image: AssetImage(
                                      'assets/dispenser_Img.png'),fit: BoxFit.cover,),

                                ),

                                Text_Widget(text: 'Dispenser',
                                  fontSize: font14,),
                                const Spacer(),
                                Text_Widget(text: '2',
                                  fontSize: font16,
                                  fontweight: wt600,)
                              ],
                            )

                        );
                      }
                  ),
                  sizedBoxHT3,
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: PrimaryButton_Widget(
              text: 'Submit',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertBox_ProcessCompleted(fromStoreManagerInventory: false,);
                  },
                );
              },
              width: width,
              height: height/18.5,
            ),
          ),
        ],
      ),
    );
  }
}
