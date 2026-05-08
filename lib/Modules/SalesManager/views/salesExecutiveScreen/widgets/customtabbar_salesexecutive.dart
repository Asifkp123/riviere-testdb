import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';

class CustomtabbarSalesexecutive extends StatelessWidget {
  final Function(String) onCategorySelected;
  const CustomtabbarSalesexecutive({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var isWeb=width>600;
    return Consumer<SalesManagerMainProvider>(
      builder: (context1,admin,child) {
        return Consumer<MainProvider>(
          builder: (context, provider, child) {
            String selectedCategory = provider.selectedCategoryExecutive;

            return Container(
              height: isWeb?60:50,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10.91),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildTab(
                      title: "Active",
                      secondtext: admin.salesExecutiveListAcitve.length.toString(),
                      isSelected: selectedCategory == "Active",
                      onTap: () {
                        onCategorySelected("Active");
                        provider.setSelectedCategoryExecutive("Active");
                        provider.setPageIndex(0);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildTab(
                      title: "Vacation",
                      secondtext: admin.salesExecutiveListVacation.length.toString(),
                      isSelected: selectedCategory == "Vacation",
                      onTap: () {
                        onCategorySelected("Vacation");
                        provider.setSelectedCategoryExecutive("Vacation");
                        provider.setPageIndex(1);
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }
    );
  }

  Widget _buildTab({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
    required String secondtext,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? blue3F9D : greyF3F3,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text_Widget(
              text: title,
              fontSize: 14,
              color: isSelected ? Colors.white : Colors.black,
            ),
            if (isSelected) ...[
              sizedBoxWT5,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0x15FFFFFF),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Center(
                  child: Text(
                    secondtext,
                    style: const TextStyle(color: whiteFFFF),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
