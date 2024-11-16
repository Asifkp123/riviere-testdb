import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/AccessoriesWidget.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/TransferPreviewChart_Widget.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/containerWidgets/capacity100Container_Widget.dart';
import '../../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../../Widgets/petBottlesWidget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Store Operator/views/stockTransferScreen/stockTransterScreen.dart';

class StockTrandfer_StoreManager extends StatelessWidget {
  const StockTrandfer_StoreManager({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar:Appbar_Widget(title: 'Stock Transfer', onBackPressed: () {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>StockTransferScreen_StoreOprator()));
        }, height: height/12.7,),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // container
              Padding(
                padding: const EdgeInsets.only(top: 15,left: 15,right: 15,bottom: 5),
                child: Container(
                  height: height/1.68,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10,right: 10,top: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(text: 'Route : 121', fontSize: font16,fontweight: wt500,color: black1111,),
                            Text_Widget(text: 'Pending',
                              fontSize: font14,
                              fontweight: wt500,
                              color: redF0000,),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10,right: 10,top: 5),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(text: '08/12/2024', fontSize: font14,fontweight: wt500,color: black1111,),
                            Text_Widget(text: '10:00 AM',fontSize: font14,fontweight: wt500,color: grey5454,),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10,right: 10),
                        child: StockTransferContainer_Widget(
                          title: 'Loaded',
                          filledCount: 10,
                          emptyCount: 20,
                          backgroundColor: greenFFBA,
                          items: [
                            {'label': 'Cooler', 'count': '3'},
                            {'label': 'Dispenser', 'count': '4'},
                            {'label': 'Bottle Rak', 'count': '4'},
                            {'label': '330 ml Bottle', 'count': '100'},
                          ],
                          icon: CupertinoIcons.arrow_up_circle_fill,color: greenA140,),

                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10,bottom: 10,),
                        child: StockTransferContainer_Widget(
                          title: 'Unloaded',
                          filledCount: 10,
                          emptyCount: 20,
                          backgroundColor: redFD0CA,
                          items: [
                            {'label': 'Cooler', 'count': '3'},
                            {'label': 'Dispenser', 'count': '4'},
                            {'label': 'Bottle Rak', 'count': '4'},
                            {'label': '330 ml Bottle', 'count': '100'},
                          ],
                          icon: CupertinoIcons.arrow_down_circle_fill,),
                      ),
                    ],
                  ),
                ),
              ),
              // Status After Loading text
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 15,top: 20,bottom: 10),
                    child: Text_Widget(text: 'Status After Transfer', fontSize: font16,fontweight: wt600,),
                  ),
                ],
              ),
              // capacity container
              Capacuty100_Container(
                backgroundColor: whiteFFFF,
              ),
              TransferpreviewchartWidget(),
              // petBottles text
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 15,top: 15),
                    child: Text_Widget(text: 'Pet Bottles', fontSize: font16,fontweight: wt600,color: black1111,),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15,right: 15),
                child: PetBottlesWidget(),
              ),
              // Extra Products
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 15,bottom: 15),
                    child: Text_Widget(text: 'Accessories',
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15,right: 15),
                child: AccessoriesWidget(),
              ),
            ],
          ),));
  }
}
