import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class CustomtabbarForSalesenquiries extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int EnquiriesCount;
  final int SalesCount;
  final int Follow_UpCount;
  const CustomtabbarForSalesenquiries(
      {super.key,
        required this.onCategorySelected,
        required this.EnquiriesCount,
        required this.SalesCount,
        required this.Follow_UpCount});

  @override
  State<CustomtabbarForSalesenquiries> createState() => _CustomtabbarForSalesenquiriesState();
}

class _CustomtabbarForSalesenquiriesState extends State<CustomtabbarForSalesenquiries> {
  String selectedCategory = "Enquiries";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      height: 45,
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildTab(
            title: "Enquiries",
            count: widget.EnquiriesCount,
            isSelected: selectedCategory == "Enquiries",
            onTap: () => selectCategory("Enquiries"),
          ),
          sizedBoxWT10,
          _buildTab(
            title: "Sales",
            count: widget.SalesCount,
            isSelected: selectedCategory == "Sales",
            onTap: () => selectCategory("Sales"),
          ),
          sizedBoxWT10,
          _buildTab(
            title: "Follow-Up",
            count: widget.Follow_UpCount,
            isSelected: selectedCategory == "Follow-Up",
            onTap: () => selectCategory("Follow-Up"),
          ),
        ],
      ),
    );
  }

  Widget _buildTab({
    required String title,
    required int count,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        height: 27,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          color: isSelected ? blue3F9D : greyF3F3,
        ),
        child: Center(
          child: Row(
            children: [
              Text_Widget(
                text: title,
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