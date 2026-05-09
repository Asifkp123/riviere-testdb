import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/basicButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomerScreenTabBar extends StatelessWidget {
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final int CustomerCount;
  final int EnqiriesCount;
  final int SalesCount;
  final int Follow_UpCount;
  final int CancelledCount; // New
  final String fromWhere; // 👈 new field

  const CustomerScreenTabBar({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.CustomerCount,
    required this.EnqiriesCount,
    required this.SalesCount,
    required this.Follow_UpCount,
    required this.CancelledCount, // New
    required this.fromWhere, // 👈 new param
  });


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      // height: 45,
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            sizedBoxWT10,

            // 👇 Hide "Customers" tab if fromWhere == 'BRANCH_MANAGER'
            // if (fromWhere != 'BRANCH_MANAGER') ...[
              _buildTab("Customers", CustomerCount,context),
              sizedBoxWT10,
            // ],

            _buildTab("Enquiries", EnqiriesCount,context),
            sizedBoxWT10,
            _buildTab("Sales", SalesCount,context),
            sizedBoxWT10,
            _buildTab("Follow-Up", Follow_UpCount,context),
            sizedBoxWT10,
            _buildTab("Cancelled", CancelledCount,context),
            sizedBoxWT10,
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String category, int count,BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    bool isSelected = selectedCategory == category;
    return InkWell(
      onTap: () => onCategorySelected(category),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        height: width > 600 ? 40 : 27,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: isSelected ? blue3F9D : greyF3F3,
        ),
        child: Center(
          child: Row(
            children: [
              Text_Widget(
                text: category,
                fontSize: 12,
                fontweight: FontWeight.w400,
                color: isSelected ? Colors.white : Colors.black,
              ),
              if (isSelected && count > 0) ...[
                sizedBoxWT10,
                Container(
                  height: 20,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(29, 255, 255, 255),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: count.toString(),
                      fontSize: 12,
                      fontweight: FontWeight.w400,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
