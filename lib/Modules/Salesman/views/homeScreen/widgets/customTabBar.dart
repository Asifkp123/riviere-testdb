import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';
// Import the provider

class CustomTabBar extends StatelessWidget {
  final Function(String) onCategorySelected;
  final bool? showServiceTab;
  CustomTabBar(
      {super.key, required this.onCategorySelected, this.showServiceTab});

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<Salesmanhomescreencontroller>(context);
    String selectedCategory = categoryProvider.selectedCategory;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            BasicButton_Widget(
              text: "Pending",
              fontSize: font14,
              fontweight: FontWeight.w400,
              text1: '5',
              onPressed: () {
                categoryProvider.selectCategory("Pending");
                onCategorySelected("Pending");
              },
              backgroundColor: selectedCategory == "Pending"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Pending" ? Colors.white : Colors.black,
            ),
            sizedBoxWT10,
            if (showServiceTab == true)
              BasicButton_Widget(
                text: "Service Requests",
                text1: '1',
                onPressed: () {
                  categoryProvider.selectCategory("Service Requests");
                  onCategorySelected("Service Requests");
                },
                backgroundColor: selectedCategory == "Service Requests"
                    ? blue3F9D
                    : const Color.fromRGBO(243, 243, 243, 1),
                textColor: selectedCategory == "Service Requests"
                    ? Colors.white
                    : Colors.black,
              ),
            sizedBoxWT10,
            BasicButton_Widget(
              text: "Completed",
              text1: '3',
              onPressed: () {
                categoryProvider.selectCategory("Completed");
                onCategorySelected("Completed");
              },
              backgroundColor: selectedCategory == "Completed"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Completed" ? Colors.white : Colors.black,
            ),
            sizedBoxWT10,
            BasicButton_Widget(
              text: "Cancelled",
              text1: '',
              onPressed: () {
                categoryProvider.selectCategory("Cancelled");
                onCategorySelected("Cancelled");
              },
              backgroundColor: selectedCategory == "Cancelled"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor:
                  selectedCategory == "Cancelled" ? Colors.white : Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
