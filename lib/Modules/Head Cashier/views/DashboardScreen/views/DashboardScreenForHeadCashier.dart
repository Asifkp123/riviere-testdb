import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/statsGrids.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class DashboardScreenForHeadCashier extends StatefulWidget {
  final String adminRegionId,fromWhere;

  const DashboardScreenForHeadCashier({super.key, required this.adminRegionId, required this.fromWhere});

  @override
  State<DashboardScreenForHeadCashier> createState() => _DashboardScreenForHeadCashierState();
}

class _DashboardScreenForHeadCashierState extends State<DashboardScreenForHeadCashier> {
  @override
  void initState() {
    super.initState();
    // No fetch here; HomeScreenForHeadCashier triggers fetchSettlementCountForDate
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Visibility(
              visible: widget.fromWhere == 'CashierReport',
              child: Container(
                height: 56,
                padding: EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    )
                  ],
                ),
                // --- Start of change: Use Row with Spacer ---
                child: Row(
                  children: [
                    // 1. Back Button (Left)
                    IconButton(
                      onPressed: () {
                        finish(context);
                      },
                      icon: Icon(Icons.arrow_back_ios, size: 30),
                    ),
                    Text(
                        'Region Sales Report',
                      style: TextStyle(
                        decoration: TextDecoration.none,
                        color: Colors.black,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                // --- End of change ---
              ),
            ),
            Consumer<HeadCashierDashboardScreenProvider>(
              builder: (context, cashierMainPro, child) {
                print("UI: completedSettlementCountsss = ${cashierMainPro.completedSettlementCount}");
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(child: StatusCard(title: 'Total Routes', count: cashierMainPro.totalRouteCount)),
                    sizedBoxWT15,
                    Expanded(child: StatusCard(title: 'Closed', count: cashierMainPro.completedSettlementCount)),
                    sizedBoxWT15,
                    Expanded(child: StatusCard(title: 'Pending Routes', count: cashierMainPro.pendingSettlementCount)),
                  ],
                );
              },
            ),
            SizedBox(height: 15,),
            Consumer<HeadCashierDashboardScreenProvider>(
              builder: (context, cashierMainPro, child) {
                // print("UI: completedSettlementCount = ${cashierMainPro.completedSettlementCount}");
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: cashierMainPro.isExecutiveLoading
                          ? Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(13),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          children: [
                            Text_Widget(
                              text: 'Total Executives',
                              fontSize: 14,
                              fontweight: wt500,
                              color: black0000,
                            ),
                            sizedBoxHT10,
                            const SizedBox(
                              height: 25,
                              width: 25,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ],
                        ),
                      )
                          : StatusCard(
                          title: 'Total Executives',
                          count: cashierMainPro.totalExecutiveCount
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: cashierMainPro.isExecutiveLoading
                          ? Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(13),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          children: [
                            Text_Widget(
                              text: 'Executive Closed',
                              fontSize: 14,
                              fontweight: wt500,
                              color: black0000,
                            ),
                            sizedBoxHT10,
                            const SizedBox(
                              height: 25,
                              width: 25,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ],
                        ),
                      )
                          : StatusCard(
                          title: 'Executive Closed',
                          count: cashierMainPro.executiveClosedCount
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      child: cashierMainPro.isExecutiveLoading
                          ? Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(0, 1),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(13),
                          color: whiteFFFF,
                        ),
                        child: Column(
                          children: [
                            Text_Widget(
                              text: 'Executive Pending',
                              fontSize: 14,
                              fontweight: wt500,
                              color: black0000,
                            ),
                            sizedBoxHT10,
                            const SizedBox(
                              height: 25,
                              width: 25,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          ],
                        ),
                      )
                          : StatusCard(
                          title: 'Executive Pending',
                          count: cashierMainPro.executivePendingCount
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            const Divider(
              height: 5,
              thickness: 5,
              color: greyF3F3,
            ),
            const SizedBox(height: 16),
            // WRAP THE PROBLEMATIC WIDGET WITH MATERIAL
            Material(
              color: Colors.transparent,
              child: StatsGridForHeadCashier(adminRegionId: widget.adminRegionId),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class StatusCard extends StatelessWidget {
  const StatusCard({
    super.key,
    required this.title,
    required this.count,
    this.textColor,
  });
  final String title;
  final Color? textColor;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
        borderRadius: BorderRadius.circular(13),
        color: whiteFFFF,
      ),
      child: Column(
        children: [
          Text_Widget(
            text: title,
            fontSize: 14,
            fontweight: wt500,
            color: textColor ?? black0000,
          ),
          sizedBoxHT10,
          Text_Widget(
            text: count.toString(),
            fontSize: 21,
            fontweight: wt600,
            color: textColor ?? black0000,
          ),
        ],
      ),
    );
  }
}
