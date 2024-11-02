import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/PhoneOrdersHeaderSection_Widgets.dart';

import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';

import 'package:riviere/Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import 'package:riviere/Widgets/deliveryInfoCard_Widgets.dart';

import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: greyF4F5,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: CircleAvatar(
          radius: 0.1,
          backgroundImage: AssetImage('assets/person.png'),
          backgroundColor: grey,
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(
              text: "Name",
              fontSize: 12.73,
              fontweight: FontWeight.w600,
              color: blue3F9D,
            ),
            Text_Widget(
                text: "Root No :101 A",
                fontSize: 12.73,
                fontweight: FontWeight.w600,
                color: grey5454),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.notifications_outlined,
              color: blue3F9D,
            ),
          ),
          IconButton(
              onPressed: () {},
              icon: Icon(
                Icons.info_outline,
                color: blue3F9D,
              ))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14.55),
        child: ListView(
          children: [
            Container(
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(20)),
                child: HorizontalCalendar()),
            sizedBoxHT10,
            Row(
              children: [
                IconTextButton_Widget(
                    image: 'assets/icons/ExpandModeIcon.png',
                    borderRadius: 10,
                    backgroundColor: whiteFFFF,
                    labelColor: blue3F9D,
                    fontSize: 12.73,
                    label: "Expand Mode",
                    scale: 1,
                    onPressed: () {}),
                IconTextButton_Widget(
                    image: 'assets/icons/compactModeIcon.png',
                    borderRadius: 10,
                    backgroundColor: whiteFFFF,
                    labelColor: blue3F9D,
                    fontSize: 12.73,
                    label: "Compact Mode",
                    scale: 1,
                    onPressed: () {})
              ],
            ),
            sizedBoxHT10,
            SearchBar_Widget(),
            PhoneordersheadersectionWidgets(),
            sizedBoxHT10,
            ListView.separated(
                itemBuilder: (context, index) => DeliveryInfoCardWidgets(),
                separatorBuilder: (context, index) => sizedBoxHT10,
                itemCount: 10)
          ],
        ),
      ),
    );
  }
}
