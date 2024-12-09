import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';

class CustomtabBarExecutive extends StatelessWidget {
  final Function(String) onCategorySelected;

  const CustomtabBarExecutive({
    super.key,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final categoryProvider = Provider.of<Salesmanhomescreencontroller>(context);
    String selectedCategory = categoryProvider.selectedCategory;

    return Container(
      width: width,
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
            // Tab for "Customers"
            _buildCategoryTab(
              context,
              categoryProvider,
              "Customers",
              '5',
              selectedCategory,
            ),
            sizedBoxWT10,

            // Tab for "Customer Refused"
            _buildCategoryTab(
              context,
              categoryProvider,
              "Customer Refused",
              '2',
              selectedCategory,
            ),
            sizedBoxWT10,

            // Tab for "Customer Not Reachable"
            _buildCategoryTab(
              context,
              categoryProvider,
              "Customer Not Reachable",
              '3',
              selectedCategory,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTab(
    BuildContext context,
    Salesmanhomescreencontroller categoryProvider,
    String category,
    String count,
    String selectedCategory,
  ) {
    return BasicButton_Widget(
      text: category,
      fontSize: font14,
      fontweight: FontWeight.w400,
      text1: count,
      onPressed: () {
        categoryProvider.selectCategory(category);
        onCategorySelected(category);
      },
      backgroundColor: selectedCategory == category
          ? blue3F9D
          : const Color.fromRGBO(243, 243, 243, 1),
      textColor: selectedCategory == category ? Colors.white : Colors.black,
    );
  }
}
