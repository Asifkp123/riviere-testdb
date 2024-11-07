import 'package:flutter/material.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/buttonWidgets/addButton_Widget.dart';
import '../../Widgets/buttonWidgets/basicButton_Widget.dart';
import '../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../Widgets/textWidget/TextLine_widget.dart';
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
      body: SingleChildScrollView(
        child: Column(
          children: [
            // sizedBoxHT15,
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10,top: 15,bottom: 15),
                  child: Text_Widget(text: 'Transfer Status', fontSize: font19,fontweight: wt500,),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Container(
                height: height/3.5,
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