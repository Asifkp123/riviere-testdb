import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/serviceAgreementSE/serviceAgreementSEcancel.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/serviceAgreementSE/serviceAgreementSEextra.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/serviceAgreementSE/serviceAgreementSElost.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/serviceAgreementSE/serviceAgreementSEnew.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/serviceAgreementSE/serviceAgrementSEreturn.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/widget/service_screen_tabbar.dart';

class ServiceAgreementSEmain extends StatelessWidget {
  const ServiceAgreementSEmain({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Consumer<ServiceAgreementProviderForSalesMan>(
          builder: (context, categoryProvider, child) {
            return Column(
              children: [
                ServiceScreenTabbar(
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
                      categoryProvider.selectedServiceCategory),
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
        return ServiceAgreementSEnew(); // Replace with your actual widget for Pending orders
      case "Extra":
        return ServiceAgreementSEextra(); // Replace with your actual widget for Completed orders
      case "Return":
        return ServiceAgreementSEreturn();
      case "Lost":
        return ServiceAgreementSElost();
      case "Cancel":
        return ServiceAgreementSEcancel(); // Replace with your actual widget for Cancelled orders
      default:
        return ServiceAgreementSEnew(); // Fallback content
    }
  }
}
