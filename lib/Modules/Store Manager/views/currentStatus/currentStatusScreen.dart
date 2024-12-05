import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Manager/views/Inventory%20ReportHome/inventory_reporthome.dart';
import 'package:riviere/Modules/Store%20Manager/views/Inventory%20Transfer/inventory_transfer.dart';
import 'package:riviere/Modules/Store%20Manager/views/currentStatus/views/minimumOrderQuantityScreen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class CurrentStatusScreenStoreManager extends StatelessWidget {

  const CurrentStatusScreenStoreManager({super.key});
  @override
  Widget build(BuildContext context) {

    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    final List<Map<String, dynamic>> petBottlesData = [
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '220 ml x 1 Carton',
        "count": '80'
      },
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '330 ml x 24 Pcs',
        "count": '60'
      },
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '500 ml x 24 Pcs',
        "count": '40'
      },
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '1.5 Ltr x 12 Pcs',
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

    return Scaffold(
      backgroundColor: whiteF7F7,
      body:
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sizedBoxHT10,
              InkWell(
                onTap: (){
                  callNext(InventoryReport(), context);
                },
                child: const Bottlestatus_Widget(
                    title: '5 Gallon Bottles - 50',
                    filledCount: '30',
                    emptyCount: '20',
                    damagedCount: '0',
                showDamagedSection: true,),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text_Widget(text: 'Pet Bottles',
                  fontSize: font14,
                  fontweight: wt600,),
              ),
              ListView.builder(
                  itemCount: petBottlesData.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    final petBottleItems = petBottlesData[index];

                    return InkWell(
                      onTap: (){
                        callNext(InventoryReport(), context);
                      },
                      child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          width: width / 1.1,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: whiteFFFF,
                          ),
                          child: Row(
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

                      ),
                    );
                  }
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text_Widget(text: 'Accessories',
                  fontSize: font14,
                  fontweight: wt600,),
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

              InkWell(
                onTap: (){
                  callNext(const MinimumOrderQuantityScreenForStoreManager(), context);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: blueF3FF,
                  ),
                  child: Row(
                    children: [
                      const Image(image:AssetImage('assets/icons/order2.png'),width: 20, color: blue3F9D,),
                      sizedBoxWT10,
                      Text_Widget(text: "Minimum Order Quantity",
                        color: blue3F9D,
                        fontSize:font14,),
                      const Spacer(),
                      IconButton(
                        onPressed: () {
                          callNext(const MinimumOrderQuantityScreenForStoreManager(), context);
                        },

                        icon: const Icon(Icons.navigate_next_outlined,color: blue3F9D,),
                      ),
                    ],
                  ),
                
                ),
              ),


            ],
          ),
        ),
      ),

    );
  }
}
