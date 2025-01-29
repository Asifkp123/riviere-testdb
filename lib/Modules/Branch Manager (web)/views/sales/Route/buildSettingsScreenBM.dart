import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../SalesManager/views/SalesManScreen/Widgets/buildSettingsCard.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';

class BuildSettingsScreenGM extends StatelessWidget {
  const BuildSettingsScreenGM({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForBM>(context);
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Column(
            children: [
              sizedBoxHT20,
              _buildHeader(context, width),
              sizedBoxHT20,
              _buildSettingsContainer(width),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 284,
              child: SecondaryButton_Widget(
                text: 'Cancel',
                onPressed: () {
                  provider.backRoutDetailForSalesScreen();
                },
              ),
            ),
            sizedBoxWT10,
            SizedBox(
              width: 284,
              child: PrimaryButton_Widget(
                text: "Submit",
                onPressed: () {
                  provider.backRoutDetailForSalesScreen();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double width) {
    final provider = Provider.of<DashboardScreenControllerForBM>(context);
    return Container(
      child: Container(
        height: 72,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 4,
        ),
        decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: CupertinoColors.inactiveGray.withOpacity(0.34))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            InkWell(
              onTap: () {
                provider.backRoutDetailForSalesScreen();
              },
              child: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                        color: CupertinoColors.inactiveGray.withOpacity(0.34)),
                    shape: BoxShape.circle),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: grey4F4F,
                  size: 16,
                ),
              ),
            ),
            sizedBoxWT15,
            Text_Widget(
              text: "Building Settings",
              fontSize: 18,
              fontweight: FontWeight.w500,
              color: black1111,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsContainer(double width) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: whiteFFFF,
        border: Border.all(color: whiteEBEB),
      ),
      child: Column(
        children: [
          _buildLegendRow(),
          sizedBoxHT20,
          _buildCardColumn(width, blue3F9D, [109, 110, 111]),
          sizedBoxHT8,
          _buildAlignedCardColumn(width, orange770A, [112, 113], isEnd: true),
          sizedBoxHT8,
          _buildCardRow(width, blue3F9D, [114]),
          sizedBoxHT8,
          _buildAlignedCardColumn(width, orange770A, [115, 116, 117],
              isEnd: true),
          sizedBoxHT8,
          _buildCardRow(width, blue3F9D, [118]),
          sizedBoxHT20,
          // _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildLegendRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildLegendItem("Salesman - A", blue56CF),
        _buildLegendItem("Salesman - B", orange770A),
      ],
    );
  }

  Widget _buildLegendItem(String text, Color color) {
    return Row(
      children: [
        Container(
            color: color,
            padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 1.5)),
        sizedBoxWT3,
        CircleAvatar(backgroundColor: color, radius: 2),
        sizedBoxWT3,
        Text_Widget(
            text: text, fontSize: font12, fontweight: wt600, color: color),
      ],
    );
  }

  Widget _buildCardColumn(double width, Color color, List<int> numbers) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: numbers
          .map((number) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: BuildSettingsCard(
                    itemColor: color,
                    number: number,
                    cardWidth: width / 3.87,
                  ),
                ),
              ))
          .toList(),
    );
  }

  Widget _buildAlignedCardColumn(double width, Color color, List<int> numbers,
      {bool isEnd = false}) {
    return Row(
      mainAxisAlignment:
          isEnd ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        Column(
          children: numbers
              .map((number) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: BuildSettingsCard(
                      itemColor: color,
                      number: number,
                      cardWidth: width / 3.87,
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildCardRow(double width, Color color, List<int> numbers) {
    return Row(
      children: numbers
          .map((number) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: BuildSettingsCard(
                  itemColor: color,
                  number: number,
                  cardWidth: width / 3.87,
                ),
              ))
          .toList(),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
            child: SecondaryButton_Widget(
          text: 'Cancel',
          onPressed: () {},
          backgroundColor: whiteF4F4,
        )),
        sizedBoxWT20,
        Expanded(child: PrimaryButton_Widget(text: 'Submit', onPressed: () {})),
      ],
    );
  }
}
