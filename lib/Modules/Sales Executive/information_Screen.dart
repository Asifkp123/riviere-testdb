import 'package:flutter/material.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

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
        title: 'Customers',
        onBackPressed: (){},
        height: height/12.7,),

      body:
      Column(
        children: [
          Text_Widget(
              text: 'Offers',
              fontSize: font12,
            fontweight: wt600,

          ),

          Expanded(
            child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context, index) {
                  return  Container(
                    width: width/1.1,
                    height: height/5.5,
                    margin: const EdgeInsets.all(16),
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
    );
  }
}
