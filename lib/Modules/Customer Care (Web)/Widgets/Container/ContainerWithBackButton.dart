import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';

class ContainerWithBackButton extends StatelessWidget {
  const ContainerWithBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height:height/14,
      width: width,
      margin:  EdgeInsets.only(top: 5,left: 16,right: 16),
      decoration: BoxDecoration(
        boxShadow: const [
          BoxShadow(
              color: Colors.black12,
              blurStyle: BlurStyle.outer,
              blurRadius: 5
          )
        ],
          borderRadius: BorderRadius.circular(18),
        color: whiteFFFF,
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 30),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            InkWell(onTap:(){Navigator.pop(context, false);},child: Icon(Icons.arrow_back_ios,size: 12,)),
            sizedBoxWT15,
            Text_Widget(text: " Advanced Search ", fontSize: font16,fontweight: wt600,color: black1111,)
          ],
        ),
      ),
    );
  }
}