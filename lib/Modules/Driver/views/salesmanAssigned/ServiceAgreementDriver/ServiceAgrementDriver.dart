import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';

import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../Widgets/ExtraList.dart';
import '../../../Widgets/LostList.dart';
import '../../../Widgets/NewList.dart';
import '../../../Widgets/ReturnList.dart';
import '../../../Widgets/TabBarService.dart';
import '../../../Widgets/cancelList.dart';




class ServiceAgreementsScreenDriver extends StatelessWidget {
  const ServiceAgreementsScreenDriver({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<DriverProvider>(
        builder: (context, categoryProvider, child) {
          return Scaffold(
            backgroundColor: whiteF7F7,
            appBar: Appbar_Widget(
              title: 'Service Agreements111',
              onBackPressed: () => Navigator.pop(context),
              height: MediaQuery
                  .of(context)
                  .size
                  .height / 12.7,
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
              child: Column(
                children: [
                  ServiceScreenTabbarDriver(
                    onCategorySelected: (category) {
                      categoryProvider.setSelectedCategory(category);
                    },
                    ServiceNew: 1,
                    SerivceExtra: 6,
                    ServiceReturn: 5,
                    ServiceLost: 2,
                    ServiceCancel: 3,
                  ),
                  sizedBoxHT10,
                  Expanded(
                    child: getContentForSelectedCategoryDriver(
                        categoryProvider.selectedCategory),
                  ),
                ],
              ),
            ),


          );
        }
    );
  }

  Widget getContentForSelectedCategoryDriver(String category) {
    switch (category) {
      case "New":
        return newList();
      case "Extra":
        return extraList();
      case "Return":
        return returnList();
      case "Lost":
        return lostList();
      case "Cancel":
        return cancelList();
      default:
        return newList();
    }
  }

}












