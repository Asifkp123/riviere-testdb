import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Salesman/views/currentStatusScreen/widgets/customAlertDialog1.dart';
import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/TransferPreviewChart_Widget.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/capacity100Container_Widget.dart';
import '../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../Widgets/petBottlesWidget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'Transfer.dart';

class TransferPreviewScreen extends StatelessWidget {
  TransferPreviewScreen({super.key});


  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar:Appbar_Widget(title: 'Transfer Preview',
        onBackPressed: () {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Transfer()));
      }, height: height/12.7,),
      body: Stack(
        children:[
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: StockTransferContainer_Widget(
                    title: 'Loaded',
                    icon: CupertinoIcons.arrow_up_circle_fill,
                    color: greenA140,
                    filledCount: 12,
                    emptyCount: 23,
                    items: [
                      {'label': 'Cooler', 'count': '3'},
                      {'label': 'Dispenser', 'count': '4'},
                      {'label': 'Bottle Rak', 'count': '4'},
                      {'label': '330 ml Bottle', 'count': '100'},
                    ],
                  ),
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
                Capacuty100_Container(
                  backgroundColor: whiteFFFF,
                ),
                TransferpreviewchartWidget(),
                sizedBoxHT10,
                // petBottles text
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15,top: 5,bottom: 15),
                      child: Text_Widget(text: 'Pet Bottles', fontSize: font16,fontweight: wt600,color: black1111,),
                    ),
                  ],
                ),
                PetBottlesWidget(),
                // Accessories
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15,top: 5,bottom: 15),
                      child: Text_Widget(text: 'Accessories', fontSize: font16,fontweight: wt600,color: black1111,),
                    ),
                  ],
                ),
                ListView.builder(
                    itemCount: 4,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                          padding: const EdgeInsets.only(top: 10,left: 10,right: 10,),
                          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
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
                                margin: EdgeInsets.only(right: 10),
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [BoxShadow(
                                    color:grey0D0D,
                                    blurRadius:1,
                                    spreadRadius: 1,
                                  ),] ,
                                  color:whiteFFFF,
                                ),
                                child: Image(image: AssetImage(
                                    'assets/dispenser_Img.png'),fit: BoxFit.cover,),

                              ),

                              Text_Widget(text: 'Dispenser',
                                fontSize: font14,),
                              Spacer(),
                              Text_Widget(text: '2',
                                fontSize: font16,
                                fontweight: wt600,)
                            ],
                          )

                      );
                    }
                ),
                sizedBoxHT25,
              ],
            ),
          ),
          Positioned(
            top: height/1.38,
            // top: 650,
            child: Container(
              height: height/12,
              width: width/1,
              decoration: BoxDecoration(
                color: greyF4F4,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 18),
                child: PrimaryButton_Widget(
                  text: 'Submit',
                  onPressed: () {
                    showCustomDialog(context);
                  },
                  width: width/12,
                  // height: height/18.5,
                ),
              ),
            ),
          ),
        ],
      ),

    );
  }
}
void showCustomDialog(BuildContext context) {
  var width= MediaQuery.of(context).size.width;
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text_Widget(text: "Process Completed", fontSize: 16,fontweight: wt500,),
        content:Text_Widget(text:"Process Successfully Completed.Confirm To Update On Inventory Records", fontSize: 12,fontweight: wt400,color: grey5454,),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Container(
                  height: 37,
                  width: width/4.8,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(8),
                  color: greyF4F4),
                  margin: EdgeInsets.only(right: 8),
                  child:Center(child: Text_Widget(text: "Cancel", fontSize: 14,fontweight: wt600,))
                ),
              ),
              InkWell(
                onTap: () {},
                child: Container(
                    height: 37,
                    width: width/4.8,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(8),
                        color: blue3F9D),
                    margin: EdgeInsets.only(right: 8),
                    child:Center(child: Text_Widget(text: "Confirm", fontSize: 14,fontweight: wt600,color: Colors.white,))
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}


