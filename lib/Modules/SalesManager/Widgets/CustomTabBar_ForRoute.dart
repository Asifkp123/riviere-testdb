import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:riviere/Constants/myColors.dart';

class CustomToggleSwitchForRoute extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onToggleIndexChanged;
  final Color? selectedContainerColor;

  const CustomToggleSwitchForRoute({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onToggleIndexChanged,
    this.selectedContainerColor = blue3F9D,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var isWeb = width > 600;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: whiteE6E6, width: 0.5),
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
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: isSelected
                        ? blue3F9D // #DBF3FF for selected category
                        : const Color(
                            0xFFE6E6E6), // Grey for non-selected category
                  ),
                  child: Center(
                    child: Text(
                      category,
                      style: TextStyle(
                        color: isSelected ? whiteFFFF : grey5454,
                        fontSize: isWeb ? 18 : 14,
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

class CustomToggleSwitchWithCountForNew extends StatelessWidget {
  final List<String> categories;
  final List<int> counts;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onToggleIndexChanged;
  final Color? selectedContainerColor;

  const CustomToggleSwitchWithCountForNew({
    super.key,
    required this.categories,
    required this.counts,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onToggleIndexChanged,
    this.selectedContainerColor,
  });

  @override
  Widget build(BuildContext context) {
    final blueColor = selectedContainerColor ?? const Color(0xFF008ED0);
    final whiteColor = const Color(0xFFFFFFFF);
    final greyBg = const Color(0xFFE6E6E6).withOpacity(0.67);
    final greyText = const Color(0xFF545454);
    final countBgSelected = whiteColor.withOpacity(0.27);
    final countBgUnselected = greyBg.withOpacity(0.5);
    final countTextSelected = whiteColor;
    final countTextUnselected = greyText;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          // border: Border.all(color: const Color(0xFFE6E6E6), width: 0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(categories.length, (index) {
            var width = MediaQuery.of(context).size.width;
            var isWeb = width > 600;
            final String category = categories[index];
            final int count = counts.length > index ? counts[index] : 0;
            final bool isSelected = category == selectedCategory;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  onCategorySelected(category);
                  onToggleIndexChanged(index);
                },
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Container(
                    // Fixed padding to prevent height increase
                    padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal:
                            8), // Reduced vertical padding for consistency
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isSelected ? blueColor : greyBg,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            category,
                            style: TextStyle(
                              color: isSelected ? whiteColor : greyText,
                              fontSize: isWeb ? 16 : 14,
                              fontWeight: FontWeight.w400,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (count > 0) ...[
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? countBgSelected
                                  : countBgUnselected,
                              shape: BoxShape.circle, // Round container
                              // border: Border.all(
                              //   color: isSelected ? whiteColor : greyText,
                              //   width: 0.5,
                              // ),
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 20,
                              minHeight: 20,
                            ),
                            child: Text(
                              count.toString(),
                              style: TextStyle(
                                color: isSelected
                                    ? countTextSelected
                                    : countTextUnselected,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ],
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
