import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/customerDetails_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/salesDetailsScreenForHomeScreenTabSalesCustomers.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/SalesHomeContainer.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryHomeContainer.dart';

import '../../controller/salesExecutiveProvider.dart';
import '../../salesDetails_Screen.dart';

class SalesHomeScreen_salesExecutive extends StatelessWidget {
  SalesHomeScreen_salesExecutive({super.key});
  final List<String> customerType = [
    'Residence Customer',
    'Corporate Customer',
    'Shop',
    'Watchman'
  ];
  @override
  Widget build(BuildContext context) {
    return Consumer<SalesExecutiveProvider>(
        builder: (context58,provider,child) {
        return ListView.builder(
            itemCount: provider.filterEnquiriesList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context45, index) {
              var item=provider.filterEnquiriesList[index];

              return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              Salesdetailsscreenforhomescreentabsalescustomers()),
                    );
                  },
                  child: SalesHomeContainer_Widget(
                    items: item,
                    customerType: customerType[index],
                  ));
            });
      }
    );
  }
}
