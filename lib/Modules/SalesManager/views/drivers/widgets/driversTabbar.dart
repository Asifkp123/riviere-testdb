import 'package:ant_design_flutter/ant_design_flutter.dart';

import '../../../../../Constants/myColors.dart';

class DriverTabBar extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onTabIndexChanged;
  final Color selectedColor;
  final Color unselectedColor;

  const DriverTabBar({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onTabIndexChanged,
    this.selectedColor = blue3F9D,
    this.unselectedColor = greyF3F3,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border:Border.all(
          color: const Color(0xFFE6E6E6),
          width: 0.5,
        ),
        borderRadius: BorderRadius.circular(10.91),
        color: Colors.white,
      ),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: categories.asMap().entries.map((entry) {
          int index = entry.key;
          String category = entry.value;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5), // Adds spacing
              child: CategoryTab(
                title: category,
                isSelected: selectedCategory == category,
                selectedColor: selectedColor,
                unselectedColor: unselectedColor,
                onTap: () {
                  onCategorySelected(category);
                  onTabIndexChanged(index);
                },
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}


class CategoryTab extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;
  final Color selectedColor;
  final Color unselectedColor;

  const CategoryTab({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
    required this.selectedColor,
    required this.unselectedColor,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : unselectedColor,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
            Container(
             padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
              decoration: BoxDecoration(
                color: Color(0x15fffffff),
                borderRadius: BorderRadius.circular(18)
              ),
              child: Center(child: Text("258",style: TextStyle(color: whiteFFFF),)),
            )

          ],
        ),
      ),
    );
  }
}
