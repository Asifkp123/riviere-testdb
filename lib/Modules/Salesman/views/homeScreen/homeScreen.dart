import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/categorySection.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/modeSection.dart';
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
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: CircleAvatar(
          backgroundColor: whiteFFFF,
          radius: 2,
          child: CircleAvatar(
            radius: 15,
            backgroundImage: AssetImage('assets/person.png'),
            backgroundColor: grey,
          ),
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
            Row(
              children: [
                Text_Widget(
                    text: "Root No :101 A",
                    fontSize: 12.73,
                    fontweight: FontWeight.w600,
                    color: grey5454),
                InkWell(
                  onTap: () {},
                  child: Icon(
                    Icons.keyboard_arrow_down,
                    color: blue3F9D,
                  ),
                )
              ],
            ),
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
                padding: EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(20)),
                child: HorizontalCalendar()),
            sizedBoxHT10,
            Modesection(),
            sizedBoxHT10,
            
            Categorysection(),
            sizedBoxHT10,
            SearchBar_Widget(),
            PhoneordersheadersectionWidgets(),
            sizedBoxHT10,
            SizedBox(
              height: height,
              child: ListView.separated(
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => DeliveryInfoCardWidgets(
                        bottleCount: '100',
                        locationName: '109 A - SHADIYA STC BUILDING',
                      ),
                  separatorBuilder: (context, index) => sizedBoxHT10,
                  itemCount: 3),
            ),
          ],
        ),
      ),
    );
  }
}
