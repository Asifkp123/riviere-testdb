import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/salesDetailsScreenForHomeScreenTabSalesCustomers.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/followUpCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/followUpHomeContainer.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controller/salesExecutiveProvider.dart';
import '../../models/customerDetailsModel.dart';

class FollowUpHomeScreen_salesExecutive extends StatelessWidget {
  const FollowUpHomeScreen_salesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Consumer2<SalesExecutiveProvider,MainProvider>(
        builder: (context58,provider,mainPro,child) {
        return provider.isHomeListLoading?
          Image.asset('assets/loading.gif', scale: 4.5,):
        provider.filterEnquiriesList.isEmpty?SizedBox(
          height: height/2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/saleExecutive/emptyEnquiryList.png",scale: 1.1,),
              Text_Widget(
                text: "No ${mainPro.currentTabHome} yet!",
                fontSize: font14,
                fontweight: wt500,
                color: Colors.black,
              ),

            ],
          ),
        ):
          ListView.builder(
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
