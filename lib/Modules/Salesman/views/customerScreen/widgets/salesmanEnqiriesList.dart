import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/models/EnquiryModel.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../Sales Executive/views/homeScreen/salesDetailsScreenForHomeScreenTabSalesCustomers.dart';
import '../../../../Sales Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import '../../../widgets/CustomerDetailCardForEnquiries.dart';

class SalesmanEnquiriesList extends StatelessWidget {
  final String userId, userName, userPhone, region, regionId, fromLogin;
  final bool isCancelled;

  const SalesmanEnquiriesList({
    super.key,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    required this.fromLogin,
    this.isCancelled = false,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context11, constraints) {
        bool isWeb = constraints.maxWidth > 800;
        var height = MediaQuery.of(context).size.height;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: isWeb ? 20 : 10, vertical: 10),
          child: ListView(
            children: [
              // -------- Legend Row --------
              Wrap(
                spacing: 12,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _legendItem(Icons.corporate_fare_outlined, 'Building', black0000),
                  _legendItem(Icons.layers_outlined, 'Floor', black0000, isImage: true),
                  _legendItem(Icons.circle, 'New', greenCF08),
                  _legendItem(Icons.remove_circle, 'DND', red30000),
                  _legendImageItem('PET', 'assets/petBottles/petBottleCustomerIcon.png'),

                ],
              ),
              sizedBoxHT10,

              // -------- Search Bar --------
              Consumer<SalesExecutiveProvider>(
                builder: (context12, salesExPro, child) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: SizedBox(
                      width: isWeb ? 400 : double.infinity,
                      child: SearchBar_Widget(
                        label: 'Search',
                        controller: salesExPro.homeSearchController,
                        onChanged: (text) {
                          salesExPro.searchEnquiriesList(text, 'Enquiries');
                        },
                        suffixIcon: salesExPro.isSearching
                            ? IconButton(
                          icon: const Icon(Icons.close, color: blue3F9D),
                          onPressed: salesExPro.clearTextField,
                        )
                            : null,
                      ),
                    ),
                  );
                },
              ),

