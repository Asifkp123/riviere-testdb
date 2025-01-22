import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/otpVerification_Screen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/otpVerification_Salesman.dart';
import 'package:riviere/Modules/Salesman/widgets/subservice_agreement_cancel.dart';
import 'package:riviere/Modules/Salesman/widgets/subservice_agreement_extra.dart';
import 'package:riviere/Modules/Salesman/widgets/subservice_agreement_lost.dart';
import 'package:riviere/Modules/Salesman/widgets/subserviceagreement_return.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../Constants/fontSize.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../views/serviceAgreementScreen/SubAgreementWidget/subservice_screen_tabbar.dart';

class ServiceAgreementSubscreen extends StatefulWidget {
  const ServiceAgreementSubscreen({super.key});

  @override
  State<ServiceAgreementSubscreen> createState() =>
      _ServiceAgreementSubscreenState();
}

class _ServiceAgreementSubscreenState extends State<ServiceAgreementSubscreen> {
  String selectedCategory = "Extra";

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(title: "Service Agreement", height: height / 15),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            shrinkWrap: true,
            children: [
              SubserviceScreenTabbar(
                onCategorySelected: onCategorySelected,
              ),
              sizedBoxHT10,
              getContentForSelectedCategory(selectedCategory),
            ],
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: SecondaryButton_Widget(
                  text: 'Cancel',
                  fontSize: font14,
                  onPressed: () {
                    back(context);
                  },
                ),
              ),
              const SizedBox(width: 5),
              Consumer<SalesmenHomescreenController>(
                builder: (context, provider, child) {
                  return Expanded(
                    child: PrimaryButton_Widget(
                      text: 'Get OTP',
                      fontSize: font14,
                      onPressed: () {
                        provider.showServiceAgreementUpdate();
                        callNext(
                            OtpVerificationSalesManScreen(
                              category: selectedCategory,
                            ),
                            context);
                        // Validate the form before sending request
                        // if (_formKey.currentState?.validate() ?? false) {
                        //   callNext(StoreOperators(), context);
                        // }
                      },
                    ),
                  );
                },
              )
            ],
          ),
        ));
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Extra":
        return SubserviceAgreementExtra();
      case "Return":
        return SubserviceagreementReturn();
      case "Lost":
        return SubserviceAgreementLost();
      case "Cancel":
        return SubserviceAgreementCancel();
      default:
        return SubserviceAgreementExtra(); // Fallback content
    }
  }
}
