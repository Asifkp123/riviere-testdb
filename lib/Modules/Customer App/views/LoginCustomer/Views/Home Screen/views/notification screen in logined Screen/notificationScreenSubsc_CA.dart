import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Providers/MainProvider.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import 'allNotificationScreen.dart';
import 'informationScreen.dart';
import 'offersScreen.dart';

class NotificationScreenLogined_CA extends StatelessWidget {
  NotificationScreenLogined_CA({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            toolbarHeight: 67,
            backgroundColor: whiteF9F9,
            title: Text_Widget(
              text: 'Notification',
              fontSize: font18,
              fontweight: wt500,
            ),
            centerTitle: true,
            leading: IconButton(
              onPressed: () {
                back(context);
              },
              icon: Icon(
                CupertinoIcons.back,
                size: 20,
              ),
            ),
          ),
          body: Consumer<MainProvider>(
            builder: (context, value, child) {
              return Container(
                color: whiteFFFF,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal:10),
                  child: Column(
                    children: [
                      // Tab buttons
                      SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 19),
                            child: NotificationTabButton(),
                          )),

                      // Content based on the current tab
                      Expanded(
                        child: value.currentLogInformationTab == 'All'
                            ? AllNotificationScreenLogined()
                            : value.currentLogInformationTab == 'Offers'
                            ? OffersNotificationScreenLogined()
                            : InformationNotificationScreenLogined(),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        )

    );
  }
}

class NotificationTabButton extends StatelessWidget {
  NotificationTabButton({
    Key? key,
  }) : super(key: key);

  final List<String> TabName = ['All', 'Offers', 'Information'];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Consumer<MainProvider>(
      builder: (context, value, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center, // Centered alignment
          children: TabName.map((category) {
            final isSelected = value.currentLogInformationTab == category;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: GestureDetector(
                onTap: () {
                  value.updateLogInformationTab(category); // Dynamically update tab
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: 40, vertical: 11),
                  decoration: BoxDecoration(
                    border: Border.all(color: blue3F9D),
                    borderRadius: BorderRadius.circular(12),
                    color: isSelected ? blue3F9D : Colors.white,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: category,
                      fontSize: 14,
                      color: isSelected ? whiteFFFF : black0000,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
