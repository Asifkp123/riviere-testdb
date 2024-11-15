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

class minimumOrderQuantityScreen_StoreManager extends StatelessWidget {

  const minimumOrderQuantityScreen_StoreManager({super.key});
  @override
  Widget build(BuildContext context) {

    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
                      scale: 1.5,
                      borderRadius: 30,
                      width: 150,
                      backgroundColor: blue3F9D,
                      onPressed: (){
                        callNext(EditMoqScreen_storeManager(), context);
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
                          'assets/bottle_Img.png'),fit: BoxFit.cover,),

                    ),

                    Text_Widget(text: '5 Gallon Bottle',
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
                  itemCount: 4,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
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
                              child: const Image(image: AssetImage(
                                  'assets/bottle_Img.png'),fit: BoxFit.cover,),

                            ),

                            Text_Widget(text: 'Riviere Cup 200 ml',
                              fontSize: font14,),
                            const Spacer(),
                            Text_Widget(text: '20',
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
                  itemCount: 4,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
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

              


            ],
          ),
        ),
      ),

    );
  }
}
