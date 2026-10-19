import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';

class CustomtabbarSalesexecutive extends StatelessWidget {
  final List<String> categories;
  final Function(String) onCategorySelected;
  const CustomtabbarSalesexecutive({
    super.key,
    required this.onCategorySelected,
    this.categories = const ["Active", "Vacation", "Inactive"],
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var isWeb = width > 600;
    return Consumer<SalesManagerMainProvider>(
      builder: (context1, admin, child) {
        return Consumer<MainProvider>(
          builder: (context, provider, child) {
            String selectedCategory = provider.selectedCategoryExecutive;

            String getCount(String cat) {
              final lower = cat.trim().toLowerCase();
              if (lower == "active") {
                return admin.activeCountSalesMen.toString();
              } else if (lower == "vacation") {
                return admin.vacationCountSalesMan.toString();
              } else if (lower == "inactive" || lower == "inactive staff") {
                return admin.inactiveCountSalesMen.toString();
              }
              return "0";
            }

            return Container(
              height: isWeb ? 60 : 50,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(10.91),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: categories.asMap().entries.map((entry) {
                  final int index = entry.key;
                  final String cat = entry.value;
                  final bool isSelected =
                      selectedCategory.trim().toLowerCase() == cat.trim().toLowerCase();

                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: index > 0 ? 10.0 : 0.0),
                      child: _buildTab(
                        title: cat,
                        secondtext: getCount(cat),
                        isSelected: isSelected,
                        onTap: () {
                          onCategorySelected(cat);
                          provider.setSelectedCategoryExecutive(cat);
                          provider.setPageIndex(index);
                        },
                      ),
                    ),
                  );
                }).toList(),
              ),
            );
          },
        );
      },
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
