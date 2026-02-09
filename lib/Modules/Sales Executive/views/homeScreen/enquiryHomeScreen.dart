import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/salesDetailsScreenForHomeScreenTabSalesCustomers.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryHomeContainer.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../models/customerDetailsModel.dart';
import '../../salesDetails_Screen.dart';

class EnquiryHomeScreen_salesExecutive extends StatelessWidget {
  String userId,userName,userPhone,region,regionId;
  EnquiryHomeScreen_salesExecutive({super.key,required this.userId,required this.userName,required this.userPhone,required this.region,required this.regionId});


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Consumer2<SalesExecutiveProvider,MainProvider>(
      builder: (context58,provider,mainPro,child) {
        print("provider.filterEnquiriesList.length ${provider.filterEnquiriesList.length}");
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
                text: "No ${mainPro.currentTabHome} found",
                fontSize: font14,
                fontweight: wt500,
                color: Colors.black,
              ),
              mainPro.currentTabHome!="Sales"?
              Text_Widget(
                text: "You haven't created any enquiries",
                fontSize: 12,
                fontweight: wt500,
                color: Colors.black54,
              ):const SizedBox.shrink(),
            ],
          ),
        ):
          ListView.builder(
            itemCount: provider.filterEnquiriesList.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context49, index) {
              var item=provider.filterEnquiriesList[index];
              // return InkWell(
              //     onTap: ()=>runOnce(() {
              //       provider.fetchWaterPriceByRegion();
              //       provider.clearPickUpControllers();
              //       mainPro.toggleDismiss();
              //       provider.setFollowupNotRequired(false);
              //       provider.getCustomerDetailsFromEnquiries(item.enquiryId).then((customerDetailsModel) {
              //         if (customerDetailsModel != null) {
              //           if(item.enquiryStatus!="SALE"){
              //             provider.getCustomerWiseBottlePrice(item.enquiryId,'ENQUIRY',);
              //             provider.fetchPetBottlesAndAccessories(region);
              //             // if(item.customerCategory=="Watchman"){
              //               provider.fetchFocRequestStatus(customerDetailsModel.customerId);
              //             // }
              //
              //             print("customerDetailsModel.customerId ${customerDetailsModel.customerId}");
              //             callNext(EnquiryCustomerDetailsScreen(customerData: customerDetailsModel,userId: userId, userName: userName,
              //               userPhone: userPhone, region: region, regionId: regionId, fromWhere: 'ENQUIRY', fromTasks: '', taskId: '', callType: '',), context);
              //           }else{
              //             provider.getCustomerWiseBottlePrice(item.customerId,'SALES',);
              //             // if(item.customerCategory=="Watchman"){
              //               provider.fetchFocRequestStatus(customerDetailsModel.customerId);
              //             // }
              //             provider.weeklyAverageConsumption(customerDetailsModel.customerId);
              //             provider.isViewAgreement(false);
              //             provider.isViewInvoice(false);
              //             callNext(Salesdetailsscreenforhomescreentabsalescustomers(customerData: customerDetailsModel), context);
              //             provider.downloadLoaderOff();
              //           }
              //         } else {
              //           ScaffoldMessenger.of(context).showSnackBar(
              //               const SnackBar(content: Text('Customer details not found'))
              //           );
              //         }
              //       });
              //
              //     }
              //     ),
              //     child: EnquiryHomeContainer_Widget(
              //       items: item,
              //     ));
              return InkWell(
                onTap: () => runOnce(() async {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => Center(
                      child: Image.asset('assets/loading.gif', scale: 5),
                    ),
                  );

                  try {
                    provider.fetchWaterPriceByRegion();
                    provider.clearPickUpControllers();
                    mainPro.toggleDismiss();
                    provider.setFollowupNotRequired(false);

                    if (!context.mounted) {
                      Navigator.pop(context);
                      return;
                    }

                    final customerDetailsModel = await provider.getCustomerDetailsFromEnquiries(item.enquiryId);

                    if (!context.mounted) {
                      Navigator.pop(context);
                      return;
                    }

                    Navigator.pop(context);

                    if (customerDetailsModel != null) {
                      final String? rawStatus = customerDetailsModel!.sameCustomerStatus;

                      final String? sameCustomerStatus =
                      (rawStatus == null || rawStatus.trim().isEmpty)
                          ? null
                          : rawStatus;
                      final bool canProceed =
                          sameCustomerStatus == null || sameCustomerStatus == "APPROVED";
                      if (item.enquiryStatus != "SALE") {
                        if (!canProceed) {
                          String message = "Same customer request was rejected.";
                          Color bgColor = Colors.red;

                          if (sameCustomerStatus == "REQUESTED") {
                            message = "This same customer request is already submitted and awaiting approval.";
                            bgColor = blue8ED0;
                          }else if(sameCustomerStatus == "REJECTED"){
                            message = "Same customer request was rejected.";
                            bgColor = Colors.red;
                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(message),
                              backgroundColor: bgColor,
                            ),
                          );
                          return;
                        }
                        provider.getCustomerWiseBottlePrice(item.enquiryId, 'ENQUIRY');
                        provider.fetchPetBottlesAndAccessories(region);
                        provider.fetchFocRequestStatus(customerDetailsModel.customerId);

                        print("customerDetailsModel.customerId ${customerDetailsModel.customerId}");

                        callNext(
                          EnquiryCustomerDetailsScreen(
                            customerData: customerDetailsModel,
                            userId: userId,
                            userName: userName,
                            userPhone: userPhone,
                            region: region,
                            regionId: regionId,
                            fromWhere: 'ENQUIRY',
                            fromTasks: '',
                            taskId: '',
                            callType: '',
                          ),
                          context,
                        );
                      } else {
                        provider.getCustomerWiseBottlePrice(item.customerId, 'SALES');
                        provider.fetchFocRequestStatus(customerDetailsModel.customerId);
                        provider.weeklyAverageConsumption(customerDetailsModel.customerId);
                        provider.isViewAgreement(false);
                        provider.isViewInvoice(false);

                        callNext(
                          Salesdetailsscreenforhomescreentabsalescustomers(
                            customerData: customerDetailsModel,
                          ),
                          context,
                        );
                      }
                    } else {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Customer details not found')),
                        );
                      }
                    }
                  } catch (e) {
                    Navigator.pop(context);

                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error: ${e.toString()}')),
                      );
                    }

                    print("Error: $e");
                  }
                }),
                child: EnquiryHomeContainer_Widget(
                  items: item,
                ),
              );
            });
      }
    );
  }
}
