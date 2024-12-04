import 'package:flutter/material.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class SubserviceScreenTabbar extends StatefulWidget {
  final Function(String) onCategorySelected;

  SubserviceScreenTabbar({
    super.key,
    required this.onCategorySelected,
  });

  @override
  State<SubserviceScreenTabbar> createState() => _SubserviceScreenTabbarState();
}

class _SubserviceScreenTabbarState extends State<SubserviceScreenTabbar> {
  String selectedCategory = "Extra";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(child: buildTab("Extra")),
            const SizedBox(width: 5),
            Expanded(child: buildTab("Return")),
            const SizedBox(width: 5),
            Expanded(child: buildTab("Lost")),
            const SizedBox(width: 5),
            Expanded(child: buildTab("Cancel")),
          ],
        ),
      ),
    );
  }

  Widget buildTab(String category) {
    return InkWell(
      onTap: () => selectCategory(category),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10), // Reduced horizontal padding
        height: 27,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: selectedCategory == category ? blue3F9D : greyF3F3,
        ),
        child: Center(
          child: Text_Widget(
            text: category,
            fontSize: 12,
            fontweight: FontWeight.w400,
            color: selectedCategory == category ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}


