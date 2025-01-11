import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenControllerForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/serviceAgreement_with_cancel.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/serviceAgreement_with_extra.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/serviceAgreement_with_lost.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/serviceAgreement_with_return.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/serviceAgreements_with_new.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Constants/myColors.dart';

class ServiceAgreementTabBar extends StatelessWidget {
  ServiceAgreementTabBar({super.key});

  final ValueNotifier<String> _selectedFilter =
      ValueNotifier<String>('New'); // Default filter

  Widget _getTableForFilter(String filter, BuildContext context) {
    switch (filter) {
      case 'New':
        return ServiceAgreementsWithNew();
      case 'Extra':
        return ServiceAgreementWithExtra();
      case 'Return':
        return ServiceAgreementWithReturn();
      case 'Lost':
        return ServiceAgreementWithLost();
      case 'Cancel':
        return ServiceAgreementWithCancel();
      default:
        return Center(child: Text('Invalid Filter'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    final filters = ['New', 'Extra', 'Return', 'Lost', 'Cancel'];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              height: 80,
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: whiteFFFF,
                border: Border.all(color: whiteEBEB),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 4), // Changes position of shadow
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      provider.backToPreviousScreen();
                    },
                    child: Image.asset(
                      "assets/icons/navigate.png",
                    ),
                  ),
                  Text_Widget(
                    text: "Service Agreements",
                    fontSize: 18,
                    fontweight: FontWeight.w500,
                  )
                ],
              ),
            ),
            sizedBoxHT20,
            Row(
              children: filters.map((filter) {
                return Expanded(
                  child: InkWell(
                    onTap: () {
                      _selectedFilter.value = filter;
                    },
                    child: ValueListenableBuilder<String>(
                      valueListenable: _selectedFilter,
                      builder: (context, selectedFilter, child) {
                        final isSelected = selectedFilter == filter;
                        return Container(
                          height: 45,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                              color: isSelected ? blue8ED0 : whiteFFFF,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: whiteEBEB),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 2,
                                  offset: const Offset(
                                      0, 4), // Changes position of shadow
                                ),
                              ]),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/icons/contract.png",
                                height: 20,
                                width: 20,
                                color: isSelected ? Colors.white : Colors.black,
                              ),
                              SizedBox(width: 8),
                              Text(
                                filter,
                                style: TextStyle(
                                  color:
                                      isSelected ? Colors.white : Colors.black,
                                ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                "30", // Replace with Text_Widget if necessary
                                style: TextStyle(
                                  color:
                                      isSelected ? Colors.white : Colors.black,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
            Expanded(
              child: ValueListenableBuilder<String>(
                valueListenable: _selectedFilter,
                builder: (context, selectedFilter, child) {
                  return _getTableForFilter(selectedFilter, context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomTab extends StatelessWidget {
  final String iconPath;
  final String label;
  final String count;
  final int index; // Add the index to check if it's selected

  const CustomTab({
    required this.iconPath,
    required this.label,
    required this.count,
    required this.index, // Accept the index as parameter
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TabController controller = DefaultTabController.of(context)!;
    final bool isSelected =
        controller.index == index; // Compare with the current tab index

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          iconPath,
          scale: 4,
          color: isSelected ? whiteFFFF : Colors.black, // Change icon color
        ),
        const SizedBox(width: 8), // Adjust spacing
        Text(
          label,
          style: TextStyle(
            fontSize: 16, // Increase font size for larger text
            color: isSelected ? whiteFFFF : Colors.black, // Change text color
          ),
        ),
        const SizedBox(width: 8), // Adjust spacing
        Container(
          width: 24, // Increase size of the count container
          height: 22,
          decoration: BoxDecoration(
            color: isSelected ? blue32AD : greyDADA, // Change count background
            borderRadius: BorderRadius.circular(5),
          ),
          child: Center(
            child: Text(
              count,
              style: TextStyle(
                fontSize: 14, // Increase count font size
                color: isSelected
                    ? whiteFFFF
                    : Colors.grey[700], // Change count text color
              ),
            ),
          ),
        ),
      ],
    );
  }
}
