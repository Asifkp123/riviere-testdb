import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/salesDetailsScreenForHomeScreenTabSalesCustomers.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/followUpCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/followUpHomeContainer.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controller/salesExecutiveProvider.dart';
import '../../models/customerDetailsModel.dart';

class FollowUpHomeScreen_salesExecutive extends StatelessWidget {
  String userId,userName,userPhone,region,regionId;
   FollowUpHomeScreen_salesExecutive({super.key,required this.userId,required this.userName,required this.userPhone,required this.region,required this.regionId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Consumer2<SalesExecutiveProvider, MainProvider>(
            builder: (context58, provider, mainPro, child) {
          final List filteredEnquiries = provider.filterEnquiriesList
              .where((e) => e.orderStatus != "CANCEL")
              .toList();
          final List followedUpEnquiries = provider.followedUpEnquiriesList
              .where((e) => e.orderStatus != "CANCEL")
              .toList();

          return provider.isHomeListLoading
              ? Image.asset(
                  'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                  scale: 4.5,
                )
              : filteredEnquiries.isEmpty && followedUpEnquiries.isEmpty
                  ? SizedBox(
                      height: height / 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/saleExecutive/emptyEnquiryList.png",
                            scale: 1.1,
                          ),
                          Text_Widget(
                            text: "No ${mainPro.currentTabHome} yet!",
                            fontSize: font14,
                            fontweight: wt500,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredEnquiries.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context56, index) {
                        var item = filteredEnquiries[index];
                        return InkWell(
                          onTap: () => runOnce(() {
                            provider.clearPickUpControllers();
                            mainPro.toggleDismiss();
                            provider
                                .getCustomerDetailsFromEnquiries(item.enquiryId)
                                .then((customerDetailsModel) {
                              if (customerDetailsModel != null) {
                                provider.setFollowupNotRequired(false);
                                // if(item.customerCategory=="Watchman"){
                                provider.fetchFocRequestStatus(
                                    customerDetailsModel.customerId);
                                provider.fetchPetBottleDiscountByCustomerId(
                                    customerDetailsModel.customerId);
                                provider.fetchPetBottleFocStatus(
                                    customerDetailsModel.customerId);
                                // }
                                provider.fetchCouponRegionWise(region);
                                provider.fetchPetBottlesAndAccessories(region);
                                // callNext(FollowUpCustomerDetailsScreen(customerData: customerDetailsModel,), context);
                                callNext(
                                    EnquiryCustomerDetailsScreen(
                                      customerData: customerDetailsModel,
                                      userId: userId,
                                      userName: userName,
                                      userPhone: userPhone,
                                      region: region,
                                      regionId: regionId,
                                      fromWhere: 'UPDATE',
                                      fromTasks: '',
                                      taskId: '',
                                      callType: '',
                                    ),
                                    context);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content:
                                            Text('Customer details not found')));
                              }
                            });
                          }),
                          child: FollowUpHomeContainer_Widget(
                            data: item,
                          ),
                        );
                      });
        }),
        sizedBoxHT15,
        Consumer<SalesExecutiveProvider>(builder: (context58, provider, child) {
          final List followedUpEnquiries = provider.followedUpEnquiriesList
              .where((e) => e.orderStatus != "CANCEL")
              .toList();
          return followedUpEnquiries.isEmpty
              ? const SizedBox.shrink()
              : const Align(
                  alignment: Alignment(-0.85, 0),
                  child: Text_Widget(
                    text: 'Followed up',
                    fontSize: 19,
                    fontweight: FontWeight.w600,
                    color: black4D,
                  ));
        }),
        Consumer2<SalesExecutiveProvider, MainProvider>(
            builder: (context58, provider, mainPro, child) {
          final List followedUpEnquiries = provider.followedUpEnquiriesList
              .where((e) => e.orderStatus != "CANCEL")
              .toList();
          return followedUpEnquiries.isEmpty
              ? const SizedBox.shrink()
              : ListView.builder(
                  itemCount: followedUpEnquiries.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context56, index) {
                    var item = followedUpEnquiries[index];
                    return InkWell(
                      onTap: () => runOnce(() {
                        provider.clearPickUpControllers();
                        mainPro.toggleDismiss();
                        provider
                            .getCustomerDetailsFromEnquiries(item.enquiryId)
                            .then((customerDetailsModel) {
                          if (customerDetailsModel != null) {
                            provider.setFollowupNotRequired(false);
                            provider.editFollowUpDate(
                                customerDetailsModel.followUpDate!,
                                customerDetailsModel.remarks!);
                            // if(item.customerDetailsModelomerCategory=="Watchman"){
                            provider.fetchFocRequestStatus(
                                customerDetailsModel.customerId);
                            provider.fetchPetBottleDiscountByCustomerId(
                                customerDetailsModel.customerId);
                            provider.fetchPetBottleFocStatus(
                                customerDetailsModel.customerId);
                            // }customerId
                            // callNextt(FollowUpCustomerDetailsScreen(customerData: customerDetailsModel,), context);
                            callNext(
                                EnquiryCustomerDetailsScreen(
                                  customerData: customerDetailsModel,
                                  userId: userId,
                                  userName: userName,
                                  userPhone: userPhone,
                                  region: region,
                                  regionId: regionId,
                                  fromWhere: 'EDIT',
                                  fromTasks: '',
                                  taskId: '',
                                  callType: '',
                                ),
                                context);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Customer details not found')));
                          }
                        });
                      }),
                      child: FollowUpHomeContainer_Widget(
                        data: item,
                      ),
                    );
                  });
        }),
      ],
    );
  }
}
