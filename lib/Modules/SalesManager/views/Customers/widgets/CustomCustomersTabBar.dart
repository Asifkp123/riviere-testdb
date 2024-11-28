
import '../../../../../Constants/myColors.dart';
import 'package:flutter/material.dart';

// class CustomCustomersTabBar extends StatelessWidget {
//   final Function(String) onCategorySelected;
//
//   const CustomCustomersTabBar({super.key, required this.onCategorySelected});
//
//   @override
//   Widget build(BuildContext context) {
//     final categories = ["Inventory In", "Inventory Out"];
//
//     return Consumer<MainProvider>(
//       builder: (context, provider, child) {
//         String selectedCategory = provider.selectedCategory;
//
//         return Container(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey.shade300),
//             borderRadius: BorderRadius.circular(10.91),
//             color: Colors.white,
//           ),
//           width: double.infinity,
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: categories.map((category) {
//               return Expanded(
//                 child: CategoryTab(
//                   title: category,
//                   isSelected: selectedCategory == category,
//                   onTap: () {
//                     onCategorySelected(category);
//                     provider.setCategory(category);
//                     provider.setPageIndex(categories.indexOf(category));
//                   },
//                 ),
//               );
//             }).toList(),
//           ),
//         );
//       },
//     );
//   }
// }
//
// class CategoryTab extends StatelessWidget {
//   final String title;
//   final bool isSelected;
//   final VoidCallback onTap;
//
//   const CategoryTab({
//     super.key,
//     required this.title,
//     required this.isSelected,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           color: isSelected ? blue3F9D : Colors.grey.shade300,
//           borderRadius: BorderRadius.circular(5),
//         ),
//         child: Text(
//           title,
//           textAlign: TextAlign.center,
//           style: TextStyle(
//             color: isSelected ? Colors.white : Colors.black,
//           ),
//         ),
//       ),
//     );
//   }
// }

class CustomCustomerTabBar extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onTabIndexChanged;
  final Color selectedColor;
  final Color unselectedColor;

  const CustomCustomerTabBar({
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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : unselectedColor,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
