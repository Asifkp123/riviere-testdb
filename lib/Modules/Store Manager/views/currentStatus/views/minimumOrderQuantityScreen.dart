import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Manager/views/currentStatus/views/view/editMOQScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../store manager (Web)/Controllers/store_manager_web_controller.dart';

// ignore: camel_case_types
class MinimumOrderQuantityScreenForStoreManager extends StatelessWidget {

  const MinimumOrderQuantityScreenForStoreManager({super.key});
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
        "count": '10'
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
      appBar:Appbar_Widget(title: 'Minimum Order Quantity', onBackPressed: (){
        back(context);
      },
          height: height/12.7),
      body:
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: IconTextButton_Widget(
                      image: 'assets/icons/edit_Icon.png',
                      label: 'Edit MOQ',
                      iconColor: blue3F9D,
                      labelColor: blue3F9D,
                      scale: 1.5,
                      borderRadius: 30,
                      width: 150,
                      // backgroundColor: blue3F9D,
                      borderColor: blue3F9D,
                      onPressed: (){
                        callNext(const EditMoqScreen_storeManager(), context);
                      }),
                ),
              ),
            Container(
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
                      child: const Image(image: AssetImage(
                          'assets/bottle_Img.png'),fit: BoxFit.contain,),

                    ),

                    Text_Widget(text: 'Five Gallon Bottle',
                      fontSize: font14,),
                    const Spacer(),
                    Text_Widget(text: '1000',
                      fontSize: font16,
                      fontweight: wt600,)
                  ],
                )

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
                              child:  Image.asset(accessoriesItems['image']),

                            ),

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
      ),

    );
  }
}
