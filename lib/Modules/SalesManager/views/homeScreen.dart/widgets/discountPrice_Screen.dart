import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';

class DiscountPriceScreen extends StatelessWidget {
  const DiscountPriceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Discount Price',
        fontWeight: wt600,
        fontSize: 16,
      ),
      body: Column(
        children: [
          sizedBoxHT10,
          CustomTabBarForSm(
            categories: const ['Pending', 'Approved', 'Reject'],
            counts: [0,1,3],
            selectedCategory: '',
            onCategorySelected: (subTab) {
            },
            onToggleIndexChanged: (index) {},
          ),
          sizedBoxHT5,
          Padding(
            padding:const EdgeInsets.symmetric(vertical: 9,horizontal: 10),
            child: Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Consumer<SalesManagerMainProvider>(
                      builder: (context44, salesManagerPro, child) {
                        return InkWell(
                          onTap: (){
                            selectDateDialogue(
                              context: context,
                              lastDate: DateTime.now(),
                              firstDate: DateTime(2015),
                              initialDate:DateTime.now() ,
                              iconColor: blue3F9D,
                              onDateSelected: (DateTime selectedDate) async {
                              },
                            );
                          },
                          child: Container(
                            height:height/17.5,
                            // width: width/2.2,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color:whiteFFFF,
                            ),

                            child:Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(text:"From Date", fontSize: font13),
                                const SizedBox(width: 7,),
                                const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                              ],
                            ),

                          ),
                        );
                      }
                  ),
                ),
                const SizedBox(width: 20,),
                Expanded(
                  flex: 1,
                  child: Consumer<SalesManagerMainProvider>(
                      builder: (context44, salesManagerPro, child) {
                        return InkWell(
                          onTap: (){
                            selectDateDialogue(
                              context: context,
                              lastDate: DateTime.now(),
                              firstDate: DateTime(2015),
                              initialDate:DateTime.now() ,
                              iconColor: blue3F9D,
                              onDateSelected: (DateTime selectedDate) async {

                              },
                            );
                          },
                          child: Container(
                            alignment: Alignment.center,
                            height:height/17.5,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color:whiteFFFF,
                            ),

                            child:Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(text:"To Date", fontSize: font13),
                                const SizedBox(width: 7,),
                                const Icon(Icons.calendar_month_outlined,color: violet3F9D,)
                              ],
                            ),

                          ),
                        );
                      }
                  ),
                ),
              ],
            ),
          ),

        ],
      ),
    );
  }


}

class CustomTabBarForSm extends StatelessWidget {
  final List<String> categories;
  final List<int> counts;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onToggleIndexChanged;
  final Color? selectedContainerColor;

  const CustomTabBarForSm({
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
    final blueColor = selectedContainerColor ?? blue4E9E;
    const whiteColor = Color(0xFFFFFFFF);
    final greyBg = const Color(0xFFE6E6E6).withOpacity(0.67);
    const greyText = Color(0xFF545454);
    final countBgSelected = whiteColor.withOpacity(0.27);
    final countBgUnselected = greyBg.withOpacity(0.5);
    const countTextSelected = whiteColor;
    const countTextUnselected = greyText;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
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
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8), // Reduced vertical padding for consistency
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
                              fontSize: 14,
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
                              color: isSelected ? countBgSelected : countBgUnselected,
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
                                color: isSelected ? countTextSelected : countTextUnselected,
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
