import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/followUpCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/followUpHomeContainer.dart';

class FollowUpHomeScreen_salesExecutive extends StatelessWidget {
  const FollowUpHomeScreen_salesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> customerTypes = [
      'Residence Customer',
      'Corporate Customer',
      'Shop',
      'Watchman'
    ];

    return ListView.builder(
        itemCount: customerTypes.length,
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => FollowUpCustomerDetailsScreen()));
              },
              child: FollowUpHomeContainer_Widget(
                  customerType: customerTypes[index]
              ),
          );
        });
  }
}
