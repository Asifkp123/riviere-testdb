import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';
// Import the provider

class CustomTabBarThree extends StatelessWidget {
  final Function(String) onCategorySelected;
  final bool? showServiceTab;
  final String customersCount;
  const CustomTabBarThree(
      {super.key, required this.onCategorySelected, this.showServiceTab,required this.customersCount});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    final categoryProvider = Provider.of<SalesmenHomescreenProvider>(context);
    String selectedCategory = categoryProvider.selectedStatusCategory;
    return Container(
      // width: width / 1,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
              numberText:selectedCategory,
              fontSize: font13,
              fontweight: FontWeight.w400,
              text1:customersCount,
              onPressed: () {
                categoryProvider.selectCategory("Pending");
                onCategorySelected("Pending");
              },
              backgroundColor: selectedCategory == "Pending"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor: selectedCategory == "Pending" ? Colors.white : Colors.black,
            ),
            sizedBoxWT10,
            BasicButton_Widget(
              numberText:selectedCategory,
              text: "Completed",
              text1: customersCount,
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
              numberText:selectedCategory,
              text: "Cancelled",
              text1: customersCount,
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
