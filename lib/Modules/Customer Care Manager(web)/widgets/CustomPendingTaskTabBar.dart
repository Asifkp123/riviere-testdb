import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';

class CustomPendingTaskTabs extends StatelessWidget {
  final Function(String) onCategorySelected;
  const CustomPendingTaskTabs({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double tabWidth = (screenWidth - 32 - 20) / 3;
    tabWidth = tabWidth.clamp(150.0, 288.0);

    return Consumer<MainProvider>(
      builder: (context, provider, child) {
        String selectedCategory = provider.selectedPTCategory;

        return Row(
          mainAxisAlignment: screenWidth < 600
              ? MainAxisAlignment.start
              : MainAxisAlignment.start,
          children: [
            _buildTab(
              "Call Back",
              "assets/icons/pendingTaskCall.png",
              selectedCategory,
              tabWidth,
              onCategorySelected,
              provider,
            ),
            const SizedBox(width: 10),
            _buildTab(
              "Assigned to Call Center",
              "assets/icons/pendingTaskSupport.png",
              selectedCategory,
              tabWidth,
              onCategorySelected,
              provider,
            ),
            const SizedBox(width: 10),
            _buildTab(
              "Cancelled Orders",
              "assets/icons/pendingTaskCancel.png",
              selectedCategory,
              tabWidth,
              onCategorySelected,
              provider,
            ),
          ],
        );
      },
    );
  }

  Widget _buildTab(
      String category,
      String iconPath,
      String selectedCategory,
      double width,
      Function(String) onCategorySelected,
      MainProvider provider,
      ) {
    return GestureDetector(
      onTap: () {
        onCategorySelected(category);
        provider.setSelectedCategory(category);
      },
      child: Container(
        width: width,
        height: 40,
        decoration: BoxDecoration(
          color: selectedCategory == category ? blue8ED0 : whiteFFFF,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              offset: const Offset(0, 2),
              blurRadius: 2,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 20,
                height: 20,
                child: Image.asset(
                  iconPath,
                  scale: 4,
                  color: selectedCategory == category ? whiteFFFF : grey5454,
                ),
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  category,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: wt600,
                    fontFamily: "Poppins",
                    color: selectedCategory == category ? whiteFFFF : grey5454,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

