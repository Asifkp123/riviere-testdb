import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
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
          builder: (context58, categoryProvider,child) {
            return Column(
              children: [
                ServiceScreenTabbar(
                  onCategorySelected: (category) {
                    DateTime day =DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                    categoryProvider.updateSelectDateExtra(day);
                    categoryProvider.fetchServiceAgreementsForSalesMan(userId,category.toUpperCase(),firstDate,endDate);
                    categoryProvider.setSelectedCategory(category);
                  },
                  // ServiceNew: categoryProvider.serviceAgreementsBySalesMan.length,
                  // SerivceExtra: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceReturn: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceLost: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceCancel: categoryProvider.serviceAgreementsBySalesMan.length,
                  ServiceNew: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "NEW").length,
                  SerivceExtra: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "EXTRA").length,
                  ServiceReturn: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "RETURN").length,
                  ServiceLost: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "LOST").length,
                  ServiceCancel: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "CANCEL").length,
                ),
                sizedBoxHT10,
                Expanded(
                  child: ServiceAgreementForSalesMan(userId: userId, userName: userName, userPhone: userPhone,),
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
        return ServiceAgreementForSalesMan(userId: '', userName: '', userPhone: '',); // Replace with your actual widget for Completed orders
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





/// FOR DRIVER.......


class ServiceAgreementScreenForSalesManDriver extends StatelessWidget {
  String userName,route,userId,userPhone;
  ServiceAgreementScreenForSalesManDriver({super.key,required this.userName,required this.route,required this.userId,required this.userPhone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Consumer<ServiceAgreementProviderForSalesMan>(
          builder: (context58, categoryProvider,child) {
            return Column(
              children: [
                ServiceScreenTabbarDriver(
                  onCategorySelected: (category) {
                    DateTime day =DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                    categoryProvider.updateSelectDateExtra(day);
                    categoryProvider.fetchServiceAgreementsForSalesMan(userId,category.toUpperCase(),firstDate,endDate);
                    categoryProvider.setSelectedCategory(category);
                  },
                  // ServiceNew: categoryProvider.serviceAgreementsBySalesMan.length,
                  // SerivceExtra: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceReturn: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceLost: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceCancel: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceNew: categoryProvider.serviceAgreementsBySalesMan
                  //     .where((item) => item.agreementType == "NEW").length,
                  ServiceNew :categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "NEW").length,
                  SerivceExtra: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "EXTRA").length,
                  ServiceReturn: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "RETURN").length,
                  ServiceLost: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "LOST").length,
                  ServiceCancel: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "CANCEL").length,
                ),
                sizedBoxHT10,
                Expanded(
                  child: ServiceAgreementForDriver(userId: userId, userName: userName, userPhone: userPhone,),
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
      // case "New":
      //   return ServiceAgrementsNew(); // Replace with your actual widget for Pending orders
      case "Extra":
        return ServiceAgreementForSalesMan(userId: '', userName: '', userPhone: '',); // Replace with your actual widget for Completed orders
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
class ServiceAgreementScreenForExecutive extends StatelessWidget {
  String userName,route,userId,userPhone;
  ServiceAgreementScreenForExecutive({super.key,required this.userName,required this.route,required this.userId,required this.userPhone});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Consumer<ServiceAgreementProviderForSalesMan>(
          builder: (context58, categoryProvider,child) {
            return Column(
              children: [
                ServiceScreenTabbarExecutive(
                  onCategorySelected: (category) {
                    DateTime day =DateTime.now();
                    DateTime firstDate = DateTime(day.year, day.month, day.day);
                    DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
                    categoryProvider.updateSelectDateExtra(day);
                    categoryProvider.fetchServiceAgreementsForSalesMan(userId,category.toUpperCase(),firstDate,endDate);
                    categoryProvider.setSelectedCategory(category);
                  },
                  // ServiceNew: categoryProvider.serviceAgreementsBySalesMan.length,
                  // SerivceExtra: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceReturn: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceLost: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceCancel: categoryProvider.serviceAgreementsBySalesMan.length,
                  // ServiceNew: categoryProvider.serviceAgreementsBySalesMan
                  //     .where((item) => item.agreementType == "NEW").length,
                  ServiceNew :categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "NEW").length,
                  SerivceExtra: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "EXTRA").length,
                  ServiceReturn: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "RETURN").length,
                  ServiceLost: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "LOST").length,
                  ServiceCancel: categoryProvider.serviceAgreementsBySalesMan
                      .where((item) => item.agreementType == "CANCEL").length,
                ),
                sizedBoxHT10,
                Expanded(
                  child: ServiceAgreementForDriver(userId: userId, userName: userName, userPhone: userPhone,),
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
      // case "New":
      //   return ServiceAgrementsNew(); // Replace with your actual widget for Pending orders
      case "Extra":
        return ServiceAgreementForSalesMan(userId: '', userName: '', userPhone: '',); // Replace with your actual widget for Completed orders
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
