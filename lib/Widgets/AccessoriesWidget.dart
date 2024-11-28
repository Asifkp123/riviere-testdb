import 'package:flutter/cupertino.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../Constants/fontSize.dart';
import '../Constants/fontWeights.dart';
import '../Constants/myColors.dart';

class AccessoriesWidget extends StatelessWidget {
  AccessoriesWidget({super.key});

  List<String> PetBottlesImages = [

    "assets/bottleRak.png",
    "assets/dispenser_Img.png",
    "assets/hot&Cool Dispenser.png",
    "assets/manual pump.png",
  ];
  List PetNames = [

    "Bottle Rak",
    "Mini Water Dispenser",
    "Hot&Cool Dispenser",
    "Manual Pump"
  ];
  List count = [ "4", "20", '20', "28"];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      itemCount: 4,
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
                height: height / 19,
                width: width / 8,
                margin: EdgeInsets.only(right: 10),
                padding: EdgeInsets.all(6),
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
                child: Image(
                  image: AssetImage(PetBottlesImages[index]),
                ),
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
