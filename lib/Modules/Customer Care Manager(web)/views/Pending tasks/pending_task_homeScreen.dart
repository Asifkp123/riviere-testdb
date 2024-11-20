import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../widgets/CustomPendingTaskTabBar.dart';

class PendingTaskHomeScreen extends StatelessWidget {
  const PendingTaskHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;

    final mProvider = Provider.of<MainProvider>(context);
    final selectedCategory = mProvider.selectedPTCategory;

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: basePadding,vertical: basePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sizedBoxHT10,
            Container(
              height: screenHeight * 0.08,
              padding: EdgeInsets.symmetric(
                horizontal: basePadding,
                vertical: basePadding,
              ),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular((screenWidth / 1920) * 30),
              ),
              child: Padding(
                padding: EdgeInsets.only(left: basePadding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.arrow_back_ios_new,
                      color: grey4F4F,
                      size: baseIconSize,
                    ),
                    SizedBox(width: basePadding),
                    Expanded(
                      child: Text_Widget(
                        text: "Pending Task",
                        fontSize: baseFontSize * 1.2,
                        fontweight: FontWeight.w600,
                        color: black1111,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            sizedBoxHT20,
            CustomPendingTaskTabs(
              onCategorySelected: (category) =>
                  mProvider.setSelectedCategory(category),
            ),
            sizedBoxHT10,
            _getContentForSelectedCategory(selectedCategory),
          ],
        ),
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category) {
    switch (category) {
      case "Call Back":
        return const Text("call back content");
      case "Assigned to Call Center":
        return const Text("assigned to call center contents");
      case "Cancelled Orders":
        return const Text("cancelled orders contents");
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}

