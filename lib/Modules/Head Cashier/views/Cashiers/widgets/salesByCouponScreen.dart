import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/summerySection.dart';
import 'package:riviere/Modules/Head%20Cashier/views/DashboardScreen/widgets/tableDataForCouponBookSale.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../../Cashier(Web)/models/CouponReportModel.dart';
import '../../../../Sales Executive/models/salesReportModelForSe.dart';
import '../../../Controllers/HeadCashierMainProvider.dart';
import '../../../Controllers/headCashierDashboardScreenController.dart';
import '../../Corporate Customers/widgets/custom_tabs_for_FM.dart';

class SalesByCouponDetailScreenForHeadCashier extends StatelessWidget {
  const SalesByCouponDetailScreenForHeadCashier({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, BoxConstraints constraints) {
      final dashboardProvider =
          Provider.of<HeadCashierDashboardScreenProvider>(context);
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          dashboardProvider.backToPreviousScreen();
                        },
                        child: const Icon(Icons.arrow_back_ios_new,
                            size: 18, color: black1B1F),
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Coupon Sale ',
                        fontSize: 16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Consumer2<HeadCashierMainProvider,
                              HeadCashierDashboardScreenProvider>(
                          builder: (context, headMainPro, dashboardPro, child) {
                        return Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                offset: Offset(0, 4),
                                blurRadius: 8,
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: Center(
                            child: InkWell(
                              onTap: () {
                                String dateText = DateFormat('dd-MM-yyyy')
                                    .format(dashboardPro.selectedDate);
                                String routeNumber =
                                    headMainPro.selectedRouteNumber.isEmpty
                                        ? '-'
                                        : headMainPro.selectedRouteNumber;

                                headMainPro.downloadSaleByCouponPDF(
                                  context,
                                  dateText: dateText,
                                  routeNumber: routeNumber,
                                );
                              },
                              child: headMainPro.isCouponPdfLoading
                                  ? const Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Image.asset(
                                      "assets/images/vscode-icons_file-type-pdf2.png",
                                      scale: 4,
                                    ),
                            ),
                          ),
                        );
                      }),
                      SizedBox(
                        width: 15,
                      ),
                      Consumer2<HeadCashierMainProvider,
                              HeadCashierDashboardScreenProvider>(
                          builder: (context, headMainPro, dashboardPro, child) {
                        return GestureDetector(
                          onTap: () async {
                            String dateText = DateFormat('dd-MM-yyyy')
                                .format(dashboardPro.selectedDate);
                            String routeNumber =
                                headMainPro.selectedRouteNumber.isEmpty
                                    ? '-'
                                    : headMainPro.selectedRouteNumber;

                            await headMainPro.downloadSaleByCouponExcel(
                              context,
                              dateText: dateText,
                              routeNumber: routeNumber,
                            );
                          },
                          child: Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  offset: Offset(0, 4),
                                  blurRadius: 8,
                                  spreadRadius: 0,
                                ),
                              ],
                            ),
                            child: Center(
                                child: headMainPro.isCouponExcelLoading
                                    ? const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Image.asset(
                                        "assets/images/vscode-icons_file-type-excel.png",
                                        scale: 4,
                                      )),
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
              sizedBoxHT20,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                alignment: Alignment.topRight,
                child: Consumer<HeadCashierMainProvider>(
                    builder: (context21, headMainPro, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSummaryColumn(
                          '${headMainPro.couponLeafWiseReportMap.values.toList().length}',
                          'Count'),
                      _buildSummaryColumn(
                          '${headMainPro.totalCouponQuantity}', 'Qty'),
                      _buildSummaryColumn(
                          '${headMainPro.totalCouponPrice.toStringAsFixed(2)}',
                          'Price'),
                      _buildSummaryColumn(
                          '${headMainPro.totalUniqueCustomers}', 'Customers'),
                    ],
                  );
                }),
              ),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        offset: const Offset(0, 4),
                        blurRadius: 10,
                        spreadRadius: -2,
                        color: Colors.black.withOpacity(0.1),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Expanded(child: buildCouponReportTable(context)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildSummaryColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: orange770A,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: grey5454,
          ),
        ),
      ],
    );
  }

  Widget buildCouponReportTable(BuildContext context) {
    return Consumer<HeadCashierMainProvider>(
      builder: (context, provider, child) {
        if (provider.couponLeafWiseReportMap.isEmpty) {
          return Center(
            child: Text(
              "No Data Found",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          );
        }

        final List<CouponReportModelNew> couponList =
            provider.couponLeafWiseReportMap.values.toList();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50.0),
          child: Column(
            children: [
              buildCouponTableHeader(),
              Expanded(
                child: ListView.builder(
                  itemCount: couponList.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        InkWell(
                          onTap: () {
                            provider.toggleCouponExpansion(index);
                          },
                          child: buildCouponTableRow(
                            context,
                            couponList[index],
                            index,
                            provider.expandedCouponIndex == index,
                          ),
                        ),
                        if (provider.expandedCouponIndex == index)
                          buildExpandedDetails(couponList[index]),
                      ],
                    );
                  },
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget buildExpandedDetails(CouponReportModelNew row) {
    return Container(
      color: Colors.blue.shade50,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sub-header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: const [
                Expanded(
                  flex: 3,
                  child: Text(
                    "Customer Name",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Customer Code",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Phone",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    "Qty",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Total",
                    textAlign: TextAlign.right,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Time",
                    textAlign: TextAlign.right,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 4),
          // Bill details list
          ...row.billDetails.map((detail) {
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
              margin: const EdgeInsets.only(bottom: 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      detail.customerName,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      detail.customerCode.isNotEmpty
                          ? detail.customerCode
                          : (detail.customerPhone.isNotEmpty ? detail.customerPhone : '-'),
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      detail.customerPhone,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Text(
                      detail.quantity.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      detail.totalPrice.toStringAsFixed(2),
                      textAlign: TextAlign.right,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      "${outputDateTimeFormat.format(detail.time)}",
                      textAlign: TextAlign.right,
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget buildCouponTableRow(
    BuildContext context,
    CouponReportModelNew row,
    int index,
    bool isExpanded,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: index % 2 == 0 ? Colors.grey.shade100 : Colors.white,
        border: Border(
          left: BorderSide(
            color: isExpanded ? Colors.blue : Colors.transparent,
            width: 3,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("${index + 1}", textAlign: TextAlign.center),
                SizedBox(width: 4),
                Icon(
                  isExpanded ? Icons.expand_less : Icons.expand_more,
                  size: 16,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(row.couponName),
          ),
          Expanded(
            flex: 2,
            child: Text(
              row.unitPrice.toStringAsFixed(2),
              textAlign: TextAlign.right,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              row.couponCount.toString(),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              row.totalPrice.toStringAsFixed(2),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCouponTableHeader() {
    return Container(
      color: Colors.blue.shade50,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Row(
        children: const [
          Expanded(flex: 1, child: Text("SL", textAlign: TextAlign.center)),
          Expanded(flex: 2, child: Text("Coupon Name")),
          Expanded(
              flex: 2, child: Text("Unit Price", textAlign: TextAlign.right)),
          Expanded(flex: 2, child: Text("Qty", textAlign: TextAlign.center)),
          Expanded(flex: 2, child: Text("Total", textAlign: TextAlign.right)),
        ],
      ),
    );
  }
}
