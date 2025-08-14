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
      margin:  EdgeInsets.only(top: 5,),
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
            InkWell(onTap:(){Navigator.pop(context, false);},child: Icon(Icons.arrow_back_ios,size: 20,)),
            sizedBoxWT15,
            Text_Widget(text: " Advanced Search ", fontSize: font16,fontweight: wt600,color: black1111,),
            sizedBoxWT15,
            Spacer(),
            Container(
              width: width / 8.18,
              height: 40,
              decoration: BoxDecoration(
                color: blue3F9D,
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurStyle: BlurStyle.outer,
                    blurRadius: 5,
                  ),
                ],
                borderRadius:
                BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.add,
                    size: 15,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 8),
                  Text_Widget(
                    text: " Add Customer",
                    fontSize: font18,
                    fontweight: wt600,
                    color: whiteFFFF,
                  ),
                ],
              ),
            ),
            sizedBoxWT15,

          ],
        ),
      ),
    );
  }
}