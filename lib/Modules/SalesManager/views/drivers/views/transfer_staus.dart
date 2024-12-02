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
class TransferStatus extends StatelessWidget {
  const TransferStatus({super.key});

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
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: buildInventory(context, 'Pending'),

                  ),
                  sizedBoxHT5,
                  // Transfer Preview text
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15,bottom: 15),
                        child: Text_Widget(text: 'Status After Loading', fontSize: font16,fontweight: wt600,color: black1111,),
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
                        child: Text_Widget(text: ' Extra Products', fontSize: font16,fontweight: wt600,color: black1111,),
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
                                  height:height/18,
                                  width: width/8,
                                  margin: const EdgeInsets.only(right: 10,bottom: 10),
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
        ],
      ),
    );
  }
}


Widget buildInventory(BuildContext context,String status) {
  var width = MediaQuery.of(context).size.width;

  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset("assets/images/inup.png", scale: 4),
                      sizedBoxWT5,
                      Text_Widget(
                        text: 'Inventory From Sharjah',
                        fontSize: font16,
                        fontweight: wt500,
                      ),
                    ],
                  ),
                  Text_Widget(
                    text: '08/12/2024',
                    fontSize: font14,
                    fontweight: wt500,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text_Widget(
                    text: status,
                    fontSize: font14,
                    fontweight: wt500,
                    color:  status == 'Approved' ? greenB315 : red30000,
                  ),
                  Text_Widget(
                    text: '10:00 AM',
                    fontSize: font14,
                    fontweight: wt500,
                    color: grey5454,
                  ),
                ],
              ),
            ],
          ),
          const StockTransferContainer_Widget(
            filledCount: 50,
            emptyCount: 20,
            items: [
              {'label': 'Cooler', 'count': '3'},
              {'label': 'Dispenser', 'count': '4'},
              {'label': 'Bottle Rak', 'count': '4'},
              {'label': '330 ml Bottle', 'count': '100'},
            ],
            backgroundColor: blueDBF3,
          ),
        ],
      ),
    ),
  );
}