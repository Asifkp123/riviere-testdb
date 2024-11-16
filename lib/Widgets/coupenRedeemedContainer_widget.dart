import 'package:flutter/cupertino.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Constants/fontSize.dart';
import '../Constants/myColors.dart';

class CoupenRedeemedContainerWidget extends StatelessWidget {
  const CoupenRedeemedContainerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      margin:EdgeInsets.only(top: 16),
        padding: EdgeInsets.symmetric(horizontal: 12,vertical: 13),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
           Container(
             width:width/1.1,
             padding: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
             decoration:
             BoxDecoration(
               borderRadius: BorderRadius.circular(24),
               image: DecorationImage(image: AssetImage('assets/images/coupenRedeemed_Img.png'),fit: BoxFit.fill)
             ),
             child: Column(
               mainAxisAlignment: MainAxisAlignment.center,
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Text_Widget(text: '25 Coupons Redeemed',
                     fontSize: font19,
                 fontweight: wt900,
                 color: yellowE700,),
                 Text_Widget(text: 'Coupon Has Been Used To Place An Order',
                     fontSize: font11,
                 color: whiteFFFF,)
               ],
             ),
           ),
            sizedBoxHT10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  child: Row(
                    children: [
                      Text_Widget(text: 'Balance Coupon', fontSize: font12,color: grey5454,),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 8),
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
                        decoration: BoxDecoration(
                          border: Border.all(color:grey9B9B ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            Image(image: AssetImage('assets/bottleFilled_Img.png'),width: 9 ,),
                            sizedBoxWT3,
                            Text_Widget(text: '33',
                                fontSize: font14,color: greenC759,),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      Text_Widget(text: 'Redeemed', fontSize: font12,color: grey5454,),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 8),
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
                        decoration: BoxDecoration(
                          border: Border.all(color:grey9B9B),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            Image(
                              image: AssetImage('assets/bottleEmpty_Img.png'),
                              width: 7,
                            ),
                            sizedBoxWT3,
                            Text_Widget(text: '25',
                              fontSize: font14,color: redF575A,),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            sizedBoxHT5,
          ],
        ),
    );
  }
}
