import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';

import '../../../controllers/Salesman/salesmanController_SalesManager.dart';

class CustomtabBarExecutive extends StatelessWidget {
  final Function(String) onCategorySelected;

  const CustomtabBarExecutive({
    super.key,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final categoryProvider = Provider.of<SalesmanController_SalesManager>(context);
    String selectedCategory = categoryProvider.selectedForsalesExeCustCategory;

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
              "All Customers",
              '5',
              selectedCategory,
              "assets/CustomersNew.png",
              3
            ),
            sizedBoxWT10,

            // Tab for "Customer Refused"
            _buildCategoryTab(
              context,
              categoryProvider,
              "My Referrals",
              '2',
              selectedCategory,
              "assets/images/peopleCommunity.png",
              3

            ),
            sizedBoxWT10,

            // Tab for "Customer Not Reachable"
            _buildCategoryTab(
              context,
              categoryProvider,
              "Inactive",
              '3',
              selectedCategory,
              "assets/images/remove.png",
              3
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTab(
    BuildContext context,
      SalesmanController_SalesManager categoryProvider,
    String category,
    String count,
    String selectedCategory,
      String image,
      double scale,
  ) {
    return BasicButton_WidgetWithIcon(
      text: category,
      fontSize: font12,
      fontweight: FontWeight.w400,
      text1: count,
      onPressed: () {
        categoryProvider.selectCategory(category);
        onCategorySelected(category);
      },
      backgroundColor: selectedCategory == category
          ? blue3F9D
          : const Color.fromRGBO(243, 243, 243, 1),
      textColor: selectedCategory == category ? Colors.white : blue2C3F,
      image: image, scale: scale, imageColor: selectedCategory == category ? Colors.white : blue2C3F,
    );
  }
}
