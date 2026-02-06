
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/modals/class.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../store manager (Web)/views/Stock Transfer/stock_transfer_tab_storeweb.dart';
import '../Controllers/casher_controller.dart';

class CashierCouponStockPage extends StatelessWidget {
  String staffId;
   CashierCouponStockPage({super.key,required this.staffId});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.keyboard_arrow_left_sharp)),
        title: Text(
          "Credit Settlement",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            fontSize: 18,
            color: black1111,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Consumer<CashierProvider>(
          builder: (context, controller, _) => Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: whiteFFFF,
              border: Border.all(color: whiteEBEB),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: Column(
              children: [
                // Tab Bar
                CustomTabBarForSmWeb(
                  onCategorySelected: (category) =>
                      _handleCategorySelection(category, context),
                ),
                sizedBoxHT20,
                // Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Center(
                      child: _buildCategoryContent(
                        context,
                        controller.selectedCouponTab,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleCategorySelection(String category, BuildContext context) async {
    final cashierProvider =
    Provider.of<CashierProvider>(context, listen: false);

    cashierProvider.setSelectedCouponTab(category);

    if (category == "Approved") {
      if (!cashierProvider.isLoadingCouponApproved) {
        await cashierProvider.getCashierApprovedCoupons(staffId);
      }
    } else if (category == "Pending") {
      if (!cashierProvider.isLoadingCouponPending) {
        await cashierProvider.getCashierPendingCoupons(staffId);
      }
    } else if (category == "Rejected") {
      if (!cashierProvider.isLoadingCouponRejected) {
        await cashierProvider.getCashierRejectedCoupons(staffId);
      }
    }
  }

  Widget _buildCategoryContent(BuildContext context, String category) {
    final provider = Provider.of<CashierProvider>(context);

    bool isLoading = false;
    if (category == "Pending") {
      isLoading = provider.isLoadingCouponPending;
    } else if (category == "Approved") {
      isLoading = provider.isLoadingCouponApproved;
    } else if (category == "Rejected") {
      isLoading = provider.isLoadingCouponRejected;
    }

    if (isLoading) {
      return SizedBox(
        height: 100,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    // Single widget for all tabs
    return CashierCouponListWidget(selectedTab: category);
  }
}

class CashierCouponListWidget extends StatelessWidget {
  final String selectedTab;

  const CashierCouponListWidget({
    super.key,
    required this.selectedTab,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CashierProvider>(
      builder: (context, value, child) {
        List<TransferModel> currentList = [];

        if (selectedTab == "Pending") {
          currentList = value.cashierCouponPendingList;
        } else if (selectedTab == "Approved") {
          currentList = value.cashierCouponApprovedList;
        } else if (selectedTab == "Rejected") {
          currentList = value.cashierCouponRejectedList;
        }

        // No data check
        if (currentList.isEmpty) {
          return SizedBox(
            height: 100,
            child: Center(
              child: Text(
                'No Data',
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
                              text: "From: ${transfer.addedBy ?? 'N/A'}",
                              fontSize: font16,
                              fontweight: wt500,
                            ),
                            Text_Widget(
                              text: value.formatTime(transfer.addedDate ?? 'No Date'),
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
                              text: value.formatTime(transfer.addedDate ?? 'No Time'),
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
                ],
              ),
            );
          },
        );
      },
    );
  }
}