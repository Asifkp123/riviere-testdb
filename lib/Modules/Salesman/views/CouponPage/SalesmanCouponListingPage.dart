


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/modals/class.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../store manager (Web)/views/Stock Transfer/stock_transfer_tab_storeweb.dart';
import '../../controllers/salesManProvider.dart';
import 'package:flutter/cupertino.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Modules/Common/StaffCouponTransferMobilePage.dart';
import 'SalesmanCouponReportPage.dart';

class SalesmanCouponListingPage extends StatefulWidget {
  final String salesmanId;

  const SalesmanCouponListingPage({
    super.key,
    required this.salesmanId,
  });

  @override
  State<SalesmanCouponListingPage> createState() =>
      _SalesmanCouponListingPageState();
}

class _SalesmanCouponListingPageState extends State<SalesmanCouponListingPage> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: const Appbar_Widget(
        title: "Coupons",
        height: 66,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Consumer<SalesManProvider>(
          builder: (context, controller, _) => Column(
            children: [
              Row(
                children: [

                  Expanded(
                    flex: 5,
                    child: CustomTabBarForSmWeb(
                      onCategorySelected: (category) =>
                          _handleCategorySelection(category, context),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    flex: 2,
                    child: InkWell(
                      onTap: () async {
                        final prefs = await SharedPreferences.getInstance();
                        final userName = prefs.getString('userName') ?? 'Salesman';
                        if (context.mounted) {
                          callNext(
                            StaffCouponTransferMobilePage(
                              senderId: widget.salesmanId,
                              senderName: userName,
                              senderRole: 'Salesman',
                            ),
                            context,
                          );
                        }
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2C3F9D),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.swap_horiz_rounded, color: Colors.white, size: 16),
                              SizedBox(width: 4),
                              Text(
                                'Transfer',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    flex: 2,
                    child: InkWell(
                      onTap: () {
                        controller.salesmanSelectedReportDate = DateTime.now();
                        controller.salesmanSelectedReportCoupon = 'All'; // Coupon reset
                        controller.salesmanFilteredReportData.clear(); // Filtered data clear
                        controller.salesmanReportCouponList.clear();
                        callNext(SalesmanCouponReportPage(salesmanId: widget.salesmanId,), context);
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFF3F51B5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Text(
                            'Report',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                ],
              ),

              Expanded(
                child: SingleChildScrollView(
                  child: Center(
                    child: _buildCategoryContent(
                      context,
                      controller.selectedSalesmanCouponTab,
                    ),
                  ),
                ),
              ),

              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }

  void _handleCategorySelection(String category, BuildContext context) async {
    final salesmanProvider = Provider.of<SalesManProvider>(context, listen: false);

    salesmanProvider.setSelectedSalesmanCouponTab(category);

    if (category == "Approved") {
      if (!salesmanProvider.isLoadingSalesmanCouponApproved) {
        await salesmanProvider.getSalesmanApprovedCoupons(widget.salesmanId);
      }
    } else if (category == "Pending") {
      if (!salesmanProvider.isLoadingSalesmanCouponPending) {
        await salesmanProvider.getSalesmanPendingCoupons(widget.salesmanId);
      }
    } else if (category == "Rejected") {
      if (!salesmanProvider.isLoadingSalesmanCouponRejected) {
        await salesmanProvider.getSalesmanRejectedCoupons(widget.salesmanId);
      }
    }
  }

  Widget _buildCategoryContent(BuildContext context, String category) {
    final provider = Provider.of<SalesManProvider>(context);

    bool isLoading = false;
    if (category == "Pending") {
      isLoading = provider.isLoadingSalesmanCouponPending;
    } else if (category == "Approved") {
      isLoading = provider.isLoadingSalesmanCouponApproved;
    } else if (category == "Rejected") {
      isLoading = provider.isLoadingSalesmanCouponRejected;
    }

    if (isLoading) {
      return Center(
        child: Image.asset('assets/loading.gif', scale: 4.5),
      );
    }

    return SalesmanCouponListWidget(
      selectedTab: category,
      staffId: widget.salesmanId,
    );
  }
}

class SalesmanCouponListWidget extends StatelessWidget {
  final String selectedTab;
  final String staffId;

  const SalesmanCouponListWidget({
    super.key,
    required this.selectedTab,
    required this.staffId,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context, value, child) {
        List<TransferModel> currentList = [];

        if (selectedTab == "Pending") {
          currentList = value.salesmanCouponPendingList;
        } else if (selectedTab == "Approved") {
          currentList = value.salesmanCouponApprovedList;
        } else if (selectedTab == "Rejected") {
          currentList = value.salesmanCouponRejectedList;
        }

        if (currentList.isEmpty) {
          return SizedBox(
            height: 100,
            child: Center(
              child: Text(
                'No Transfer',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey,
                ),
              ),
            ),
          );
        }

        return ListView.builder(
          itemCount: currentList.length,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final transfer = currentList[index];

            Color statusColor;
            if (transfer.transferStatus == 'Pending') {
              statusColor = Colors.orange;
            } else if (transfer.transferStatus == 'Approved') {
              statusColor = green00A82A;
            } else if (transfer.transferStatus == 'Rejected') {
              statusColor = Colors.red;
            } else {
              statusColor = Colors.grey;
            }

            return Container(
              margin: EdgeInsets.symmetric(vertical: 14),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: Colors.purple.withOpacity(0.3),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "From: ${transfer.addedByType ?? 'N/A'} - ${transfer.type ?? 'N/A'}",
                              fontSize: font16,
                              fontweight: wt500,
                            ),
                            Text_Widget(
                              text: value.formatDateStr(transfer.addedDate ?? 'No Date'),
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text_Widget(
                              text: transfer.transferStatus ?? 'No Status',
                              fontSize: font14,
                              fontweight: wt500,
                              color: statusColor,
                            ),
                            Text_Widget(
                              text: value.formatTimeStr(transfer.addedDate ?? 'No Time'),
                              fontSize: font14,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  StockTransferContainer_Widget_Coupon(
                    title: 'Coupon Transfer',
                    items: [
                      if (transfer.coupons != null)
                        ...List.generate(
                          (transfer.coupons as List).length,
                              (couponIndex) {
                            var coupon = (transfer.coupons as List)[couponIndex];
                            return {
                              'label': coupon['couponName'] ?? 'Unknown Coupon',
                              'count': (coupon['quantity'] ?? 0).toString(),
                            };
                          },
                        ),
                    ],
                    icon: CupertinoIcons.ticket_fill,
                    color: Colors.purple,
                    backgroundColor: Color.fromRGBO(230, 200, 255, 0.5),
                  ),

                  if (selectedTab == "Pending") ...[
                    sizedBoxHT15,
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: ElevatedButton(
                              onPressed: () {
                                value.rejectSalesmanCouponTransfer(
                                  context,
                                  transfer,
                                  staffId,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red.shade400,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 2,
                              ),
                              child: Text(
                                'Reject',
                                style: TextStyle(
                                  color: whiteFFFF,
                                  fontSize: font14,
                                  fontWeight: wt600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        sizedBoxWT15,
                        Expanded(
                          child: SizedBox(
                            height: 40,
                            child: ElevatedButton(
                              onPressed: () {
                                value.approveSalesmanCouponTransfer(
                                  context,
                                  transfer,
                                  staffId,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                elevation: 2,
                              ),
                              child: Text(
                                'Approve',
                                style: TextStyle(
                                  color: whiteFFFF,
                                  fontSize: font14,
                                  fontWeight: wt600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }
}
