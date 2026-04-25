import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/Route_Controllers.dart';

class AddDriverForRoute extends StatelessWidget {
  final List<Map<String, String>> salesmen = [
    {
      'name': 'Ahsan Abdullah',
      'empId': '1030',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
    {
      'name': 'Amir',
      'empId': '1030',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
    {
      'name': 'Rahman Ali',
      'empId': '1030',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
    {
      'name': 'Samad',
      'empId': '1032',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
    {
      'name': 'Rashied',
      'empId': '1520',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
    {
      'name': 'Rahman Ali',
      'empId': '1030',
      'phone': '055 7483347',
      'eid': 'EID 784 9876 1234567 1',
    },
  ];

 AddDriverForRoute({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Add Driver',
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
        
            sizedBoxHT10,
            SearchBar_Widget(
              length: width / 1.08,
              label: "Search Name, EMP ID",
            ),
        
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: salesmen.length,
              itemBuilder: (context, index) {
                return Consumer<RouteProvider>(
                  builder: (context, provider, child) {
                    return GestureDetector(
                      onTap: () {
                        provider.setSelectedIndex(index);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15, vertical: 15),
                        margin: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 12),
                        decoration: BoxDecoration(
                          color: provider.selectedIndex == index
                              ? blueF3FF
                              : Colors.white,
                          borderRadius: BorderRadius.circular(10),

                          boxShadow: [
                            BoxShadow(
                              color: grey.withOpacity(0.1),
                              spreadRadius: 0.5,
                              blurRadius: 1,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Ahsan.png",
                                  scale: 4,
                                ),
                                sizedBoxWT10,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: salesmen[index]['name']!,
                                      fontSize: font14,
                                      fontweight: wt500,
                                      color: black1111,
                                    ),
                                    RichText(
                                      text: TextSpan(
                                        text: 'EMP ID ',
                                        style: TextStyle(
                                          color: grey5454,
                                          fontSize: font12,
                                          fontWeight: wt600,
                                        ),
                                        children: <TextSpan>[
                                          TextSpan(
                                            text: salesmen[index]['empId']!,
                                            style: TextStyle(
                                              color: blue8ED0,
                                              fontSize: font12,
                                              fontWeight: wt600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text_Widget(
                                      text: salesmen[index]['phone']!,
                                      fontSize: font10,
                                      fontweight: wt400,
                                      color: grey5454,
                                    ),
                                    Text_Widget(
                                      text: salesmen[index]['eid']!,
                                      fontSize: font10,
                                      fontweight: wt400,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            // Radio Button
                            Radio(
                              value: index,
                              groupValue: provider.selectedIndex,
                              onChanged: (value) {
                                provider.setSelectedIndex(value!);
                              },
                              activeColor: blue3F9D,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 18),
        decoration: BoxDecoration(
          color: whiteF7F7,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SecondaryButton_Widget(
                text: 'Cancel',
                onPressed: () {

                },
              ),
            ),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(
                text: 'Send Request',
                onPressed: () {
                  back(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
