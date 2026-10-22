import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../Sales Executive/views/homeScreen/salesDetailsScreenForHomeScreenTabSalesCustomers.dart';
import '../../../../Sales Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import '../../../widgets/CustomerDetailCardForEnquiries.dart';
import '../../../widgets/CustomerDetailsFor_SalesTab.dart';

class SalesmanSalesList extends StatelessWidget {
  final String userId, userName, userPhone, region, regionId, route;

  const SalesmanSalesList({
    super.key,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    this.route = '',
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return LayoutBuilder(
      builder: (context, constraints) {
        bool isWeb = constraints.maxWidth > 800; // breakpoint for web
        double fontSize = isWeb ? 13 : 12;
        double spacing = isWeb ? 12 : 7;
        double horizontalPadding = isWeb ? 20 : 10;

        return ListView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 10),
          children: [
            // ---------------- Legend Section ----------------
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: spacing,
              runSpacing: 4,
              children: [
                _buildLegendItem(Icons.corporate_fare_outlined, 'Building', fontSize),
                _buildLegendItem(Icons.layers_outlined, 'Floor', fontSize),
                _buildLegendItem(Icons.circle, 'New', fontSize, iconColor: Colors.green),
                _buildLegendItem(Icons.remove_circle, 'DND', fontSize, iconColor: Colors.red),
              ],
            ),
            const SizedBox(height: 10),

            // ---------------- Search Bar ----------------
            Consumer<SalesExecutiveProvider>(
              builder: (context, salesExPro, _) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: SizedBox(
                    width: isWeb ? 400 : double.infinity,
                    child: SearchBar_Widget(
                      label: 'Search',
                      controller: salesExPro.homeSearchController,
                      onChanged: (text) {
                        salesExPro.searchEnquiriesList(text, "Sales");
                      },
                      suffixIcon: salesExPro.isSearching
                          ? IconButton(
                        icon: const Icon(Icons.close, color: Colors.blue),
                        onPressed: () {
                          salesExPro.clearTextField();
                        },
                      )
                          : null,
                    ),
                  ),
                );
              },
            ),

            // ---------------- Date Filters ----------------
            Row(
              children: [
                Expanded(
                  child: Consumer<SalesExecutiveProvider>(
                    builder: (context, salesExProvider, _) {
                      return CalendarDateTextFieldWidget(
                        controller: salesExProvider.customerFromDateCt,
                        label: salesExProvider.customerFromDateCt.text.isEmpty ? 'From Date' : '',
                        iconColor: Colors.black,
                        onPressed: () {
                          salesExProvider.customerFilterDateWise(
                            context,
                            "FROM_DATE",
                            "SALE",
                            userId,
                            route.isNotEmpty ? route : salesExProvider.selectedRoute,
                            regionId,
                            'salesMan',
                          );
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Consumer<SalesExecutiveProvider>(
                    builder: (context, salesExProv, _) {
                      return CalendarDateTextFieldWidget(
                        controller: salesExProv.customerToDateCt,
                        label: salesExProv.customerToDateCt.text.isEmpty ? 'To Date' : '',
                        iconColor: Colors.black,
                        onPressed: () {
                          salesExProv.customerFilterDateWise(
                            context,
                            "TO_DATE",
                            "SALE",
                            userId,
                            route.isNotEmpty ? route : salesExProv.selectedRoute,
                            regionId,
                            'salesMan',
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // ---------------- Sales List / Grid ----------------
            Consumer2<SalesExecutiveProvider, MainProvider>(
              builder: (context, salesExPro, mainPro, _) {
                if (salesExPro.isHomeListLoading) {
                  return Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5));
                }

                if (salesExPro.filterEnquiriesList.isEmpty) {
                  return SizedBox(
                    height: height / 2.5,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/saleExecutive/emptyEnquiryList.png", scale: 1.1),
                        const SizedBox(height: 8),
                        Text_Widget(
                          text: "No Sales yet!",
                          fontSize: fontSize + 2,
                          fontweight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  );
                }

                // ✅ Web: Show 2 per row
                if (isWeb) {
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: salesExPro.filterEnquiriesList.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // two cards per row
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 14,
                      childAspectRatio: 2.6, // adjust height ratio
                    ),
                    itemBuilder: (context, index) {
                      final item = salesExPro.filterEnquiriesList[index];
                      return InkWell(
                        onTap: () {
                          _handleCardTap(context, item, salesExPro, mainPro);
                        },
                        child: SalesmanOrderCard(enquiry: item),
                      );
                    },
                  );
                }

                // ✅ Mobile: Single-column ListView
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) => const SizedBox(height: 14),
                  itemCount: salesExPro.filterEnquiriesList.length,
                  itemBuilder: (context, index) {
                    final item = salesExPro.filterEnquiriesList[index];
                    return InkWell(
                      onTap: () {
                        _handleCardTap(context, item, salesExPro, mainPro);
                      },
                      child: SalesmanOrderCard(enquiry: item),
                    );
                  },
                );
              },
            ),
          ],
        );
      },
    );
  }

  // ---------------- Helper Widgets ----------------
  Widget _buildLegendItem(IconData icon, String label, double fontSize,
      {Color iconColor = Colors.black}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: iconColor),
        const SizedBox(width: 3),
        Text_Widget(text: label, fontSize: fontSize, color: Colors.grey[700]!),
      ],
    );
  }

  Future<void> _handleCardTap(
      BuildContext context, dynamic item, SalesExecutiveProvider salesExPro, MainProvider mainPro) async {
    salesExPro.clearPickUpControllers();
    mainPro.toggleDismiss();
    salesExPro.setFollowupNotRequired(false);
    if (item.enquiryStatus != "SALE") {
      salesExPro.getCustomerWiseBottlePrice(item.enquiryId,'ENQUIRY',);
      salesExPro.getCustomerDetailsFromEnquiries(item.enquiryId).then((customerDetailsModel) {
        if (customerDetailsModel != null) {
          // if (item.customerCategory == "Watchman") {
            salesExPro.fetchFocRequestStatus(customerDetailsModel.customerId);
          // }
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
              taskId: '', callType: '',
            ),
            context,
          );
        } else {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('Customer details not found')));
        }
      });
    } else {
      showLoaderDialog(context);
     await salesExPro.getCustomerWiseBottlePrice(item.customerId,'SALES',);
      await salesExPro.getCustomerDetails(item.customerId).then((customerDetailsModel) async {
        salesExPro.getCustomerAgreement(item.enquiryId);
        if (customerDetailsModel != null) {
          // if (item.customerCategory == "Watchman") {
            salesExPro.fetchFocRequestStatus(customerDetailsModel.customerId);
          // }
            await   salesExPro.weeklyAverageConsumption(customerDetailsModel.customerId);
            await  salesExPro.getCouponWiseSaleDetails(customerDetailsModel.customerId, enquiryId: item.enquiryId);
          salesExPro.isViewAgreement(false);
          salesExPro.isViewInvoice(false);
            hideLoaderDialog(context);
          callNext(Salesdetailsscreenforhomescreentabsalescustomers(customerData: customerDetailsModel), context);
          salesExPro.downloadLoaderOff();
        } else {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('Customer details not found')));
        }
      });
    }
  }
  void showLoaderDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black38,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                CircularProgressIndicator(),
                SizedBox(width: 20),
                Text(
                  "Loading...",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void hideLoaderDialog(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pop();
  }

}
