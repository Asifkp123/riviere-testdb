import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/homeScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/Inventory_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/containerWidgets/bottleStatus_Widgets.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class VehicleStatusScreen extends StatelessWidget {
  VehicleStatusScreen({super.key});
  List<Map<String, String>> petbottleCards = [
    {
      'text': "330 ml",
      'iconName': 'assets/icons/smalBottle.png',
      'count': '2',
    },
    {
      'text': "500 ml",
      'iconName': 'assets/icons/mediumBottle.png',
      'count': '2',
    },
    {
      'text': "1.5 Ltr",
      'iconName': 'assets/icons/1lbottle.png',
      'count': '2',
    },
  ];
  List<Map<String, String>> accessoriesCards = [
    {
      'text': "Hot & Coll Dispenser",
      'iconName': 'assets/hot&Cool Dispenser.png',
      'count': '2',
    },
    {
      'text': "Bottle Rak",
      'iconName': "assets/images/bottle rak.png",
      'count': '2',
    },
    {
      'text': "Mini Water Dispenser",
      'iconName': "assets/miniwaterdispenser.png",
      'count': '2',
    },
    {
      'text': "Manual Pump",
      'iconName': "assets/manual pump.png",
      'count': '2',
    },
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: width / 1.1,
                padding: const EdgeInsets.all(13),
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(
                      text: 'Daily Closing Status : ',
                      fontSize: font14,
                    ),
                    Text_Widget(
                      text: 'Pending',
                      color: orange9500,
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                  ],
                ),
              ),
              Bottlestatus_Widget(
                  showDamagedSection: false,
                  title: '5 Gallon Bottles - 50',
                  filledCount: '30',
                  emptyCount: '20',
                  damagedCount: ''),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text_Widget(
                  text: 'Pet Bottles',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount:
                    petbottleCards.length, // Use the length of the data list
                separatorBuilder: (context, index) =>
                    SizedBox(height: 13), // Separator widget
                itemBuilder: (context, index) {
                  final cardData = petbottleCards[
                      index]; // Get the data for the current index
                  return StatusCard(
                    text: cardData['text']!,
                    iconName: cardData['iconName']!,
                    count:
                        int.parse(cardData['count']!), // Convert count to int
                  );
                },
              ),
              SizedBox(
                height: 13,
              ),
              Text_Widget(
                text: 'Accessories',
                fontSize: font14,
                fontweight: wt600,
              ),
              SizedBox(
                height: 13,
              ),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount:
                    accessoriesCards.length, // Use the length of the data list
                separatorBuilder: (context, index) =>
                    SizedBox(height: 13), // Separator widget
                itemBuilder: (context, index) {
                  final cardData = accessoriesCards[
                      index]; // Get the data for the current index
                  return StatusCard(
                    text: cardData['text']!,
                    iconName: cardData['iconName']!,
                    count:
                        int.parse(cardData['count']!), // Convert count to int
                  );
                },
              ),
              SizedBox(
                height: 13,
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => InventoryScreen()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.only(left: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: blue8ED0,
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/icons/inventory_Icon.png',
                        scale: 2.5,
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Inventory',
                        fontSize: font14,
                        fontweight: wt500,
                        color: whiteFFFF,
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.navigate_next_outlined,
                            color: whiteFFFF, size: 17),
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }
}
