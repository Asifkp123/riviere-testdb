import 'package:flutter/material.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class InhandProductsForExecutive extends StatelessWidget {
  const InhandProductsForExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'In Hand Products',
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: whiteEBEB)
              ),
              child: Row(
                children: [
                  Container(
                    height: 37,
                    width: 37,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(9),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromARGB(255, 155, 150, 150),
                          spreadRadius: 0.05,
                          offset: Offset(.05, 0.05),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Image.asset("assets/Bottle.png",fit: BoxFit.contain,),
                    ),
                  ),
                  sizedBoxWT5,
                  Text_Widget(text: 'Five Gallon Bottle', fontSize: font14,fontweight: wt400,color: black1111,),
                  const Spacer(),
                  Text_Widget(text: '10', fontSize: font14,fontweight: wt600,color: black1111,)
                ],
              ),
            ),
            sizedBoxHT10,
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: whiteEBEB)
              ),
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(text: 'Accessories', fontSize: font14,fontweight: wt500,color: grey5454,),
                  sizedBoxHT10,
                  ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: 5,
                    itemBuilder:(context, index) {
                      List<Map<String, String>> accessoriesCards = [
                        {
                          'text': "Hot & Coll Dispenser",
                          'iconName': 'assets/hot&Cool Dispenser.png',
                          'count': '2',
                        },
                        {
                          'text': "Bottle Rak",
                          'iconName': "assets/images/bottle rak.png",
                          'count': '1',
                        },
                        {
                          'text': "Mini Water Dispenser",
                          'iconName': "assets/miniwaterdispenser.png",
                          'count': '1',
                        },
                        {
                          'text': "Manual Pump",
                          'iconName': "assets/manual pump.png",
                          'count': '1',
                        },
                        {
                          'text': "Tissue 1x5 150 Doubly ply",
                          'iconName': "assets/Tissue.png",
                          'count': '4',
                        },
                      ];
                      final cardData = accessoriesCards[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Row(
                          children: [
                            Container(
                              height: 37,
                              width: 37,
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(9),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color.fromARGB(255, 155, 150, 150),
                                    spreadRadius: 0.05,
                                    offset: Offset(.05, 0.05),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Image.asset(cardData['iconName']!,fit: BoxFit.contain,scale: 4,),
                              ),
                            ),
                            sizedBoxWT5,
                            Text_Widget(text: cardData['text']!, fontSize: font14,fontweight: wt400,color: black1111,),
                            const Spacer(),
                            Text_Widget(text: cardData['count']!, fontSize: font14,fontweight: wt600,color: black1111,)
                          ],
                        ),
                      );

                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
