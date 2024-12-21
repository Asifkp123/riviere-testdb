import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_status_storeweb.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ClosingCompleted.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class TransferPreviewStoreweb extends StatelessWidget {
   TransferPreviewStoreweb({super.key});

  final List<Map<String, dynamic>> petBottlesData = [
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '330 ml',
      "count": '80'
    },
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '500 ml',
      "count": '60'
    },
    {
      "image": 'assets/petBottles/petBottle.png',
      "text": '1.5 Ltr',
      "count": '40'
    },
  ];

   final List<Map<String, dynamic>> accessoriesData = [

     {
       "image": 'assets/hot&Cool Dispenser.png',
       "text": 'Hot & Cool Dispenser',
       "count": '350'
     },
     {
       "image": 'assets/bottleRak.png',
       "text": 'Bottle Rak',
       "count": '20'
     },
     {
       "image": 'assets/icons/miniwaterdispenser.png',
       "text": 'Mini Water Dispenser',
       "count": '30'
     },
     {
       "image": 'assets/manual pump.png',
       "text": 'Manual Pump',
       "count": '15'
     },
     {
       "image": 'assets/Tissue.png',
       "text": 'Tissue 1*5 150 double ply',
       "count": '9'
     },


   ];



   @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    border: Border.all(color: greyEBEB)
                ),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: (){
                        back(context);
                      },
                      child: Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Color(0x14000000), // Equivalent to #00000014 (8% opacity)
                                offset: Offset(0, 0), // No offset
                                blurRadius: 16, // Blur radius
                                spreadRadius: 0, // Spread radius
                              ),
                            ],
                            border: Border.all(color: greyEBEB)
                        ),
                        child: Row(mainAxisAlignment:MainAxisAlignment.center,
                          children: [
                            Icon(Icons.chevron_left,),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: width/50,),
                    Text_Widget(
                      text: "Transfer Preview",
                      fontSize: 18,
                      fontweight: FontWeight.w500,
                      color: black1111,
                    ),
        
        
                  ],
                ),
              ),
              SizedBox(height: 20,),
              Container(
                padding: EdgeInsets.symmetric(horizontal: width/80,vertical: width/80),
                height: height,
                width: width,
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  border: Border.all(color: greyEBEB),
                ),
                child: SingleChildScrollView(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StockTransferContainer_web(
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
                      sizedBoxHT15,
                      Container(
                        decoration: BoxDecoration(
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: Text_Widget(text: 'Pet Bottles',color: black1111,fontweight: FontWeight.w600,
                                fontSize: font14,),
                            ),
                            ListView.builder(
                                itemCount: petBottlesData.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  final petBottleItems = petBottlesData[index];

                                  return Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 10),
                                      margin: const EdgeInsets.symmetric(vertical: 5),
                                      width: width,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: whiteFFFF,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            height:height/19,
                                            width: width/20,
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
                                            child: Image.asset(petBottleItems['image']),

                                          ),

                                          Text_Widget(text: petBottleItems['text'],
                                            fontSize: font14,),
                                          const Spacer(),
                                          Text_Widget(text: petBottleItems['count'],
                                            fontSize: font16,
                                            fontweight: wt600,)
                                        ],
                                      )

                                  );
                                }
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                        ),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(5),
                              child: Text_Widget(text: 'Accessories',color: black1111,fontweight: FontWeight.w600,
                                fontSize: font14,),
                            ),
                            ListView.builder(
                                itemCount: accessoriesData.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (BuildContext context, int index) {
                                  final accessoriesItems = accessoriesData[index];
                                  return Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 10),
                                      margin: const EdgeInsets.symmetric(vertical: 5),
                                      width: width,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: whiteFFFF,
                                      ),

                                      child:
                                      Row(
                                        children: [
                                          Container(
                                              height:height/19,
                                              width: width/20,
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
                                              child:  Image.asset(accessoriesItems['image'],fit: BoxFit.contain,)),
                                          Text_Widget(text: accessoriesItems['text'],
                                            fontSize: font14,),
                                          const Spacer(),
                                          Text_Widget(text: accessoriesItems['count'],
                                            fontSize: font16,
                                            fontweight: wt600,)
                                        ],
                                      )

                                  );
                                }
                            ),
                          ],
                        ),
                      ),
                      sizedBoxHT15,
                      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [

                          SecondaryButton_Widget(text: 'Back',width: width/2.5,
                              height:height/16,
                              onPressed: (){
                              }
                          ),
                          PrimaryButton_Widget(text: 'Submit',width: width/2.5,
                              height: height/16,
                              onPressed: (){

                              }
                              ),
                        ],
                      ),














                    ],
                  ),
                ),
              )
              
        
        
            ],
          ),
        ),
      ),
    );
  }
}
