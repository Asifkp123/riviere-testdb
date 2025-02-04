import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/serviceAgreement/serviceAgreementDrivercancel.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/serviceAgreement/serviceAgreementDriverlost.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/serviceAgreement/serviceAgreementDrivernew.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/serviceAgreement/serviceAgreementDriverreturn.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/serviceAgreement/serviceAgreementTab.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/serviceAgreement/serviceAgreementextra.dart';

class ServiceAgreementDrivermain extends StatelessWidget {
  const ServiceAgreementDrivermain({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Consumer<DriverProviderForSalesManager>(
          builder: (context, categoryProvider, child) {
            return Column(
              children: [
                ServiceScreenDriverTabBar(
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
                  child: getContentForSelectedCategory(
                      categoryProvider.selectedCategory),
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
        return ServiceAgreementDrivernew(); // Replace with your actual widget for Pending orders
      case "Extra":
        return ServiceAgreementDriverExtra(); // Replace with your actual widget for Completed orders
      case "Return":
        return ServiceAgreementDriverReturn();
      case "Lost":
        return ServiceAgreementDriverlost();
      case "Cancel":
        return ServiceAgreementDriverCancel(); // Replace with your actual widget for Cancelled orders
      default:
        return ServiceAgreementDrivernew(); // Fallback content
    }
  }
}
