import 'package:flutter/material.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Constants/fontSize.dart';
import '../Constants/fontWeights.dart';
import '../Constants/myColors.dart';

class PetBottlesWidget extends StatelessWidget {
  PetBottlesWidget({super.key});

  List<String> PetBottlesImages = [
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
  ];
  List PetNames = [
    "220 ml x 1 Carton",
    "330 ml x 24 Pcs",
    "500 ml x 24 Pcs",
    "1.5 Ltr x 12 Pcs",
  ];
  List count = [
    "4",
    "3",
    '20',
    "10",
  ];
  List<double> scales = [
    3,
    2.6,
    2.3,
    1,
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: PetBottlesImages.length,
      shrinkWrap: true,
      itemBuilder: (BuildContext context, int index) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
          width: width / 1.1,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: whiteFFFF,
          ),
          child: Row(
            children: [
              Container(
                height: 50,
                width: 50,
                margin: EdgeInsets.only(right: 10),
                padding: EdgeInsets.all(3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: grey0D0D,
                      blurRadius: 1,
                      spreadRadius: 1,
                    ),
                  ],
                  color: whiteFFFF,
                ),
                child:
                    Image.asset(PetBottlesImages[index], scale: scales[index]),
              ),
              Text_Widget(
                text: PetNames[index],
                fontSize: font14,
              ),
              const Spacer(),
              Text_Widget(
                text: count[index],
                fontSize: font16,
                fontweight: wt600,
              ),
            ],
          ),
        );
      },
    );
  }
}
