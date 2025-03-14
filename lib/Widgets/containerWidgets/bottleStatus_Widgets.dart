import 'package:flutter/cupertino.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../textWidget/texts_Widget.dart';

class Bottlestatus_Widget extends StatelessWidget {
  final String title;
  final String filledCount;
  final String emptyCount;
  final String damagedCount;
  final bool? showDamagedSection;
  const Bottlestatus_Widget(
      {super.key,
      required this.title,
      required this.filledCount,
      required this.emptyCount,
      required this.damagedCount,
      this.showDamagedSection});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      //margin: const EdgeInsets.symmetric(horizontal: 16,),
      decoration: BoxDecoration(
          color: blue4E9E,
          borderRadius: BorderRadius.circular(17),
          image: const DecorationImage(
            image: AssetImage('assets/bottleStatusBG_Img.png'),
            fit: BoxFit.cover,
          )),
      child: Column(
        children: [
          Text_Widget(
            text: title,
            color: whiteFFFF,
            fontSize: font14,
            fontweight: wt600,
          ),
          sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: SizedBox(
                  child: Row(
                    children: [
                      SizedBox(
                          height: height / 14.2,
                          child: const Image(
                              image: AssetImage('assets/bottleFilled_Img.png'))),
                      sizedBoxWT10,
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: filledCount,
                              fontSize: font14,
                              fontweight: wt600,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: 'Filled',
                              fontSize: font12,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // SizedBox(width: width/5.56,),
              Expanded(
                child: SizedBox(
                  child: Row(
                    children: [
                      SizedBox(
                          height: height / 16,
                          child: const Image(
                              image: AssetImage('assets/bottleEmpty_Img.png'))),
                      sizedBoxWT10,
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: emptyCount,
                              fontSize: font14,
                              fontweight: wt600,
                              color: whiteFFFF,
                            ),
                            Text_Widget(
                              text: 'Empty',
                              fontSize: font12,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              showDamagedSection == true
                  ? Expanded(
                    child: SizedBox(
                        child: Row(
                          children: [
                            SizedBox(
                                height: height / 14.2,
                                child: const Image(
                                    image: AssetImage(
                                        'assets/bottleDamage_Img.png'))),
                            sizedBoxWT10,
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: damagedCount,
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: whiteFFFF,
                                  ),
                                  Text_Widget(
                                    text: 'Damaged',
                                    fontSize: font12,
                                    color: whiteFFFF,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                  )
                  : SizedBox()
            ],
          )
        ],
      ),
    );
  }
}
