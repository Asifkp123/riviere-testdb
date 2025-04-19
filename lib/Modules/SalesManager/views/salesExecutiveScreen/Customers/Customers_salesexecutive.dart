import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/CustomersTab.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/CustomerNotReachable.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/Customer_Refused.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/Customtabbarforexecutive.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../controllers/salesExecutiveScreenController.dart';
import '../../../modalClass/modalClass.dart';

class Customers_salesexecutive extends StatelessWidget {
  String addedByName;
  String region;

  Customers_salesexecutive(
      {super.key, required this.addedByName, required this.region});

  @override
  Widget build(BuildContext context) {
    final phoneOrderProvider =
    Provider.of<SalesmanProvider_SalesManager>(context);
    final custPro = Provider.of<SalesExecutiveScreenProvider>(context);
    var width = MediaQuery
        .of(context)
        .size
        .width;
    var height = MediaQuery
        .of(context)
        .size
        .height;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: "Customers",
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13),
          child: Column(
            children: [
              sizedBoxHT10,
              CustomtabBarExecutive(
                onCategorySelected: (category) {
                  phoneOrderProvider.selectForsalesExeCustCategory(category);
                },
              ),

              // filtere
              sizedBoxHT10,
              SearchBar_Widget(
                label: 'Search',
                controller: custPro.searchController,
                containerWidget: custPro.selectedContainer.isNotEmpty
                    ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text_Widget(
                        text: custPro.selectedContainer,
                        fontSize: font14,
                        fontweight: wt400,
                        color: blue3F9D,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, color: blue3F9D),
                      onPressed: () {
                        custPro.clearContainer();
                        custPro.searchController.clear();
                      },
                      constraints: BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                )
                    : null,
                onChanged: (value) {},
                suffixIcon: custPro.searchController.text.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.close, color: blue3F9D),
                  onPressed: () {
                    custPro.searchController.clear();
                  },
                )
                    : null,
              ),
              sizedBoxHT10,

              if (custPro.selectedContainer.isEmpty)
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => custPro.onContainerSelected('Customer'),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text_Widget(
                            text: 'Customer',
                            fontSize: font14,
                            fontweight: wt400,
                            color: blue3F9D,
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    Expanded(
                      child: GestureDetector(
                        onTap: () => custPro.onContainerSelected('Building'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text_Widget(
                            text: 'Building',
                            fontSize: font14,
                            fontweight: wt400,
                            color: blue3F9D,
                          ),
                        ),
                      ),
                    )
                  ],
                ),

              sizedBoxHT10,
              getContentForSelectedCategory(
                phoneOrderProvider.selectedForsalesExeCustCategory, context,
                region, addedByName,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(
      String category,
      BuildContext context,
      String region,
      String addedByName,
      ) {
    final phoneOrderProvider = Provider.of<SalesmanProvider_SalesManager>(context);
    final custPro = Provider.of<SalesExecutiveScreenProvider>(context);

    switch (category) {
      case "My Referrals":
        print("Rendering My Referrals widget");
        phoneOrderProvider.getCustomersDetailsReferralsSalesManager(
          region,
          addedByName,
          'salesexecutive',
        );

        return ListView.builder(
          itemCount: phoneOrderProvider.customersRefferalListSalesManager.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            // Convert CustomerDetailsSalesManager to EnquiryModel using the factory
            EnquiryModel enquiryModel = EnquiryModel.convertToEnquiryModel(
                phoneOrderProvider.customersRefferalListSalesManager[index]
            );

            return Customer_Refused(
              customerData: enquiryModel, customerregion: region,// Pass the converted EnquiryModel
              onTap: () {
                print("Tapped referral at index $index");
              },
            );
          },
        );

      case "Inactive":
        return CustomerNotReachable(
          onTap: () {
            print("Inactive function triggered!");
          },
        );

      default:
        phoneOrderProvider.getCustomersDetailsReferralsSalesManager(
          region,
          addedByName,
          'salesexecutive',
        );
        return const Center(child: Text("Please select a category."));
    }
  }


}