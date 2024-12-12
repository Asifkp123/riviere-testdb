import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class BuildSettingsCard extends StatelessWidget {
  final Color ItemColor;
  final int number;

  const BuildSettingsCard({
    super.key,
    required this.ItemColor,
    required this.number,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: width / 1.2,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: whiteFFFF,
          image: new DecorationImage(
            image: new AssetImage("assets/deliverInfoCardBgImage.png"),
            scale: 3,
            fit: BoxFit.fill,
          )),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: "$number A",
                fontSize: font17,
                fontweight: wt700,
                color: ItemColor,
              ),
              Text_Widget(
                text: "SHADIYA STC BUILDING",
                fontSize: font17,
                fontweight: wt700,
                color: ItemColor,
              )
            ],
          ),
          Row(
            children: [
              Image.asset(
                "assets/icons/water_bottle.png",
                scale: 2.5,
                color: ItemColor,
              ),
              sizedBoxWT8,
              Text_Widget(
                text: "100",
                fontSize: font16,
                fontweight: wt600,
                color: ItemColor,
              )
            ],
          )
        ],
      ),
    );
  }
}
