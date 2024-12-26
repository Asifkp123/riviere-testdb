
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

Widget allContent(BuildContext context){
  var width = MediaQuery.of(context).size.width;
  return Column(
    children: [
      Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[200]!)
        ),
        child: Row(
          children: _buildHeaderItems(width),
        ),
      ),
      SizedBox(height: 10),
      Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[200]!)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset('assets/icons/personWithCircle.png', width: width/67.36),
                    SizedBox(width: 10),
                    Text('Muhammed Irfan',
                        style: TextStyle(fontSize: width/80, fontWeight: FontWeight.w500)),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Image.asset('assets/icons/buildingblackicon.png', width: width/67.36),
                    SizedBox(width: 10),
                    Text('Shadiya Building',
                        style: TextStyle(fontSize: width/80, fontWeight: FontWeight.w500)),
                    SizedBox(width: 10),
                    Row(
                      children: [
                        Image.asset('assets/icons/mage_building-b.png', width: width/67.36),
                        SizedBox(width: 4),
                        Text('101',
                            style: TextStyle(fontSize: width/91.42, color: Colors.grey[600])),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: _buildDetailsRow(width),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Text('Enquiry By: ',
                        style: TextStyle(fontSize: width/91.42, color: Colors.grey[600])),
                    Text('Muhammed Irfan',
                        style: TextStyle(fontSize: width/91.42)),
                  ],
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('20/06/2024 10:56 AM',
                    style: TextStyle(fontSize: width/91.42, color: Colors.grey[600])),
                SizedBox(height: 5),
                Row(
                  children: [
                    Image.asset(
                      'assets/mapButton.png',
                      scale: 4,
                    ),
                    sizedBoxWT8,
                    Image.asset(
                      'assets/whatsAppButton.png',
                      scale: 4,
                    ),
                    sizedBoxWT8,
                    Image.asset(
                      'assets/callButton.png',
                      scale: 4,
                    ),
                  ],
                ),
                SizedBox(height: 5),
               Text_Widget(text: 'Sales Executive', fontSize:width/91.42 ,fontweight: wt400,color: black1111,),
                SizedBox(height: 5),

              ],
            ),
          ],
        ),
      ),
    ],
  );
}

List<Widget> _buildHeaderItems(double width) {
  final List<Map<String, String>> items = [
    {'icon': 'assets/icons/personWithCircle.png', 'text': 'Customer'},
    {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
    {'icon': 'assets/icons/call.png', 'text': 'Phone'},
    {'icon': 'assets/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
    {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
    {'icon': 'assets/images/bed.png', 'text': 'Room'},
    {'icon': 'assets/images/location.png', 'text': 'Region'},
    {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
    {'icon': 'assets/icons/mage_building-b.png', 'text': 'Building No'},
    {'icon': 'assets/icons/customer id.png', 'text': 'Customer ID'},
    {'icon': 'assets/icons/price.png', 'text': 'Price'},
  ];

  return items.expand((item) => [
    Expanded(
      child: Row(
        children: [
          Image.asset(item['icon']!, width: width/67.36),
          SizedBox(width: 5),
          Text(item['text']!,
              style: TextStyle(fontSize: width/110.42, fontWeight: FontWeight.w400)),
          SizedBox(width: 5),
        ],
      ),
    ),
    
  ]).toList();
}

List<Widget> _buildDetailsRow(double width) {
  final List<Map<String, dynamic>> details = [
    {'icon': 'assets/icons/call.png', 'text': '055 748 3347', 'isBlue': false},
    {'icon': 'assets/icons/emptyGallonBottleNew.png', 'text': '2', 'isBlue': false},
    {'icon': 'assets/icons/floor.png', 'text': '5', 'isBlue': false},
    {'icon': 'assets/images/bed.png', 'text': '306', 'isBlue': false},
    {'icon': 'assets/images/location.png', 'text': 'Ajman', 'isBlue': true},
    {'icon': 'assets/icons/routeIcon.png', 'text': '109', 'isBlue': false},
  ];

  return details.expand((detail) => [
    Image.asset(detail['icon'],
      width: width/67.36,
      color: detail['isBlue'] ? Color(0xFF8ED0E0) : null,
    ),
    const SizedBox(width: 5),
    Text(
      detail['text'],
      style: TextStyle(
        fontSize: width/91.42,
        fontWeight: FontWeight.w400,
        color: detail['isBlue'] ? Color(0xFF8ED0E0) : Colors.black,
      ),
    ),
    SizedBox(width: 5),
  ]).toList();
}