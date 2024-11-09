import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Manager/views/currentStatus/views/view/widgets/editMcqFormfield_widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class EditMoqScreen_storeManager extends StatelessWidget {

  const EditMoqScreen_storeManager({super.key});
  @override
  Widget build(BuildContext context) {

    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar:Appbar_Widget(title: 'Edit MOQ', 
          onBackPressed: (){
        back(context);
      },
          height: height/12.7),
      body:
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
             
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
                      EditMcqFormfield_Widget(),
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

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,// Ensure the Column doesn't take too much space
            children: [
             SecondaryButton_Widget(text: 'Cancel',
                 height: 47,
                 onPressed:(){}),
              PrimaryButton_Widget(text:'Save' ,
                  height: 47,
                  onPressed:(){})

            ]
        ),
      ),

    );
  }
}
