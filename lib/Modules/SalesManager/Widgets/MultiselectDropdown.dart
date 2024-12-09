import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../controllers/Route_Controllers.dart';


class MultiSelectDropdown extends StatelessWidget {
  final String title;
  final List<String> items;
  final double fontSize;
  final FontWeight fontWeight;
  final Color textColor;
  final Alignment? titleAlignment;
  final bool isSecondRoute;

  const MultiSelectDropdown({
    super.key,
    required this.title,
    required this.items,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w400,
    this.textColor = grey5454,
    this.titleAlignment,
    this.isSecondRoute = false,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RouteProvider>(context);

    final bool isDropdownOpen = isSecondRoute
        ? provider.isDropdownOpenRoute2
        : provider.isDropdownOpenRoute1;

    final List<String> selectedItems = isSecondRoute
        ? provider.selectedItemsRoute2
        : provider.selectedItemsRoute1;

    final VoidCallback toggleDropdown = isSecondRoute
        ? provider.toggleDropdownRoute2
        : provider.toggleDropdownRoute1;

    final Function(String) toggleItemSelection = isSecondRoute
        ? provider.toggleItemSelectionRoute2
        : provider.toggleItemSelectionRoute1;

    final String displayText = isSecondRoute
        ? provider.getDisplayTextRoute2(title)
        : provider.getDisplayTextRoute1(title);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: titleAlignment ?? const Alignment(-0.88, 0),
          child: Text(
            title,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                color: grey5454,
                fontSize: font14,
                fontWeight: wt400,
              ),
            ),
          ),
        ),
        const SizedBox(height: 2),
        GestureDetector(
          onTap: toggleDropdown,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  displayText,
                  style: TextStyle(
                    color: textColor,
                    fontSize: fontSize,
                    fontWeight: fontWeight,
                  ),
                ),
                Icon(
                  isDropdownOpen
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
        if (isDropdownOpen)
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                if (selectedItems.length >= provider.maxSelections)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Maximum ${provider.maxSelections} selections allowed',
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Row(
                    children: [
                      Image.asset("assets/images/corporate_fare.png",
                        scale: 4,color: blue3F9D,),
                      const SizedBox(width: 5),
                      Text(
                        '4',
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: fontWeight,
                          color: blue3F9D,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Image.asset('assets/icons/user-group.png', scale: 4,color: blue3F9D,),
                      const SizedBox(width: 5),
                      Text(
                        '13',
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: fontWeight,
                          color: blue3F9D,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Image.asset('assets/images/emptyBottle.png',
                        scale: 4,color: blue3F9D,),
                      const SizedBox(width: 5),
                      Text(
                        '18',
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: fontWeight,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),

                ),
                ...items.map((item) {
                  return GestureDetector(
                    onTap: () => toggleItemSelection(item),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 12),
                      decoration: BoxDecoration(
                        color: selectedItems.contains(item)
                            ? greenFFE8
                            : null,
                      ),
                      child: Row(
                        children: [
                          Image.asset("assets/images/corporate_fare.png",
                              scale: 4),
                          const SizedBox(width: 5),
                          Text(
                            item,
                            style: TextStyle(
                              fontSize: fontSize,
                              fontWeight: fontWeight,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Image.asset('assets/icons/user-group.png', scale: 4,color: black1111,),
                          const SizedBox(width: 5),
                          Text(
                            '4',
                            style: TextStyle(
                              fontSize: fontSize,
                              fontWeight: fontWeight,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Image.asset('assets/images/emptyBottle.png',
                              scale: 4),
                          const SizedBox(width: 5),
                          Text(
                            '2',
                            style: TextStyle(
                              fontSize: fontSize,
                              fontWeight: fontWeight,
                              color: textColor,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              color: selectedItems.contains(item)?greenC346:Colors.transparent,
                              border: Border.all(color: selectedItems.contains(item)?Colors.transparent:greyF6F6E),
                              shape: BoxShape.circle,
                            ),
                            child: selectedItems.contains(item) ?const Icon(
                              Icons.check,
                              color: whiteFFFF,
                              size: 15,
                            ):null,
                          ),
                        ],
                      ),

                    ),
                  );
                }),

              ],
            ),
          ),
        if (isDropdownOpen) sizedBoxHT20,
        if (isDropdownOpen) Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SecondaryButton_Widget(text: 'Clear', onPressed: (){

            },
              borderColor: black1111,
              textColor: black1111,

            ),
            PrimaryButton_Widget(backgroundColor:blue8ED0,text: 'Continue', onPressed: (){

            })
          ],
        ),
        if (selectedItems.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 10),
            child: Row(
              children: [
                Image.asset(
                  "assets/images/corporate_fare.png",
                  scale: 4,
                  color: blue3F9D,
                ),
                const SizedBox(width: 5),
                const Text(
                  '4',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: blue3F9D,
                  ),
                ),
                const SizedBox(width: 10),
                Image.asset(
                  'assets/icons/user-group.png',
                  scale: 4,
                  color: blue3F9D,
                ),
                const SizedBox(width: 5),
                Text(
                  '4',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: wt500,
                    color: blue3F9D,
                  ),
                ),
                const SizedBox(width: 10),
                Image.asset(
                  'assets/images/emptyBottle.png',
                  scale: 4,
                  color: blue3F9D,
                ),
                const SizedBox(width: 5),
                Text(
                  '18',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: wt500,
                    color: blue3F9D,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}