              // -------- Date Filters Row --------
              Consumer<SalesExecutiveProvider>(
                builder: (context32, salesExProvider, child) {
                  return Row(
                    mainAxisAlignment:
                    isWeb ? MainAxisAlignment.center : MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: CalendarDateTextFieldWidget(
                          controller: salesExProvider.customerFromDateCt,
                          label: salesExProvider.customerFromDateCt.text.isEmpty
                              ? 'From Date'
                              : '',
                          iconColor: black0000,
                          onPressed: () {
                            salesExProvider.customerFilterDateWise(
                              context,
                              "FROM_DATE",
                              "SAVED",
                              userId,
                              salesExProvider.selectedRoute,
                              regionId,
                              'salesMan',
                            );
                          },
                        ),
                      ),
                      sizedBoxWT10,
                      Flexible(
                        child: CalendarDateTextFieldWidget(
                          controller: salesExProvider.customerToDateCt,
                          label: salesExProvider.customerToDateCt.text.isEmpty
                              ? 'To Date'
                              : '',
                          iconColor: black0000,
                          onPressed: () {
                            salesExProvider.customerFilterDateWise(
                              context,
                              "TO_DATE",
                              "SAVED",
                              userId,
                              salesExProvider.selectedRoute,
                              regionId,
                              'salesMan',
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
              sizedBoxHT10,

              // -------- Enquiry List --------
              Consumer2<SalesExecutiveProvider, MainProvider>(
                builder: (context23, salesExPro, mainPro, child) {
                  if (salesExPro.isHomeListLoading) {
                    return Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5));
                  }

                  // Filter enquiries based on isCancelled flag
                  final List<EnquiryModel> filteredList = salesExPro.filterEnquiriesList
                      .where((e) => isCancelled
                          ? e.orderStatus == "CANCEL"
                          : e.orderStatus != "CANCEL")
                      .toList();

                  if (filteredList.isEmpty) {
                    return SizedBox(
                      height: height / 2,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/saleExecutive/emptyEnquiryList.png",
                            scale: isWeb ? 1.5 : 1.1,
                          ),
                          Text_Widget(
                            text: "No Enquiries yet!",
                            fontSize: font14,
                            fontweight: wt500,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    );
                  }

                  // Web: Grid view | Mobile: List view
                  return isWeb
                      ? GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 3.5,
                    ),
                    itemCount: filteredList.length,
                    itemBuilder: (context89, index) {
                      var item = filteredList[index];
                      return _buildEnquiryCard(context, item, salesExPro, mainPro);
                    },
                  )
                      : ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemCount: filteredList.length,
                    itemBuilder: (context89, index) {
                      var item = filteredList[index];
                      return _buildEnquiryCard(context, item, salesExPro, mainPro);
                    },
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------- Helpers ----------
  Widget _legendItem(IconData icon, String label, Color color, {bool isImage = false}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        isImage
            ? const Image(
          image: AssetImage('assets/icons/stackIcon.png'),
          width: 12,
          color: black0000,
        )
            : Icon(icon, size: 12, color: color),
        sizedBoxWT3,
        Text_Widget(
          text: label,
          fontSize: font12,
          color: grey8181,
        ),
      ],
    );
  }
  Widget _legendImageItem(String label,String image) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(image,scale: 37,),
        sizedBoxWT3,
        Text_Widget(
          text: label,
          fontSize: font12,
          color: grey8181,
        ),
      ],
    );
  }

  Widget _buildEnquiryCard(BuildContext context, dynamic item,
      SalesExecutiveProvider salesExPro, MainProvider mainPro) {
    return InkWell(
      onTap: () {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => Center(
            child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
          ),
        );
        salesExPro.clearPickUpControllers();
        mainPro.toggleDismiss();
        salesExPro.setFollowupNotRequired(false);
        if (!context.mounted) {
          Navigator.pop(context);
          return;
        }
        if (item.enquiryStatus != "SALE") {
          salesExPro.getCustomerWiseBottlePrice(item.enquiryId,'ENQUIRY',);
          salesExPro.getCustomerDetailsFromEnquiries(item.enquiryId).then((customerDetailsModel) {

            final String? rawStatus = customerDetailsModel!.sameCustomerStatus;

            final String? sameCustomerStatus =
            (rawStatus == null || rawStatus.trim().isEmpty)
                ? null
                : rawStatus;
            final bool canProceed =
                sameCustomerStatus == null || sameCustomerStatus == "APPROVED";
            if (customerDetailsModel != null) {
              // if (item.customerCategor/y == "Watchman") {
              if (!canProceed) {
                String message = "Same customer request was rejected.";
                Color bgColor = Colors.red;


                if (sameCustomerStatus == "REQUESTED") {
                  message =  "This same customer request is already submitted and awaiting approval.";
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
                salesExPro.fetchFocRequestStatus(customerDetailsModel.customerId);
                salesExPro.fetchPetBottleDiscountByCustomerId(customerDetailsModel.customerId);
                salesExPro.fetchPetBottleFocStatus(customerDetailsModel.customerId);
              // }
              Navigator.pop(context);

              callNext(
                EnquiryCustomerDetailsScreen(
                  customerData: customerDetailsModel,
                  userId: userId,
                  userName: userName,
                  userPhone: userPhone,
                  region: region,
                  regionId: regionId,
                  fromWhere:fromLogin=='BRANCH_MANAGER' ? fromLogin: 'ENQUIRY',
                  fromTasks: '',
                  taskId: '', callType: '',
                ),
                context,
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Customer details not found')),
              );
            }
          });
        } else {
          salesExPro.getCustomerWiseBottlePrice(item.customerId,'SALES',);
          salesExPro.getCustomerDetails(item.customerId).then((customerDetailsModel) {
            if (customerDetailsModel != null) {
              // if (item.customerCategory == "Watchman") {
                salesExPro.fetchFocRequestStatus(customerDetailsModel.customerId);
              // }
              salesExPro.weeklyAverageConsumption(customerDetailsModel.customerId);
              salesExPro.isViewInvoice(false);
              salesExPro.isViewAgreement(false);
              callNext(
                Salesdetailsscreenforhomescreentabsalescustomers(
                  customerData: customerDetailsModel,
                ),
                context,
              );
              salesExPro.downloadLoaderOff();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Customer details not found')),
              );
            }
          });
        }
      },
      child: SalesmanOrderCard(enquiry: item),
    );
  }
}
