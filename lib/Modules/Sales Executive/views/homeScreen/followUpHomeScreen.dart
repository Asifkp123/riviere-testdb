import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/salesDetailsScreenForHomeScreenTabSalesCustomers.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/followUpCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/followUpHomeContainer.dart';

import '../../controller/salesExecutiveProvider.dart';
import '../../models/customerDetailsModel.dart';

class FollowUpHomeScreen_salesExecutive extends StatelessWidget {
  const FollowUpHomeScreen_salesExecutive({super.key});

  @override
  Widget build(BuildContext context) {

    return Consumer<SalesExecutiveProvider>(
        builder: (context58,provider,child) {
        return ListView.builder(
            itemCount: provider.filterEnquiriesList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context56, index) {
              var item=provider.filterEnquiriesList[index];
              return InkWell(
                  onTap: () {
                    callNext(FollowUpCustomerDetailsScreen(), context);
                  },
                  child: FollowUpHomeContainer_Widget(
                    data: item,
                  ),
              );
            });
      }
    );
  }
}
