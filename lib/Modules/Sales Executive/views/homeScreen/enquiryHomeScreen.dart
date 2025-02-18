import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryHomeContainer.dart';

import '../../salesDetails_Screen.dart';

class EnquiryHomeScreen_salesExecutive extends StatelessWidget {
  EnquiryHomeScreen_salesExecutive({super.key});


  @override
  Widget build(BuildContext context) {
    return Consumer<SalesExecutiveProvider>(
      builder: (context58,provider,child) {
        return ListView.builder(
            itemCount: provider.filterEnquiriesList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context49, index) {
              var item=provider.filterEnquiriesList[index];
              return InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => EnquiryCustomerDetailsScreen()));
                  },
                  child: EnquiryHomeContainer_Widget(
                    items: item,
                  ));
            });
      }
    );
  }
}
