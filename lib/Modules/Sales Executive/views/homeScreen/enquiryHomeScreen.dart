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
import '../../models/EnquiryModel.dart';
import '../../salesDetails_Screen.dart';

class EnquiryHomeScreen_salesExecutive extends StatelessWidget {
  String userId, userName, userPhone, region, regionId;
  final bool isCancelled;
  EnquiryHomeScreen_salesExecutive(
      {super.key,
      required this.userId,
      required this.userName,
      required this.userPhone,
      required this.region,
      required this.regionId,
      this.isCancelled = false});


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Consumer2<SalesExecutiveProvider,MainProvider>(
      builder: (context58,provider,mainPro,child) {
        print("provider.filterEnquiriesList.length ${provider.filterEnquiriesList.length}");
        final List<EnquiryModel> filteredList = provider.filterEnquiriesList
            .where((e) => isCancelled
                ? e.orderStatus == "CANCEL"
                : e.orderStatus != "CANCEL")
            .toList();

        return provider.isHomeListLoading
            ? Image.asset(
                'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                scale: 4.5,
              )
            : filteredList.isEmpty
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
                          text: "No ${mainPro.currentTabHome} found",
                          fontSize: font14,
                          fontweight: wt500,
                          color: Colors.black,
                        ),
                        mainPro.currentTabHome != "Sales"
                            ? Text_Widget(
                                text: "You haven't created any enquiries",
                                fontSize: 12,
                                fontweight: wt500,
                                color: Colors.black54,
                              )
                            : const SizedBox.shrink(),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredList.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context49, index) {
                      var item = filteredList[index];
              return InkWell(
                onTap: () => runOnce(() async {
                  print("dsadsdasdasda");
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => Center(
                      child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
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
                            Navigator.pop(context);
                          }else if(sameCustomerStatus == "REJECTED"){
                            message = "Same customer request was rejected.";
                            bgColor = Colors.red;
                            Navigator.pop(context);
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
                        await provider.fetchFocRequestStatus(customerDetailsModel.customerId);
                        await provider.fetchPetBottleDiscountByCustomerId(customerDetailsModel.customerId);
                        await provider.fetchPetBottleFocStatus(customerDetailsModel.customerId);

                        print("customerDetailsModel.customerId ${customerDetailsModel.customerId}");

                        Navigator.pop(context);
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
                      // } else {
                      //   print("ddddddddddddddddddddddd");
                      //   await  provider.getCouponWiseSaleDetails(customerDetailsModel.customerId, enquiryId: item.enquiryId);
                      //   provider.getCustomerWiseBottlePrice(item.customerId, 'SALES');
                      //   provider.fetchFocRequestStatus(customerDetailsModel.customerId);
                      //   provider.fetchPetBottleDiscountByCustomerId(customerDetailsModel.customerId);
                      //   provider.fetchPetBottleFocStatus(customerDetailsModel.customerId);
                      //   provider.weeklyAverageConsumption(customerDetailsModel.customerId);
                      //   provider.isViewAgreement(false);
                      //   provider.isViewInvoice(false);
                      //   if (context.mounted) {
                      //     Navigator.pop(context);
                      //   }
                      //
                      //   callNext(
                      //     Salesdetailsscreenforhomescreentabsalescustomers(
                      //       customerData: customerDetailsModel,
                      //     ),
                      //     context,
                      //   );
                      // }
                      } else {
                        print("ddddddddddddddddddddddd");

                        // final String custId = item.customerId.isNotEmpty
                        //     ? item.customerId
                        //     : customerDetailsModel.customerId;
                        final String custId = (item.customerId.isNotEmpty && item.customerId.startsWith("CT"))
                            ? item.customerId
                            : "CT${item.enquiryId.replaceFirst('EN', '')}";
                        final liveCustomerDetails =
                            await provider.getCustomerDetails(custId) ??
                                customerDetailsModel;

                        await provider.getCouponWiseSaleDetails(liveCustomerDetails.customerId, enquiryId: item.enquiryId);
                        provider.getCustomerWiseBottlePrice(custId, 'SALES');
                        provider.fetchFocRequestStatus(liveCustomerDetails.customerId);
                        provider.fetchPetBottleDiscountByCustomerId(liveCustomerDetails.customerId);
                        provider.fetchPetBottleFocStatus(liveCustomerDetails.customerId);
                        provider.weeklyAverageConsumption(liveCustomerDetails.customerId);
                        provider.isViewAgreement(false);
                        provider.isViewInvoice(false);
                        if (context.mounted) {
                          Navigator.pop(context);
                        }

                        callNext(
                          Salesdetailsscreenforhomescreentabsalescustomers(
                            customerData: liveCustomerDetails,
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
