import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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

class NotificationScreenCA extends StatelessWidget {
  NotificationScreenCA({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'Notification',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: 18,
                ),
              ),
              backgroundColor: Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: Consumer<MainProvider>(
                builder: (context, value, child) {
                  return Container(
                    color: whiteFFFF,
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
                          child: value.currentInformationTab == 'All'
                              ? AllNotificationScreen()
                              : value.currentInformationTab == 'Offers'
                              ? OffersScreenNotification_CA()
                              : InformationScreen(),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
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
            final isSelected = value.currentInformationTab == category;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: GestureDetector(
                onTap: () {
                  value.updateInformationTab(category); // Dynamically update tab
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: 38, vertical: 11),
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


