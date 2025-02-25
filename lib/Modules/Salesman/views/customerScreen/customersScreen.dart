import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/customerAddEnquiryScreen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/customerScreenTabBar.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanEnqiriesList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanFollowUpList.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanSalesList.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';
import '../../controllers/customerDetailScreenController.dart';
import '../../controllers/customerStatusScreenController.dart';

class CustomersScreen extends StatelessWidget {
  String userId,userName,userPhone,region,regionId;
   CustomersScreen({super.key,required this.userId,required this.userName,required this.userPhone,required this.region,required this.regionId,});

  @override
  Widget build(BuildContext context) {
    final custPro = Provider.of<CustomerStatusScreenProvider>(context);
    final value = Provider.of<CustomerdetailscreenProvider>(context);
    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          callNext(CustomerAddEnquiryScreen(userId: userId, userName: userName, userPhone: userPhone, region: region,
            regionId: regionId, fromWhere: 'NEW', enquiryId: '',), context);

        },
        backgroundColor: blue3F9D,
        shape: const CircleBorder(),
        child: const Icon(
          Icons.add,
          color: whiteFFFF,
          size: 20,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            CustomerScreenTabBar(
              onCategorySelected: custPro.onCategorySelected,
              CustomerCount: 3,
              EnqiriesCount: 2,
              Follow_UpCount: 4,
              SalesCount: 5,
            ),
            sizedBoxHT10,

            SearchBar_WidgetForCustomers(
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

            // Only show these containers if no container is selected in the search bar
            if (custPro.selectedContainer.isEmpty && value.shouldShowContainers)
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => custPro.onContainerSelected('Customer'),
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
            Expanded(
                child: getContentForSelectedCategory(custPro.selectedCategory)),
          ],
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Customers":
        return Salesmancustomerslist();
      case "Enqiries":
        return Salesmanenqirieslist();
      case "Sales":
        return Salesmansaleslist();
      case "Follow-Up":
        return Salesmanfollowuplist();
      default:
        return Salesmancustomerslist();
    }
  }
}
