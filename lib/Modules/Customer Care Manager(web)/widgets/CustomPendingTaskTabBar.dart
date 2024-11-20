import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../Constants/myColors.dart';
import '../../../Providers/MainProvider.dart';

class CustomPendingTaskTabs extends StatelessWidget {
  final Function(String) onCategorySelected;
  const CustomPendingTaskTabs({super.key,required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;

    return Consumer<MainProvider>(
      builder: (context, provider, child) {
        String selectedCategory = provider.selectedPTCategory;

        return Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                onCategorySelected("Call Back");
                provider.setSelectedCategory("Call Back");
                provider.setPageIndex(0);
                // Navigator.pushNamed(context, '/inventoryIn');
              },
              child: Container(
               width: 288,
                height: 40,
                decoration: BoxDecoration(
                  color: selectedCategory == "Call Back"
                      ? blue8ED0
                      : whiteFFFF,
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
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/icons/pendingTaskCall.png",scale: 4,color: selectedCategory == "Call Back"
                          ? whiteFFFF
                          : grey5454),
                      sizedBoxWT5,
                      Text(
                        "Call Back",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: selectedCategory == "Call Back"
                              ? whiteFFFF
                              : grey5454,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sizedBoxWT10,
            GestureDetector(
              onTap: () {
                onCategorySelected("Assigned to Call Center");
                provider.setSelectedCategory("Assigned to Call Center");
                provider.setPageIndex(1);
                // Navigator.pushNamed(context, '/inventoryOut');
              },
              child: Container(
                width: 288,
                height: 40,
                decoration: BoxDecoration(
                  color: selectedCategory == "Assigned to Call Center"
                      ? blue8ED0
                      :whiteFFFF,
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
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/icons/pendingTaskSupport.png",scale: 4,color : selectedCategory == "Assigned to Call Center"
                          ? whiteFFFF
                          : grey5454,),
                      sizedBoxWT5,
                      Text(
                        "Assigned to Call Center",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: selectedCategory == "Assigned to Call Center"
                              ? whiteFFFF
                              : grey5454,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
           sizedBoxWT10,
            GestureDetector(
              onTap: () {
                onCategorySelected("Cancelled Orders");
                provider.setSelectedCategory("Cancelled Orders");
                provider.setPageIndex(2);
                // Navigator.pushNamed(context, '/warehouse');
              },
              child: Container(
                width: 288,
                height: 40,
                decoration: BoxDecoration(
                  color: selectedCategory == "Cancelled Orders"
                      ? blue8ED0
                      :whiteFFFF,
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
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset("assets/icons/pendingTaskCancel.png",scale: 4,color: selectedCategory == "Cancelled Orders"
                          ? Colors.white
                          : grey5454,),
                      sizedBoxWT5,
                      Text(
                        "Cancelled Orders",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: selectedCategory == "Cancelled Orders"
                              ? Colors.white
                              : grey5454,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
