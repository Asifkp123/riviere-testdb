import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class BuildSettingsCard extends StatelessWidget {
  final Color itemColor;
  final int number;
  final double? cardWidth;

  const BuildSettingsCard({
    super.key,
    required this.itemColor,
    required this.number,
    this.cardWidth,
  });

  @override
  Widget build(BuildContext context) {
    final width = cardWidth ?? MediaQuery.of(context).size.width / 1.2;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: whiteFFFF,
        image: const DecorationImage(
          image: AssetImage("assets/deliverInfoCardBgImage.png"),
          scale: 3,
          fit: BoxFit.fill,
        ),
      ),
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
                color: itemColor,
              ),
              Text_Widget(
                text: "SHADIYA STC BUILDING",
                fontSize: font17,
                fontweight: wt700,
                color: itemColor,
              ),
            ],
          ),
          Row(
            children: [
              Image.asset(
                "assets/icons/water_bottle.png",
                scale: 2.5,
                color: itemColor,
              ),
              sizedBoxWT8,
              Text_Widget(
                text: "100",
                fontSize: font16,
                fontweight: wt600,
                color: itemColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class BuildSettingsCardAdmin extends StatelessWidget {
  final Color itemColor;
  final int number;
  final String buildingName;
  final int bottleCount;
  final double? cardWidth;

  const BuildSettingsCardAdmin({
    super.key,
    required this.itemColor,
    required this.number,
    required this.buildingName,
    required this.bottleCount,
    this.cardWidth,
  });

  @override
  Widget build(BuildContext context) {
    final width = cardWidth ?? MediaQuery.of(context).size.width / 1.2;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: whiteFFFF,
        image: const DecorationImage(
          image: AssetImage("assets/deliverInfoCardBgImage.png"),
          scale: 3,
          fit: BoxFit.fill,
        ),
      ),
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
                color: itemColor,
              ),
              Text_Widget(
                text: buildingName,
                fontSize: font17,
                fontweight: wt700,
                color: itemColor,
              ),
            ],
          ),
          Row(
            children: [
              Image.asset(
                "assets/icons/water_bottle.png",
                scale: 2.5,
                color: itemColor,
              ),
              sizedBoxWT8,
              Text_Widget(
                text: "$bottleCount",
                fontSize: font16,
                fontweight: wt600,
                color: itemColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
