import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Widgets/buildSettingsCard.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class BuildingSettings extends StatelessWidget {
  const BuildingSettings({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Build Settings',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13),
          child: Column(
            children: [
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        color: blue56CF,
                        padding:
                            EdgeInsets.symmetric(horizontal: 38, vertical: 1.5),
                      ),
                      sizedBoxWT3,
                      CircleAvatar(
                        backgroundColor: blue56CF,
                        radius: 2,
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: "Salesman - A",
                        fontSize: font12,
                        fontweight: wt600,
                        color: blue56CF,
                      )
                    ],
                  ),
                  Row(
                    children: [
                      Text_Widget(
                        text: "Salesman - B",
                        fontSize: font12,
                        fontweight: wt600,
                        color: orange770A,
                      ),
                      sizedBoxWT3,
                      CircleAvatar(
                        backgroundColor: orange770A,
                        radius: 2,
                      ),
                      sizedBoxWT3,
                      Container(
                        color: orange770A,
                        padding:
                            EdgeInsets.symmetric(horizontal: 38, vertical: 1.5),
                      ),
                    ],
                  )
                ],
              ),
              sizedBoxHT10,
              Row(
                children: [
                  Column(
                    children: [
                      BuildSettingsCard(
                        ItemColor: blue3F9D,
                        number: 109,
                      ),
                      sizedBoxHT8,
                      BuildSettingsCard(
                        ItemColor: blue3F9D,
                        number: 110,
                      ),
                      sizedBoxHT8,
                      BuildSettingsCard(
                        ItemColor: blue3F9D,
                        number: 111,
                      ),
                    ],
                  ),
                ],
              ),
              sizedBoxHT8,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Column(
                    children: [
                      BuildSettingsCard(
                        ItemColor: orange770A,
                        number: 112,
                      ),
                      sizedBoxHT8,
                      BuildSettingsCard(
                        ItemColor: orange770A,
                        number: 113,
                      ),
                    ],
                  ),
                ],
              ),
              sizedBoxHT8,
              Row(
                children: [
                  BuildSettingsCard(
                    ItemColor: blue3F9D,
                    number: 114,
                  ),
                ],
              ),
              sizedBoxHT8,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Column(
                    children: [
                      BuildSettingsCard(
                        ItemColor: orange770A,
                        number: 115,
                      ),
                      sizedBoxHT8,
                      BuildSettingsCard(
                        ItemColor: orange770A,
                        number: 116,
                      ),
                      sizedBoxHT8,
                      BuildSettingsCard(
                        ItemColor: orange770A,
                        number: 117,
                      ),
                    ],
                  ),
                ],
              ),
              sizedBoxHT8,
              Row(
                children: [
                  BuildSettingsCard(
                    ItemColor: blue3F9D,
                    number: 118,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
