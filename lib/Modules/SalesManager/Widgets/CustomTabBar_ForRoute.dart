import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_box_shadow/flutter_inset_box_shadow.dart';
import 'package:riviere/Constants/myColors.dart';


class CustomToggleSwitchForRoute extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onToggleIndexChanged;
  final Color ?selectedContainerColor;

  const CustomToggleSwitchForRoute({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onToggleIndexChanged,
    this.selectedContainerColor=blue3F9D,
  });

  @override
  Widget build(BuildContext context) {
    return Container(

      padding: const EdgeInsets.symmetric(vertical: 4,horizontal: 4),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(12)
      ),
     
      child: Container(

        width: double.infinity,
        decoration: BoxDecoration(
        border: Border.all(
              color: whiteE6E6,
              width: 0.5
            ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Color(0xFFF4F4F4),
            ),
            BoxShadow(
              offset: Offset(2, 2),
              blurRadius: 15,
              spreadRadius: 8,
              color: Color.fromARGB(80, 0, 0, 0),
              inset: true,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(categories.length, (index) {
            final String category = categories[index];
            final bool isSelected = category == selectedCategory;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  onCategorySelected(category);
                  onToggleIndexChanged(index);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: isSelected
                        ? const Color(0xFFDBF3FF) // #DBF3FF for selected category
                        : const Color(0xFFE6E6E6), // Grey for non-selected category
                  ),
                  child: Center(
                    child: Text(
                      category,
                      style: TextStyle(
                        color: isSelected ? Colors.black : grey5454,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
