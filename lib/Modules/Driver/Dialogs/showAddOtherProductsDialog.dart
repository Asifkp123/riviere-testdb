import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

void showAddOtherProductDialog(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  showDialog(
      context: context,
      builder: (BuildContext context){
        return Dialog(
          backgroundColor:whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            // width: width*0.9,
            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 16),
            decoration: BoxDecoration(
              color: whiteF7F7,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child:
            SingleChildScrollView(
              child: Column(
                children: [

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(text: 'Accessories',
                        fontSize: font12, color: grey5454,),
                    ),
                  ),
                  ListView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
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
                                  fontSize: font12,
                                ),
                                Spacer(),
                                Text_Widget(text: '0000 AED',
                                  fontSize: font12,)
                              ],
                            )

                        );
                      }
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(text: 'Pet Bottles',
                        fontSize: font12,
                        color: grey5454,
                        ),
                    ),
                  ),
                  ListView.builder(
                      itemCount: 4,
                      shrinkWrap: true,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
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
                                      'assets/bottle_Img.png'),fit: BoxFit.cover,),

                                ),

                                Text_Widget(text: 'Riviere Cup 200 ml',
                                  fontSize: font12,),
                                Spacer(),
                                Text_Widget(text: '0000 AED',
                                  fontSize: font12,)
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

  );
}