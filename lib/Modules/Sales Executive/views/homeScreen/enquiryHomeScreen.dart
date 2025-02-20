import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/salesDetailsScreenForHomeScreenTabSalesCustomers.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryHomeContainer.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../models/customerDetailsModel.dart';
import '../../salesDetails_Screen.dart';

class EnquiryHomeScreen_salesExecutive extends StatelessWidget {
  EnquiryHomeScreen_salesExecutive({super.key});


  @override
  Widget build(BuildContext context) {
    return Consumer2<SalesExecutiveProvider,MainProvider>(
      builder: (context58,provider,mainPro,child) {
        return ListView.builder(
            itemCount: provider.filterEnquiriesList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context49, index) {
              var item=provider.filterEnquiriesList[index];
              return InkWell(
                  onTap: () {
                    mainPro.toggleDismiss();
                    provider.getCustomerDetails(item.enquiryId).then((customerDetailsModel) {
                      if (customerDetailsModel != null) {
                        if(item.enquiryStatus!="SALE"){
                          callNext(EnquiryCustomerDetailsScreen(customerData: customerDetailsModel), context);
                        }else{
                          provider.downloadLoaderOff();
                          callNext(Salesdetailsscreenforhomescreentabsalescustomers(customerData: customerDetailsModel), context);
                        }
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Customer details not found'))
                        );
                      }
                    });

                  },
                  child: EnquiryHomeContainer_Widget(
                    items: item,
                  ));
            });
      }
    );
  }
}
