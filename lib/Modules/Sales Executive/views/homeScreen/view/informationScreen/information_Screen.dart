import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/home_Screen.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class Information_Screen extends StatelessWidget {
  const Information_Screen({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar:
      Appbar_Widget(
        title: 'Information',
        onBackPressed: (){
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) =>HomeScreenForSalesExecutive()));
        },
        height: height/12.7,),

      body:
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text_Widget(
                  text: 'Offers',
                  fontSize: font12,
                fontweight: wt600,

              ),
            ),

            Expanded(
              child: ListView.builder(
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return  Container(
                      width: width/1.1,
                      height: height/5.5,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      decoration:
                      BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                          image: const DecorationImage(
                            image: const AssetImage("assets/offer_Img.png"),
                            fit: BoxFit.fill,
                          )
                      ),
                    );
                  }
              ),
            ),
          ],
        ),
      ),
    );
  }
}
