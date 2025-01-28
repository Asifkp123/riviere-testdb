import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/customerDetails_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/salesDetailsScreenForHomeScreenTabSalesCustomers.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/newHomeContainer.dart';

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
    return ListView.builder(
        itemCount: customerType.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          Salesdetailsscreenforhomescreentabsalescustomers()),
                );
              },
              child: NewHomeContainer_Widget(
                customerType: customerType[index],
              ));
        });
  }
}
