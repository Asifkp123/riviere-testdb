import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';


// for salseMen Tab.........
class SalesMenTabBar extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onTabIndexChanged;
  final Color selectedColor;
  final Color unselectedColor;

  const SalesMenTabBar({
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
    var width = MediaQuery.of(context).size.width;
    var isWeb = width > 600;
    final TabProvider = Provider.of<SalesExecutiveScreenProvider>(context);
    final salesMen = Provider.of<SalesManagerMainProvider>(context);
    final cleanSelected = selectedCategory.trim().toLowerCase();
    final bool hasInactive = categories.any((c) => c.trim().toLowerCase().startsWith("inactive"));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          Expanded(
            child: MenuScreenTab(
              height: isWeb ? 40 : 30,
              text: "Active",
              fontSize: isWeb ? font14 : 12,
              fontweight: FontWeight.w400,
              text1: salesMen.activeCountSalesMen.toString(),
              isSelected: cleanSelected == "active",
              onPressed: () {
                TabProvider.driverScreenSelectTab("Active");
                onCategorySelected("Active");
              },
              backgroundColor: cleanSelected == "active"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor: cleanSelected == "active" ? whiteFFFF : black0000,
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: MenuScreenTab(
              height: isWeb ? 40 : 30,
              text: "Vacation",
              fontSize: isWeb ? font14 : 12,
              text1: salesMen.vacationCountSalesMan.toString(),
              isSelected: cleanSelected == "vacation",
              onPressed: () {
                TabProvider.driverScreenSelectTab("Vacation");
                onCategorySelected("Vacation");
              },
              backgroundColor: cleanSelected == "vacation"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor: cleanSelected == "vacation" ? whiteFFFF : black0000,
            ),
          ),
          if (hasInactive) ...[
            sizedBoxWT10,
            Expanded(
              child: MenuScreenTab(
                height: isWeb ? 40 : 30,
                text: "Inactive",
                fontSize: isWeb ? font14 : 11,
                fontweight: FontWeight.w400,
                text1: salesMen.inactiveCountSalesMen.toString(),
                isSelected: cleanSelected == "inactive" || cleanSelected == "inactive staff",
                onPressed: () {
                  TabProvider.driverScreenSelectTab("Inactive");
                  onCategorySelected("Inactive");
                },
                backgroundColor: (cleanSelected == "inactive" || cleanSelected == "inactive staff")
                    ? blue3F9D
                    : const Color.fromRGBO(243, 243, 243, 1),
                textColor: (cleanSelected == "inactive" || cleanSelected == "inactive staff") ? whiteFFFF : black0000,
              ),
            ),
          ],
        ],
      ),
    );
  }
}


// for driverTab.....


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
    var width = MediaQuery.of(context).size.width;
    var isWeb=width>600;
    final TabProvider = Provider.of<SalesExecutiveScreenProvider>(context);
    final salesMen = Provider.of<SalesManagerMainProvider>(context);
    String selectedTab = TabProvider.driverScreenSelectedTab;
    final cleanSelected = selectedCategory.trim().toLowerCase();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          Expanded(
            child: MenuScreenTab(
              height: isWeb?40:30,
              text: "Active",
              fontSize: isWeb ? font14 : 12,
              fontweight: FontWeight.w400,
              text1: salesMen.activedriverList.length.toString(),
              onPressed: () {
                TabProvider.driverScreenSelectTab("Active");
                onCategorySelected("Active");
              },
              backgroundColor: cleanSelected == "active"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor: cleanSelected == "active" ? whiteFFFF : black0000,
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: MenuScreenTab(
              height: isWeb?40:30,
              text: "Vacation",
              fontSize: isWeb ? font14 : 12,
              text1: salesMen.vacationdriverList.length.toString(),
              onPressed: () {
                TabProvider.driverScreenSelectTab("Vacation");
                onCategorySelected("Vacation");
              },
              backgroundColor: cleanSelected == "vacation"
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor: cleanSelected == "vacation" ? whiteFFFF : black0000,
            ),
          ),
          sizedBoxWT10,
          Expanded(
            child: MenuScreenTab(
              height: isWeb?40:30,
              text: "Inactive Staff",
              fontSize: isWeb ? font14 : 11,
              text1: salesMen.inactiveDriverList.length.toString(),
              onPressed: () {
                TabProvider.driverScreenSelectTab("Inactive Staff");
                onCategorySelected("Inactive Staff");
              },
              backgroundColor: (cleanSelected == "inactive staff" || cleanSelected == "inactive")
                  ? blue3F9D
                  : const Color.fromRGBO(243, 243, 243, 1),
              textColor: (cleanSelected == "inactive staff" || cleanSelected == "inactive") ? whiteFFFF : black0000,
            ),
          ),
        ],
      ),
    );
  }
}


//
// class CategoryTab extends StatelessWidget {
//   final String title;
//   final bool isSelected;
//   final VoidCallback onTap;
//   final Color selectedColor;
//   final Color unselectedColor;
//
//   const CategoryTab({
//     super.key,
//     required this.title,
//     required this.isSelected,
//     required this.onTap,
//     required this.selectedColor,
//     required this.unselectedColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.all(5),
//         decoration: BoxDecoration(
//           color: isSelected ? selectedColor : unselectedColor,
//           borderRadius: BorderRadius.circular(5),
//         ),
//         child: Row(mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 color: isSelected ? Colors.white : Colors.black,
//               ),
//             ),
//             Container(
//              padding: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
//               decoration: BoxDecoration(
//                 color: Color(0x15fffffff),
//                 borderRadius: BorderRadius.circular(18)
//               ),
//               child: Center(child: Text("258",style: TextStyle(color: whiteFFFF),)),
//             )
//
//           ],
//         ),
//       ),
//     );
//   }
// }

class MenuScreenTab extends StatelessWidget {
  final String text;
  final String text1;
  final String? numberText;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  //final OutlinedBorder? shapeBorder;
  final FontWeight? fontweight;
  final Color? textColor;
  final bool? isSelected;

  double? width;
  double? height;
  double? fontSize;
  double? radius;
  EdgeInsetsGeometry? padding;

  MenuScreenTab({
    super.key,
    required this.text,
    required this.text1,
    this.numberText,
    required this.onPressed,
    this.backgroundColor,
    // this.shapeBorder,
    this.fontweight,
    this.textColor,
    this.isSelected,
    this.width,
    this.height,
    this.fontSize,
    this.radius,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: padding ?? EdgeInsets.symmetric(horizontal: width != null ? 15 : 4),
        height: height ?? 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: backgroundColor,
        ),
        child: Consumer<SalesExecutiveScreenProvider>(
            builder: (context1, val, child) {
          final selected = isSelected ?? (val.driverScreenSelectedTab.trim().toLowerCase() == text.trim().toLowerCase() ||
              (text.trim().toLowerCase().startsWith("inactive") && val.driverScreenSelectedTab.trim().toLowerCase().startsWith("inactive")));
          return Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: selected
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text_Widget(
                          text: text,
                          fontSize: fontSize ?? font14,
                          fontweight: fontweight,
                          color: textColor,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(3),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 3, horizontal: 5),
                            decoration: BoxDecoration(
                                color: white24,
                                borderRadius: BorderRadius.circular(10)),
                            child: Text_Widget(
                              text: text1,
                              fontSize: fontSize ?? font13,
                              color: textColor,
                            ),
                          ),
                        )
                      ],
                    )
                  : Text_Widget(
                      text: text,
                      fontSize: fontSize ?? font14,
                      fontweight: fontweight,
                      color: textColor,
                    ),
            ),
          );
        }),
      ),
    );
  }
}
