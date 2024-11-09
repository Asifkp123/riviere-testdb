import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/TransferPreviewChart_Widget.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/containerWidgets/capacity100Container_Widget.dart';
import '../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class StockTransferScreen extends StatelessWidget {
  const StockTransferScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor:whiteFFFF,
        toolbarHeight:height/12.7 ,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.arrow_back_ios, size: 15),
        ),
        title: Center(
            child: Text_Widget(text: "Stock Transfer",
              fontSize:font16,
              fontweight: wt500,)
        ),
      ),
      // appBar:Appbar_Widget(title: 'Stock Transfer', onBackPressed: () {  }, height: height/12.7,),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Transfer Status text
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15,top: 15,bottom: 5),
                  child: Text_Widget(text: 'Transfer Status', fontSize: font22,fontweight: wt500,),
                ),
              ],
            ),
            // container
            Padding(
              padding: const EdgeInsets.only(top: 15,left: 15,right: 15,bottom: 5),
              child: Container(
                height: height/3.25,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}