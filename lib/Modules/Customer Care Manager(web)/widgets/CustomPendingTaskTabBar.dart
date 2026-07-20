import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';
import '../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../Customer Care (Web)/Controllers/pendingTasksProvider.dart';

class CustomPendingTaskTabs extends StatelessWidget {
  bool pendingTasksFrom;
  final Function(String) onCategorySelected;

  CustomPendingTaskTabs(
      {super.key, required this.onCategorySelected, required this.pendingTasksFrom});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery
        .of(context)
        .size
        .width;
    double tabWidth = (screenWidth - 32 - 20) / 3;
    tabWidth = tabWidth.clamp(150.0, 288.0);

    return Consumer2<MainProvider,PendingTasksProvider>(
      builder: (context,provider, pendingPro,child) {
        String selectedCategory = provider.selectedPTCategory;

        return Row(
          mainAxisAlignment: screenWidth < 600
              ? MainAxisAlignment.start
              : MainAxisAlignment.start,
          children: [
            _buildTab(
              "Call Back",
              "assets/web/icons/pendingTaskCall.png",
              selectedCategory,
              tabWidth,
              onCategorySelected,
              provider,'${pendingPro.totalCallBackCount}'
            ),
            const SizedBox(width: 10),
            _buildTab(
              "Assigned to Call Center",
              "assets/web/icons/pendingTaskSupport.png",
              selectedCategory,
              tabWidth,
              onCategorySelected,
              provider,'${pendingPro.totalAssignToCallCenterCount}'
            ),
            const SizedBox(width: 10),
            _buildTab(
              "Cancelled Orders",
              "assets/web/icons/pendingTaskCancel.png",
              selectedCategory,
              tabWidth,
              onCategorySelected,
              provider,'${pendingPro.totalCancelledOrdersCount}'
            ),
          ],
        );
      },
    );
  }

  Widget _buildTab(String category,
      String iconPath,
      String selectedCategory,
      double width,
      Function(String) onCategorySelected,
      MainProvider provider,
      String dataCount,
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
              Expanded( // Updated to allow text to expand naturally
                child: Text(
                  category,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: wt600,
                    fontFamily: "Poppins",
                    color: selectedCategory == category ? whiteFFFF : grey5454,
                  ),
                ),
              ),
              if (pendingTasksFrom == true)
                Container(
                 width: 31,
                  height: 22,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: selectedCategory == category ? whiteFFFF : whiteEBEB,
                  ),
                  child: Center(child:Text(dataCount,
                    style: TextStyle(
                    fontSize: 14,
                    fontWeight: wt600,
                    fontFamily: "Poppins",
                    color: Colors.black,
                  ),)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

