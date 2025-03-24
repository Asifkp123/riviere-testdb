import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';

import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_cancel.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_extra.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_lost.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreement_return.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/service_agreements_new.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/widget/service_screen_tabbar.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';

class ServiceAgreementScreenForSalesMan extends StatelessWidget {
  String userName,route,userId,userPhone;
   ServiceAgreementScreenForSalesMan({super.key,required this.userName,required this.route,required this.userId,required this.userPhone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Consumer<ServiceAgreementProviderForSalesMan>(
          builder: (context58, categoryProvider, child) {
            return Column(
              children: [
                ServiceScreenTabbar(
                  onCategorySelected: (category) {
                    DateTime day =DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                    categoryProvider.fetchServiceAgreementsForSalesMan(userId,category.toUpperCase(),firstDate,endDate);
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
                  child: getContentForSelectedCategory(categoryProvider.selectedServiceCategory),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "New":
        return ServiceAgrementsNew(); // Replace with your actual widget for Pending orders
      case "Extra":
        return ServiceAgrementExtra(); // Replace with your actual widget for Completed orders
      case "Return":
        return ServiceAgrementReturn();
      case "Lost":
        return ServiceAgrementLost();
      case "Cancel":
        return ServiceAgrementCancel(); // Replace with your actual widget for Cancelled orders
      default:
        return ServiceAgrementsNew(); // Fallback content
    }
  }
}
