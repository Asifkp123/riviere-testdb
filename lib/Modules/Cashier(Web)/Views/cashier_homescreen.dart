import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/penalty_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_card_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_cash_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/sales_by_creditCustomers.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/total_recieved_amount_for_cashier.dart';
import 'package:riviere/Modules/Cashier(Web)/Views/total_sales_amount_for_cashier.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:universal_html/js.dart' as js;

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../Controllers/casher_controller.dart';
import '../models/searchRoute_Model.dart';
import '../models/search_tabs_Model.dart';
import 'corporate_ customers_for_cashier.dart';
import 'coupon_book_sale_details_for_cashier.dart';
import 'coupon_book_sale_for_cashier.dart';
import 'credit_settlement_screen.dart';

class CashierHomeScreen extends StatefulWidget {
  String docId,
      fromWhere,
      regionId,
      routeNumber,
      queryId,
      cashierId,
      staffName,
      routeList,
      staffJobRole;
  SearchRouteAndSEModel searchedModel;
  final bool isSalesmenRequired;
  CashierHomeScreen({
    super.key,
    required this.docId,
    required this.fromWhere,
    required this.regionId,
    required this.routeNumber,
    required this.searchedModel,
    required this.queryId,
    required this.cashierId,
    required this.staffName,
    required this.routeList,
    required this.staffJobRole,
    this.isSalesmenRequired = false,
  });

  @override
  State<CashierHomeScreen> createState() => _CashierHomeScreenState();
}

class _CashierHomeScreenState extends State<CashierHomeScreen> {
  bool _isTapping = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final cashierPro = Provider.of<CashierProvider>(context, listen: false);
        cashierPro.resetCashierDateFilter();
        _setInitialRoundOff(cashierPro);
      }
    });
  }

  /// Auto-fills [roundOffCt] with the current receivable amount on initial load
  /// when the field is still empty.
  void _setInitialRoundOff(CashierProvider cashierPro) {
    if (cashierPro.roundOffCt.text.trim().isNotEmpty) return;
    final double receivableAmount = (cashierPro.totalSalesByCashAmount +
            cashierPro.couponReceivedCash +
            cashierPro.shortageAmount) -
        cashierPro.depositReturnedAmount.abs() -
        cashierPro.cashExcessTransferAmount +
        cashierPro.cardExcessTransferAmount;
    if (receivableAmount > 0) {
      cashierPro.roundOffCt.text = receivableAmount.toStringAsFixed(2);
      cashierPro.calculateDailySettlementPendingAmount(
          cashierPro.receiveAmountCt.text);
    }
  }

  void _updateActiveTab(SearchTabsModel item, CashierProvider cashierPro,
      {String? overrideDocId}) {
    setState(() {
      widget.fromWhere =
          item.queryCategory == "ROUTE" ? "ROUTE" : "SALES_EXECUTIVE";
      widget.docId = overrideDocId ?? item.staffId;
      widget.regionId = item.regionId;
      widget.queryId = item.queryId;
      widget.routeNumber =
          item.routeNumber.isNotEmpty ? item.routeNumber.first.toString() : '';
      widget.routeList = item.routeNumber.join(',');

      if (item.queryCategory == "ROUTE") {
        final hasSalesman = cashierPro.searchedSalesMansList.isNotEmpty;
        final firstSalesman =
            hasSalesman ? cashierPro.searchedSalesMansList.first : null;
        widget.staffName = firstSalesman?.staffName ?? '';
        widget.staffJobRole = firstSalesman?.staffJobRole ?? '';
        widget.searchedModel = SearchRouteAndSEModel(
          overrideDocId ?? '',
          firstSalesman?.staffName ?? '',
          firstSalesman?.staffId ?? '',
          firstSalesman?.staffPhone ?? '',
          firstSalesman?.creditLimit ?? 0.0,
          item.routeNumber,
          item.region,
          item.regionId,
          "ROUTE",
          firstSalesman?.staffJobRole ?? '',
        );
      } else {
        widget.staffName = item.staffName;
        widget.staffJobRole = item.staffJobRole;
        widget.searchedModel = SearchRouteAndSEModel(
          item.staffId,
          item.staffName,
          item.staffId,
          item.staffPhone,
          item.creditLimit,
          item.routeNumber,
          item.region,
          item.regionId,
          item.queryCategory,
          item.staffJobRole,
        );
      }
    });
  }

  List<String> gridcount = [
    "Total Sales Amount",
    "Total Received Amount",
    "Sales By Cash",
    "Sales By Card",
    "Corporate Customers",
    "Sales By Credit",
    "Sales By Coupon",
    "Bottle Loss",
    "Shortage",
    "Deposit Returned",
    "Coupon Book Sale",
    "Online Payments",
  ];

  List<String> headimage = [
    "",
    "",
    "assets/images/cash Icon.png",
    "assets/web/images/credit_card_24dp_E8EAED_FILL0_wght300_GRAD0_opsz24 1.png",
    "assets/images/credit red.png",
    "assets/images/credit green.png",
    "assets/images/company-enterprise-icon 1.png",
    "assets/images/company-enterprise-icon 1.png",
    "assets/images/company-enterprise-icon 1.png",

    /// need to chnage
    "assets/images/company-enterprise-icon 1.png",

    /// need to chnage
    "assets/finantialManager/couponbooksale.png",
  ];

  List<Color> get headColors => [
        Colors.transparent,
        Colors.transparent,
        orange770A,
        green7100,
        yellowB500,
        yellowF49D,
        blue7BD9,
        blue51C2,
        red70000,
        greenC5000,
        violet13A2,
        Colors.purple,
      ];

  List<String> get headname => [
        "",
        "",
        "Sales By Cash",
        "Sales By Card",
        "Corporate Customers",
        "Sales By Credit",
        "Sales By Coupon",
        "Bottle Loss",
        "Shortage",
        "Deposit Returned",
        "Coupon Book Sale",
        "Online Payments",
      ];

  final List<Color> colors = [
    orange770A,
    blueAFC2,
    orange770A,
    green7100,
    green500,
    blue51C2,
    green71000,
    red70000,
    greenC5000,
    blue8ED0,
    greenA500,
    violet13A2,
  ];

  final List<Color> countColors = [
    orange770A,
    blueAFC2,
    orange770A,
    green7100,
    green500,
    blue51C2,
    green71000,
    red70000,
    greenC5000,
    blue8ED0,
    greenA500,
    violet13A2,
  ];

  String _gridLabel(int index) =>
      index < gridcount.length ? gridcount[index] : '';

  String _headLabel(int index) =>
      index < headname.length ? headname[index] : '';

  String _headImagePath(int index) =>
      index < headimage.length ? headimage[index] : '';

  Color _headColorAt(int index) =>
      index < headColors.length ? headColors[index] : Colors.transparent;

  Color _amountColorAt(int index) =>
      index < colors.length ? colors[index] : blue51C2;

  Color _countColorAt(int index) =>
      index < countColors.length ? countColors[index] : blue51C2;

  double _amountAt(CashierProvider provider, int index) =>
      index < provider.cashierSalesReportAmountList.length
          ? provider.cashierSalesReportAmountList[index]
          : 0;

  int _countAt(CashierProvider provider, int index) =>
      index < provider.cashierSalesReportCountList.length
          ? provider.cashierSalesReportCountList[index]
          : 0;

  @override
  Widget build(BuildContext context) {
    print("dddddddddddddddddd : ${widget.fromWhere}");
    print("routetttttttttttt : ${widget.routeNumber}");
    final cashierProvider =
        Provider.of<CashierProvider>(context, listen: false);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Consumer<CashierProvider>(builder: (context58, val, child) {
          return Column(children: [
            Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                ),
                height: 80,
                width: width,
                decoration: const BoxDecoration(color: blue2C3F),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Visibility(
                      visible: widget.fromWhere != 'BRANCH_MANAGER',
                      child: Row(
                        children: [
                          // Consumer<CashierProvider>(
                          //     builder: (context25,cashierPro,child) {
                          //       return cashierPro.dialyClosingStatus.isNotEmpty?
                          //         Text(' STATUS : ${cashierPro.dialyClosingStatus}',
                          //         style: const TextStyle(
                          //           fontSize: 15,
                          //           color: Colors.white,
                          //           fontWeight: FontWeight.w600,
                          //         ),
                          //       ):SizedBox.shrink();
                          //     }
                          // ),
                          Consumer<CashierProvider>(
                            builder: (context25, cashierPro, child) {
                              return cashierPro.dialyClosingStatus.isNotEmpty
                                  ? Text(
                                      'STATUS : ${cashierPro.dialyClosingStatus}',
                                      style: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    )
                                  : const Text(
                                      'STATUS : Not Closed Yet',
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    );
                            },
                          ),

                          const SizedBox(
                            width: 10,
                          ),
                          SizedBox(
                            // color: Colors.red,
                            height: 50,
                            width: width * 0.61,
                            child: Consumer2<CashierProvider,
                                BranchManagerSalesProvider>(
                              builder:
                                  (context98, cashierPro, bmSalesPro, child) {
                                return ValueListenableBuilder<int>(
                                  valueListenable:
                                      cashierPro.selectedIndexNotifier,
                                  builder: (context69, selectedIndex, _) {
                                    return ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: cashierPro
                                          .cashierSearchedTabList.length,
                                      itemBuilder: (context56, index) {
                                        final item = cashierPro
                                            .cashierSearchedTabList[index];
                                        final isSelected =
                                            index == selectedIndex;

                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 5),
                                          child: GestureDetector(
                                            // onTap: () => selectedIndexNotifier.value = index,
                                            onTap: () async {
                                              BranchManagerSalesProvider
                                                  bmSalesProvider = Provider.of<
                                                          BranchManagerSalesProvider>(
                                                      context,
                                                      listen: false);
                                              CashierProvider cashierProvider =
                                                  Provider.of<CashierProvider>(
                                                      context,
                                                      listen: false);
                                              cashierPro.clearHomeSearchCt();
                                              cashierPro
                                                  .notifySelectedSearchTab(
                                                      index);
                                              DateTime day = DateTime.now();
                                              DateTime firstDate = DateTime(
                                                  day.year, day.month, day.day);
                                              DateTime endDate = DateTime(
                                                  day.year,
                                                  day.month,
                                                  day.day,
                                                  23,
                                                  59,
                                                  59,
                                                  999);
                                              showDialog(
                                                context: context,
                                                barrierDismissible: false,
                                                builder: (_) => Center(
                                                  child: Image.asset(
                                                      'assets/loading-ezgif.com-gif-to-webp-converter.webp'),
                                                ),
                                              );
                                              if (widget.fromWhere ==
                                                  'BRANCH_MANAGER') {
                                                bmSalesProvider
                                                    .fetchCreditAmount(
                                                        bmSalesPro
                                                            .salesmanDetails
                                                            .staffId,
                                                        bmSalesPro
                                                            .salesmanDetails
                                                            .routeNumber
                                                            .first);
                                                bmSalesProvider
                                                    .fetchTotalPaidCreditAmount(
                                                        bmSalesPro
                                                            .salesmanDetails
                                                            .routeNumber
                                                            .first);
                                                cashierPro
                                                    .selectCashierDate(day);
                                                await cashierPro
                                                    .fetchSeOrRouteSalesReport(
                                                        bmSalesPro
                                                            .salesmanDetails
                                                            .staffId,
                                                        firstDate,
                                                        endDate);
                                                cashierProvider
                                                    .fetchCreditAmount(
                                                        bmSalesPro
                                                            .salesmanDetails
                                                            .staffId);
                                              } else {
                                                try {
                                                  cashierPro
                                                      .checkSettlementStatus(
                                                          item.staffId,
                                                          firstDate,
                                                          endDate);
                                                  print(
                                                      "queryCategory  : ${item.queryCategory}");
                                                  if (item.queryCategory !=
                                                      "ROUTE") {
                                                    cashierPro
                                                        .selectCashierDate(day);
                                                    await cashierPro
                                                        .fetchSeOrRouteSalesReport(
                                                            item.staffId,
                                                            firstDate,
                                                            endDate);
                                                    await cashierPro
                                                        .fetchStoreStatusForCashier(
                                                      item.regionId,
                                                      '',
                                                      item.staffId,
                                                      'SALES_EXECUTIVE',
                                                      firstDate,
                                                      endDate,
                                                    );
                                                    Navigator.of(context).pop();
                                                    _updateActiveTab(
                                                        item, cashierPro);
                                                    cashierPro
                                                        .setSearchStaffDetails(
                                                            item.staffJobRole,
                                                            item.staffName,
                                                            item.staffId,
                                                            item.staffPhone,
                                                            "SALES_EXECUTIVE",
                                                            item.routeNumber,
                                                            item.creditLimit);
                                                  } else {
                                                    String
                                                        loggedInCashierRoute =
                                                        "104";
                                                    print(
                                                        "Region Id  : ${item.regionId}");
                                                    print(
                                                        "item.routeNumber.first : " +
                                                            item.routeNumber
                                                                .first);
                                                    await cashierPro
                                                        .checkSalesmanExistOrNotInRoute(
                                                            item.regionId,
                                                            item.routeNumber
                                                                .first);
                                                    if (cashierPro
                                                        .searchedSalesMansList
                                                        .isNotEmpty) {
                                                      final firstDoc = cashierPro
                                                          .searchedSalesMansList
                                                          .first
                                                          .docId;
                                                      await cashierPro
                                                          .fetchSeOrRouteSalesReport(
                                                              firstDoc,
                                                              firstDate,
                                                              endDate,
                                                              isSalesmenRequired:
                                                                  true);
                                                      await cashierPro
                                                          .fetchStoreStatusForCashier(
                                                        item.regionId,
                                                        item.routeNumber.first,
                                                        item.staffId,
                                                        'ROUTE',
                                                        firstDate,
                                                        endDate,
                                                      );
                                                      Navigator.of(context)
                                                          .pop();
                                                      _updateActiveTab(
                                                          item, cashierPro,
                                                          overrideDocId:
                                                              firstDoc);
                                                      cashierPro
                                                          .setSalesmanSelection();
                                                      cashierPro.setSearchStaffDetails(
                                                          cashierPro
                                                              .searchedSalesMansList
                                                              .first
                                                              .staffJobRole,
                                                          cashierPro
                                                              .searchedSalesMansList
                                                              .first
                                                              .staffName,
                                                          cashierPro
                                                              .searchedSalesMansList
                                                              .first
                                                              .staffId,
                                                          cashierPro
                                                              .searchedSalesMansList
                                                              .first
                                                              .staffPhone,
                                                          "ROUTE",
                                                          item.routeNumber,
                                                          cashierPro
                                                              .searchedSalesMansList
                                                              .first
                                                              .creditLimit);

                                                      // callNextReplacement(
                                                      //   CashierHomeScreen(
                                                      //     docId: firstDoc,
                                                      //     fromWhere: 'ROUTE',
                                                      //     regionId: item.regionId,
                                                      //     routeNumber: item.routeNumber,
                                                      //     searchedModel: searchModel, queryId: item.queryId,cashierId:cashierId,
                                                      //   ),
                                                      //   context,
                                                      // );
                                                    } else {
                                                      Navigator.of(context)
                                                          .pop(); // Close if no results
                                                      ScaffoldMessenger.of(
                                                              context)
                                                          .showSnackBar(
                                                        const SnackBar(
                                                            content: Text(
                                                                'No salesman found for this route.')),
                                                      );
                                                    }
                                                  }
                                                  cashierPro
                                                      .clearSettlementControllers();
                                                  cashierPro.fetchCreditAmount(
                                                      item.staffId);
                                                } catch (e) {
                                                  Navigator.of(context)
                                                      .pop(); // Ensure dialog is closed on error
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                        content:
                                                            Text('Error: $e')),
                                                  );
                                                }
                                              }
                                            },
                                            child: Container(
                                              width: 175,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                color: isSelected
                                                    ? Colors.white
                                                    : Colors.white
                                                        .withOpacity(0.15),
                                              ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Container(
                                                    height: 25,
                                                    width: 25,
                                                    decoration:
                                                        const BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: blue008E,
                                                    ),
                                                    child: Image.asset(
                                                      "assets/web/icons/route.png",
                                                      scale: 4,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: 104,
                                                    child: Text(
                                                      item.routeNumber
                                                              .isNotEmpty
                                                          ? item.routeNumber
                                                              .join(',')
                                                          : '',
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style:
                                                          GoogleFonts.poppins(
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        fontSize: 14,
                                                        color: isSelected
                                                            ? black1111
                                                            : Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () async {
                                                      final tabCount = cashierPro
                                                          .cashierSearchedTabList
                                                          .length;

                                                      if (tabCount == 1) {
                                                        finish(context);
                                                      } else {
                                                        final wasSelected =
                                                            isSelected;
                                                        final currentIndex =
                                                            index;

                                                        // Remove the tab first
                                                        cashierPro
                                                            .clearSearchTabInHome(
                                                                item.queryId,
                                                                widget
                                                                    .cashierId);

                                                        // Delay a frame to let list update before accessing the new list
                                                        await Future.delayed(
                                                            const Duration(
                                                                milliseconds:
                                                                    10));

                                                        // Determine new index after deletion
                                                        int newIndex =
                                                            currentIndex;
                                                        if (currentIndex >=
                                                            cashierPro
                                                                .cashierSearchedTabList
                                                                .length) {
                                                          newIndex = cashierPro
                                                                  .cashierSearchedTabList
                                                                  .length -
                                                              1;
                                                        }

                                                        // If the deleted tab was selected, jump to new one
                                                        if (wasSelected) {
                                                          cashierPro
                                                              .clearHomeSearchCt();
                                                          cashierPro
                                                              .notifySelectedSearchTab(
                                                                  newIndex);

                                                          final newItem = cashierPro
                                                                  .cashierSearchedTabList[
                                                              newIndex];

                                                          DateTime day =
                                                              DateTime.now();
                                                          DateTime firstDate =
                                                              DateTime(
                                                                  day.year,
                                                                  day.month,
                                                                  day.day);
                                                          DateTime endDate =
                                                              DateTime(
                                                                  day.year,
                                                                  day.month,
                                                                  day.day,
                                                                  23,
                                                                  59,
                                                                  59,
                                                                  999);

                                                          showDialog(
                                                            context: context,
                                                            barrierDismissible:
                                                                false,
                                                            builder: (_) =>
                                                                Center(
                                                              child: Image.asset(
                                                                  'assets/loading-ezgif.com-gif-to-webp-converter.webp'),
                                                            ),
                                                          );

                                                          try {
                                                            cashierPro
                                                                .checkSettlementStatus(
                                                                    newItem
                                                                        .staffId,
                                                                    firstDate,
                                                                    endDate);

                                                            if (newItem
                                                                    .queryCategory !=
                                                                "ROUTE") {
                                                              cashierPro
                                                                  .selectCashierDate(
                                                                      day);
                                                              await cashierPro
                                                                  .fetchSeOrRouteSalesReport(
                                                                      newItem
                                                                          .staffId,
                                                                      firstDate,
                                                                      endDate);
                                                              await cashierPro
                                                                  .fetchStoreStatusForCashier(
                                                                newItem
                                                                    .regionId,
                                                                '',
                                                                newItem.staffId,
                                                                'SALES_EXECUTIVE',
                                                                firstDate,
                                                                endDate,
                                                              );
                                                              Navigator.of(
                                                                      context)
                                                                  .pop();
                                                              _updateActiveTab(
                                                                  newItem,
                                                                  cashierPro);

                                                              cashierPro
                                                                  .setSearchStaffDetails(
                                                                newItem
                                                                    .staffJobRole,
                                                                newItem
                                                                    .staffName,
                                                                newItem.staffId,
                                                                newItem
                                                                    .staffPhone,
                                                                "SALES_EXECUTIVE",
                                                                newItem
                                                                    .routeNumber,
                                                                newItem
                                                                    .creditLimit,
                                                              );
                                                            } else {
                                                              await cashierPro
                                                                  .checkSalesmanExistOrNotInRoute(
                                                                      newItem
                                                                          .regionId,
                                                                      newItem
                                                                          .routeNumber
                                                                          .first);
                                                              if (cashierPro
                                                                  .searchedSalesMansList
                                                                  .isNotEmpty) {
                                                                final firstDoc =
                                                                    cashierPro
                                                                        .searchedSalesMansList
                                                                        .first
                                                                        .docId;
                                                                await cashierPro
                                                                    .fetchSeOrRouteSalesReport(
                                                                        firstDoc,
                                                                        firstDate,
                                                                        endDate,
                                                                        isSalesmenRequired:
                                                                            true);
                                                                await cashierPro
                                                                    .fetchStoreStatusForCashier(
                                                                  newItem
                                                                      .regionId,
                                                                  newItem
                                                                      .routeNumber
                                                                      .first,
                                                                  newItem
                                                                      .staffId,
                                                                  'ROUTE',
                                                                  firstDate,
                                                                  endDate,
                                                                );
                                                                Navigator.of(
                                                                        context)
                                                                    .pop();
                                                                _updateActiveTab(
                                                                    newItem,
                                                                    cashierPro,
                                                                    overrideDocId:
                                                                        firstDoc);

                                                                cashierPro
                                                                    .setSalesmanSelection();
                                                                cashierPro
                                                                    .setSearchStaffDetails(
                                                                  cashierPro
                                                                      .searchedSalesMansList
                                                                      .first
                                                                      .staffJobRole,
                                                                  cashierPro
                                                                      .searchedSalesMansList
                                                                      .first
                                                                      .staffName,
                                                                  cashierPro
                                                                      .searchedSalesMansList
                                                                      .first
                                                                      .staffId,
                                                                  cashierPro
                                                                      .searchedSalesMansList
                                                                      .first
                                                                      .staffPhone,
                                                                  "ROUTE",
                                                                  newItem
                                                                      .routeNumber,
                                                                  cashierPro
                                                                      .searchedSalesMansList
                                                                      .first
                                                                      .creditLimit,
                                                                );
                                                              } else {
                                                                Navigator.of(
                                                                        context)
                                                                    .pop();
                                                                ScaffoldMessenger.of(
                                                                        context)
                                                                    .showSnackBar(
                                                                  const SnackBar(
                                                                      content: Text(
                                                                          'No salesman found for this route.')),
                                                                );
                                                              }
                                                            }
                                                            cashierPro
                                                                .clearSettlementControllers();
                                                            cashierPro
                                                                .fetchCreditAmount(
                                                                    newItem
                                                                        .staffId);
                                                          } catch (e) {
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
                                                            ScaffoldMessenger
                                                                    .of(context)
                                                                .showSnackBar(
                                                              SnackBar(
                                                                  content: Text(
                                                                      'Error: $e')),
                                                            );
                                                          }
                                                        }
                                                      }
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      width: 25,
                                                      decoration:
                                                          const BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: greyEBEB,
                                                      ),
                                                      child: const Icon(
                                                        Icons.close,
                                                        color: Colors.black54,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                            ),
                          )
                        ],
                      ),
                    ),
                    widget.fromWhere == "SALES_EXECUTIVE"
                        ? Flexible(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Sales Executive : ${widget.staffName}',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          )
                        : widget.fromWhere == "ROUTE"
                            ? Text(
                                'Route No : ${widget.routeNumber}',
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              )
                            : const SizedBox(),
                    Row(
                      children: [
                        SizedBox(
                          width: width / 60,
                        ),
                        Consumer<CashierProvider>(
                            builder: (context33, cashierPro, child) {
                          return InkWell(
                            onTap: () {
                              if (widget.fromWhere == "SALES_EXECUTIVE") {
                                cashierPro.addToCashierSearchedTabList(
                                    'SALES_EXECUTIVE',
                                    widget.docId,
                                    widget.searchedModel.staffName,
                                    widget.searchedModel.staffId,
                                    widget.searchedModel.staffPhone,
                                    widget.searchedModel.staffJobRole,
                                    widget.searchedModel.routeNumber,
                                    widget.queryId,
                                    widget.searchedModel.creditLimit, []);
                              } else {
                                List<String> staffNamesList = cashierPro
                                    .searchedSalesMansList
                                    .map((e) => e.staffName)
                                    .toList();
                                cashierPro.addToCashierSearchedTabList(
                                    'ROUTE',
                                    widget.docId,
                                    "",
                                    "",
                                    "",
                                    "",
                                    // cashierPro.addCashierSearchedTabsIntoDb('ROUTE',docId,"","","","",
                                    widget.searchedModel.routeNumber,
                                    widget.queryId,
                                    0,
                                    staffNamesList);
                              }
                              Navigator.pop(context);
                            },
                            child: Container(
                              height: 32,
                              width: 32,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle, color: blueDBF3),
                              child: const Icon(
                                Icons.remove,
                                color: black1111,
                                size: 18,
                              ),
                            ),
                          );
                        }),
                        SizedBox(
                          width: width / 60,
                        ),
                        Consumer<CashierProvider>(
                            builder: (context33, cashierPro, child) {
                          return InkWell(
                            onTap: () async {
                              final prefs =
                                  await SharedPreferences.getInstance();
                              String cashierId =
                                  prefs.getString('userId') ?? '';
                              cashierPro.clearSearchTabInHome(
                                  widget.queryId, cashierId);
                              cashierPro.clearHomeSearchCt();
                              back(context);
                            },
                            child: Container(
                              height: 32,
                              width: 32,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle, color: redDD100),
                              child: const Icon(
                                Icons.close,
                                color: whiteFFFF,
                                size: 18,
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ],
                )),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Visibility(
                        visible: widget.fromWhere != 'BRANCH_MANAGER',
                        child: Row(
                          children: [
                            Text(
                              "Today's Sales Report",
                              style: GoogleFonts.poppins(
                                color: black1111,
                                fontWeight: FontWeight.w300,
                                fontSize: 22,
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Consumer<CashierProvider>(
                                builder: (context58, cashierPro, child) {
                              return SizedBox(
                                height: 50,
                                child: ListView.builder(
                                    shrinkWrap: true,
                                    scrollDirection: Axis.horizontal,
                                    itemCount:
                                        cashierPro.searchedSalesMansList.length,
                                    itemBuilder: (context21, int index) {
                                      SearchSalesmanDetailsModel item =
                                          cashierPro
                                              .searchedSalesMansList[index];
                                      return InkWell(
                                        splashColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        onTap: () async {
                                          cashierPro.closeExpandedtoggle();
                                          if (cashierPro.isFetchingSalesReport)
                                            return;
                                          if (item.staffJobRole == "Driver" ||
                                              item.staffJobRole ==
                                                  "Sales Executive") {
                                            cashierPro.setDriverSelected(true);
                                          } else {
                                            cashierPro.setDriverSelected(false);
                                          }
                                          DateTime day = cashierPro
                                              .selectedCashierDateTime;
                                          DateTime firstDate = DateTime(
                                              day.year, day.month, day.day);
                                          DateTime endDate = DateTime(
                                              day.year,
                                              day.month,
                                              day.day,
                                              23,
                                              59,
                                              59,
                                              999);
                                          cashierPro
                                              .clearSettlementControllers();
                                          cashierPro
                                              .fetchCreditAmount(item.staffId);
                                          cashierPro.checkSettlementStatus(
                                              item.staffId, firstDate, endDate);
                                          cashierPro
                                              .setSalesmanSelectionItemWiseSr(
                                                  item.staffId);
                                          cashierPro.selectCashierDate(day);
                                          // cashierPro.makeExpandableFalse();
                                          // Fetch coupon book sales using the selected salesman's ID
                                          print("clicked here");
                                          cashierPro.fetchCouponBookSales(
                                            item.staffId,
                                            firstDate,
                                            endDate,
                                            isRoute: false,
                                          );
                                          cashierPro.setSearchStaffDetails(
                                              item.staffJobRole,
                                              item.staffName,
                                              item.staffId,
                                              item.staffPhone,
                                              "ROUTE",
                                              item.routeNumber,
                                              item.creditLimit);
                                          await cashierPro
                                              .fetchSeOrRouteSalesReport(
                                                  item.staffId,
                                                  firstDate,
                                                  endDate,
                                                  isSalesmenRequired: true);

                                          cashierPro.setSearchFocused(false);
                                          FocusScope.of(context).unfocus();
                                          await cashierPro
                                              .fetchSettlementDetails(
                                                  item.staffId, day);
                                          _setInitialRoundOff(cashierPro);
                                        },
                                        child: Container(
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 7, horizontal: 10),
                                          margin: const EdgeInsets.only(
                                              top: 5, bottom: 5, right: 10),
                                          decoration: BoxDecoration(
                                              color: item.isSelected
                                                  ? blue8ED0
                                                  : Colors.white,
                                              border: Border.all(
                                                color: item.isSelected
                                                    ? blue8ED0
                                                    : Colors.grey,
                                              ),
                                              borderRadius:
                                                  const BorderRadius.all(
                                                      Radius.circular(15))),
                                          child: Text(
                                            item.staffName,
                                            style: GoogleFonts.poppins(
                                                color: item.isSelected
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500),
                                          ),
                                        ),
                                      );
                                    }),
                              );
                            }),
                            const SizedBox(
                              width: 15,
                            ),
                            Consumer<CashierProvider>(
                                builder: (context58, cashierPro, child) {
                              return widget.fromWhere != "SALES_EXECUTIVE"
                                  ? Container(
                                      height: 45,
                                      width: 100,
                                      decoration: BoxDecoration(
                                          color:
                                              cashierPro.isRouteReportSelected
                                                  ? blue8ED0
                                                  : Colors.white,
                                          border: Border.all(
                                            color:
                                                cashierPro.isRouteReportSelected
                                                    ? blue8ED0
                                                    : Colors.grey,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(15))),
                                      child: ElevatedButton(
                                        onPressed: () async {
                                          cashierPro.closeExpandedtoggle();
                                          print(
                                              cashierPro.isRouteReportSelected);
                                          print("ffffffffffffffffffffffffffff");
                                          if (cashierPro.isFetchingSalesReport)
                                            return;
                                          cashierPro.setRouteWiseSelected();
                                          if (widget.fromWhere ==
                                              'SALES_EXECUTIVE') {
                                            cashierPro
                                                .routeSelectionForExecutive();
                                          }
                                          cashierPro.setDriverSelected(true);
                                          cashierPro.setSearchFocused(true);
                                          DateTime day = cashierPro
                                              .selectedCashierDateTime;
                                          DateTime firstDate = DateTime(
                                              day.year, day.month, day.day);
                                          DateTime endDate = DateTime(
                                              day.year,
                                              day.month,
                                              day.day,
                                              23,
                                              59,
                                              59,
                                              999);
                                          cashierPro
                                              .clearSettlementControllers();
                                          cashierPro.fetchCreditAmountRouteWise(
                                              widget.routeNumber);
                                          cashierPro.cashSettledOrNotRouteWise(
                                              widget.routeNumber,
                                              firstDate,
                                              endDate);
                                          cashierPro.selectCashierDate(day);
                                          // cashierPro.makeExpandableFalse();

                                          await cashierPro
                                              .fetchSeOrRouteAllSalesReport(
                                                  widget.routeNumber,
                                                  widget.regionId,
                                                  firstDate,
                                                  endDate,
                                                  isSalesmenRequired: true);
                                          await cashierPro
                                              .fetchTodayBillsToGlobalMapByRoute(
                                                  widget.routeNumber,
                                                  widget.regionId,
                                                  firstDate,
                                                  endDate);
                                          await cashierPro
                                              .fetchSettlementDetails(
                                            '',
                                            day,
                                            isRoute: true,
                                            regionId: widget.regionId,
                                            routeNumber: widget.routeNumber,
                                          );
                                          FocusScope.of(context).unfocus();
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              cashierPro.isRouteReportSelected
                                                  ? Colors.blueAccent
                                                  : Colors.white,
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(15)),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20, vertical: 10),
                                        ),
                                        child: Text(
                                          'ROUTES',
                                          style: GoogleFonts.poppins(
                                            color:
                                                cashierPro.isRouteReportSelected
                                                    ? Colors.white
                                                    : Colors.black,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    )
                                  : const SizedBox.shrink();
                            }),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: height / 20,
                  ),
                  Visibility(
                    visible: widget.fromWhere == 'BRANCH_MANAGER',
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10.0),
                      child: Container(
                        height: height / 18.3,
                        width: width / 1.1,
                        color: Colors.red.withOpacity(0.18),
                        alignment: Alignment.center,
                        child: Consumer<BranchManagerSalesProvider>(
                          builder: (context22, reportPro, child) {
                            return reportPro.isLoadingCreditAmount
                                ? const Text(
                                    'Credit amount loading...',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  )
                                : RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: 'Total Credit Payable: ',
                                          style: GoogleFonts.poppins(
                                            fontSize: 15,
                                            fontWeight: wt400,
                                            color: Colors.black,
                                          ),
                                        ),
                                        TextSpan(
                                          text:
                                              '${amountFormat(reportPro.totalCreditAmount - reportPro.totalCreditPaidAmount)} AED',
                                          style: GoogleFonts.poppins(
                                              fontSize: 16,
                                              fontWeight: wt700,
                                              color: Colors.red),
                                        ),
                                      ],
                                    ),
                                  );
                          },
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Consumer<CashierProvider>(
                          builder: (context32, cashierPro, child) {
                        return cashierPro
                                .storeClosingStatusForCashier.isNotEmpty
                            ? Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 15),
                                // width: width / 7.5,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: green00B315.withOpacity(0.1)),
                                child: RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'Store Status : ',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: wt400,
                                          color: black1111,
                                        ),
                                      ),
                                      TextSpan(
                                        text: cashierPro
                                            .storeClosingStatusForCashier,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: wt600,
                                          color: green00B315,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : const SizedBox.shrink();
                      }),
                      const SizedBox(
                        width: 30,
                      ),
                      Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              // Consumer<CashierProvider>(
                              //     builder: (ctx, cashierPro, child) {
                              //       return GestureDetector(
                              //         onTap: () {
                              //           cashierPro
                              //               .downloadSalesByCashSummaryPDF(
                              //             staffName: widget.staffName,
                              //             fromWhere: widget.fromWhere,
                              //             staffId: widget.docId,
                              //             routeNumber: widget.routeNumber,
                              //             regionId: widget.regionId,
                              //           );
                              //         },
                              //         child: Container(
                              //           width: 44,
                              //           height: 44,
                              //           decoration: BoxDecoration(
                              //             color: Colors.white,
                              //             borderRadius:
                              //             BorderRadius.circular(8),
                              //             boxShadow: [
                              //               BoxShadow(
                              //                 color:
                              //                 Colors.black.withOpacity(0.2),
                              //                 offset: Offset(0, 4),
                              //                 blurRadius: 8,
                              //                 spreadRadius: 0,
                              //               ),
                              //             ],
                              //           ),
                              //           child: Center(
                              //               child: cashierPro
                              //                   .isSalesByCashPdfLoading
                              //                   ? const Padding(
                              //                 padding:
                              //                 EdgeInsets.all(8.0),
                              //                 child:
                              //                 CircularProgressIndicator(
                              //                   strokeWidth: 2,
                              //                 ),
                              //               )
                              //                   : Image.asset(
                              //                 "assets/images/vscode-icons_file-type-pdf2.png",
                              //                 scale: 4,
                              //               )),
                              //         ),
                              //       );
                              //     }),
                              // SizedBox(
                              //   width: 15,
                              // ),
                              Consumer<CashierProvider>(
                                  builder: (ctx, cashierPro, child) {
                                return GestureDetector(
                                  onTap: () {
                                    cashierPro.downloadSalesByCashSummaryExcel(
                                      staffName: widget.staffName,
                                      fromWhere: widget.fromWhere,
                                      staffId: widget.docId,
                                      routeNumber: widget.routeNumber,
                                      regionId: widget.regionId,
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
                                        child: cashierPro
                                                .isSalesByCashExcelLoading
                                            ? const Padding(
                                                padding: EdgeInsets.all(8.0),
                                                child:
                                                    CircularProgressIndicator(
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
                          SizedBox(height: 10),
                          const Align(
                              alignment: Alignment.topRight,
                              child: Text("Cash sheet"))
                        ],
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              // Consumer<CashierProvider>(
                              //     builder: (context, cashierPro, child) {
                              //       return GestureDetector(
                              //         onTap: () {
                              //
                              //           cashierPro.downloadCashierHomePDF(
                              //             context,
                              //             staffName: widget.staffName,
                              //             fromWhere: widget.fromWhere,
                              //             staffId: widget.docId,
                              //             regionId: widget.regionId,
                              //           );
                              //         },
                              //         child: Container(
                              //           width: 44,
                              //           height: 44,
                              //           decoration: BoxDecoration(
                              //             color: Colors.white,
                              //             borderRadius: BorderRadius.circular(8),
                              //             boxShadow: [
                              //               BoxShadow(
                              //                 color:
                              //                 Colors.black.withOpacity(0.2),
                              //                 offset: Offset(0, 4),
                              //                 blurRadius: 8,
                              //                 spreadRadius: 0,
                              //               ),
                              //             ],
                              //           ),
                              //           child: Center(
                              //               child: cashierPro.isLoading
                              //                   ? const Padding(
                              //                 padding: EdgeInsets.all(8.0),
                              //                 child:
                              //                 CircularProgressIndicator(
                              //                   strokeWidth: 2,
                              //                 ),
                              //               )
                              //                   : Image.asset(
                              //                 "assets/images/vscode-icons_file-type-pdf2.png",
                              //                 scale: 4,
                              //               )),
                              //         ),
                              //       );
                              //     }),
                              // SizedBox(
                              //   width: 15,
                              // ),
                              Consumer<CashierProvider>(
                                  builder: (context, cashierPro, child) {
                                return GestureDetector(
                                  onTap: () {
                                    cashierPro.downloadCashierHomeExcel(
                                      staffName: widget.staffName,
                                      fromWhere: widget.fromWhere,
                                      staffId: widget.docId,
                                      regionId: widget.regionId,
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
                                        child: cashierPro.isExcelLoading
                                            ? const Padding(
                                                padding: EdgeInsets.all(8.0),
                                                child:
                                                    CircularProgressIndicator(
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
                          SizedBox(height: 10),
                          const Align(
                              alignment: Alignment.topRight,
                              child: Text("Total Sales"))
                        ],
                      ),
                      SizedBox(width: 15),
                      Consumer<CashierProvider>(
                          builder: (context58, cashierPro, child) {
                        return InkWell(
                          onTap: () {
                            print(' KJEFEKFRIJFRIF ');
                            selectDateDialogue(
                              context: context,
                              lastDate: DateTime.now(),
                              firstDate: DateTime(2015),
                              initialDate: DateTime.now(),
                              iconColor: blue3F9D,
                              onDateSelected: (DateTime selectedDate) async {
                                String? currentlySelectedStaffId;

                                if (widget.fromWhere == 'SALES_EXECUTIVE') {
                                  currentlySelectedStaffId =
                                      cashierPro.searchStaffId;
                                } else {
                                  if (cashierPro
                                      .searchedSalesMansList.isNotEmpty) {
                                    try {
                                      var selectedSalesman = cashierPro
                                          .searchedSalesMansList
                                          .firstWhere(
                                              (item) => item.isSelected);
                                      currentlySelectedStaffId =
                                          selectedSalesman.staffId;
                                    } catch (e) {
                                      currentlySelectedStaffId = null;
                                    }
                                  }
                                }
                                // if (cashierPro.searchedSalesMansList.isNotEmpty) {
                                //   try {
                                //     var selectedSalesman = cashierPro
                                //         .searchedSalesMansList
                                //         .firstWhere(
                                //             (item) => item.isSelected);
                                //     currentlySelectedStaffId =
                                //         selectedSalesman.staffId;
                                //   } catch (e) {
                                //     currentlySelectedStaffId = null;
                                //   }
                                // }

                                if (currentlySelectedStaffId == null ||
                                    currentlySelectedStaffId!.isEmpty) {
                                  print("⚠️ Please select a salesman first!");
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            "Select a salesman before checking settlement")),
                                  );
                                  return;
                                }
                                DateTime firstDate = DateTime(selectedDate.year,
                                    selectedDate.month, selectedDate.day);
                                DateTime endDate = DateTime(
                                    selectedDate.year,
                                    selectedDate.month,
                                    selectedDate.day,
                                    23,
                                    59,
                                    59,
                                    999);
                                cashierPro.selectCashierDate(selectedDate);
                                cashierPro.setFilteredDate(selectedDate);
                                // Check if route-wise report is selected
                                if (cashierPro.isRouteReportSelected) {
                                  // Route-wise fetching
                                  await cashierPro
                                      .fetchTodayBillsToGlobalMapByRoute(
                                          widget.routeNumber,
                                          widget.regionId,
                                          firstDate,
                                          endDate);
                                  await cashierPro.fetchSeOrRouteAllSalesReport(
                                      widget.routeNumber,
                                      widget.regionId,
                                      firstDate,
                                      endDate,
                                      isSalesmenRequired: true);
                                  cashierPro.cashSettledOrNotRouteWise(
                                      widget.routeNumber, firstDate, endDate);
                                  await cashierPro.fetchSettlementDetails(
                                    '',
                                    selectedDate,
                                    isRoute: true,
                                    regionId: widget.regionId,
                                    routeNumber: widget.routeNumber,
                                  );
                                } else if (currentlySelectedStaffId != null) {
                                  cashierPro.fetchTodayBillsToGlobalMap(
                                      currentlySelectedStaffId,
                                      firstDate,
                                      endDate);
                                  await cashierPro.fetchSettlementDetails(
                                    currentlySelectedStaffId,
                                    selectedDate,
                                    isRoute: false,
                                  );
                                } else {
                                  try {
                                    cashierPro.fetchTodayBillsToGlobalMap(
                                        currentlySelectedStaffId!,
                                        firstDate,
                                        endDate);
                                  } catch (e) {
                                    print(
                                        "Error: currentlySelectedStaffId is null.");
                                  }
                                }
                                // Only fetch individual sales report if route report is not selected
                                if (!cashierPro.isRouteReportSelected) {
                                  if (widget.fromWhere != "ROUTE") {
                                    await cashierPro.fetchSeOrRouteSalesReport(
                                        widget.docId, firstDate, endDate);
                                    cashierPro.fetchStoreStatusForCashier(
                                        widget.regionId,
                                        widget.routeNumber,
                                        '',
                                        'SALES_EXECUTIVE',
                                        firstDate,
                                        endDate);
                                    await cashierPro.fetchSettlementDetails(
                                      widget.docId,
                                      selectedDate,
                                      isRoute: false,
                                    );
                                  } else {
                                    await cashierPro
                                        .checkSalesmanExistOrNotInRoute(
                                            widget.regionId,
                                            widget.routeNumber);
                                    if (cashierPro
                                        .searchedSalesMansList.isNotEmpty) {
                                      if (currentlySelectedStaffId != null) {
                                        cashierPro
                                            .setSalesmanSelectionItemWiseSr(
                                                currentlySelectedStaffId);
                                      }

                                      String? selectedDocId;
                                      try {
                                        selectedDocId = cashierPro
                                            .searchedSalesMansList
                                            .firstWhere(
                                                (item) => item.isSelected)
                                            .docId;
                                      } catch (e) {
                                        selectedDocId = cashierPro
                                            .searchedSalesMansList.first.docId;
                                      }

                                      String staffIdToUse =
                                          currentlySelectedStaffId ??
                                              cashierPro.searchedSalesMansList
                                                  .first.staffId;
                                      String docIdToUse = selectedDocId ??
                                          cashierPro.searchedSalesMansList.first
                                              .docId;

                                      await cashierPro
                                          .fetchSeOrRouteSalesReport(
                                              staffIdToUse, firstDate, endDate,
                                              isSalesmenRequired: true);
                                      cashierPro.fetchStoreStatusForCashier(
                                          widget.regionId,
                                          widget.routeNumber,
                                          'ROUTE',
                                          docIdToUse,
                                          firstDate,
                                          endDate);
                                      await cashierPro.fetchSettlementDetails(
                                        staffIdToUse,
                                        selectedDate,
                                        isRoute: false,
                                      );
                                    }
                                  }
                                }

                                cashierPro.checkSettlementStatus(
                                    currentlySelectedStaffId ?? '',
                                    firstDate,
                                    endDate);
                              },
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.grey),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  offset: const Offset(0, 4),
                                  blurRadius: 8,
                                  spreadRadius: -2,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Consumer<CashierProvider>(
                                    builder: (context33, cashierPro, child) {
                                  return Text(
                                    cashierPro.selectedCashierDate.isEmpty
                                        ? 'Select Date'
                                        : cashierPro.selectedCashierDate,
                                    style: const TextStyle(fontSize: 14),
                                  );
                                }),
                                const SizedBox(width: 5),
                                Container(
                                    color: Colors.grey, width: 1, height: 20),
                                const SizedBox(width: 5),
                                const Icon(Icons.calendar_month),
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                  Consumer<CashierProvider>(
                    builder: (context58, cashierPro, child) {
                      if (widget.fromWhere != "SALES_EXECUTIVE") {
                        return const SizedBox.shrink();
                      }

                      return Container(
                        height: 45,
                        width: 45,
                        decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.grey),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(15))),
                        child: IconButton(
                          onPressed: () async {
                            if (cashierPro.isFetchingSalesReport) return;

                            // Show loading dialog
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (_) => Center(
                                child: Image.asset(
                                    'assets/loading-ezgif.com-gif-to-webp-converter.webp'),
                              ),
                            );

                            try {
                              DateTime day = DateTime.now();
                              DateTime firstDate =
                                  DateTime(day.year, day.month, day.day);
                              DateTime endDate = DateTime(day.year, day.month,
                                  day.day, 23, 59, 59, 999);

                              await cashierPro.fetchSeOrRouteSalesReport(
                                  widget.docId, firstDate, endDate,
                                  isSalesmenRequired: true);

                              Navigator.of(context).pop();

                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Report refreshed successfully')),
                              );
                            } catch (e) {
                              Navigator.of(context).pop();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Error refreshing: $e')),
                              );
                            }
                          },
                          icon: const Icon(
                            Icons.refresh,
                            color: Colors.blue,
                            size: 24,
                          ),
                        ),
                      );
                    },
                  ),
                  sizedBoxWT10,
                  Consumer<CashierProvider>(
                    builder: (context32, cashierPro, child) {
                      final isExpanded = cashierPro.isExpanded;
                      final buttonText = isExpanded ? "Hide Report" : "Report";
                      final Color backgroundColor =
                          isExpanded ? Colors.grey[400]! : Colors.blueAccent;
                      final Color foregroundColor =
                          isExpanded ? Colors.black87 : Colors.white;

                      final mainButton = ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          // 1. Color: Use state-based colors
                          foregroundColor: foregroundColor,
                          backgroundColor: backgroundColor,

                          // 2. Shape: Rounded corners for a modern look
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),

                          // 3. Padding: Ensure ample space
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 14),

                          // 4. Elevation/Shadow: Give it a nice lift
                          elevation: 5,
                          shadowColor: Colors.black45,
                        ),
                        onPressed: () async {
                          cashierPro.toggleExpand();

                          if (widget.fromWhere != 'SALES_EXECUTIVE') {
                            String? currentlySelectedStaffId;

                            if (cashierPro.searchedSalesMansList.isNotEmpty) {
                              try {
                                // Ensure we are accessing the correct CashierProvider instance (cashierPro)
                                var selectedSalesman = cashierPro
                                    .searchedSalesMansList
                                    .firstWhere((item) => item.isSelected);
                                currentlySelectedStaffId =
                                    selectedSalesman.staffId;
                              } catch (e) {
                                // If no item is selected, staffId remains null
                                currentlySelectedStaffId = null;
                              }
                            }

                            final startOfDay = DateTime(
                                cashierPro.cashierModeOfsaleDateFilterTime.year,
                                cashierPro
                                    .cashierModeOfsaleDateFilterTime.month,
                                cashierPro.cashierModeOfsaleDateFilterTime.day);
                            final endOfDay =
                                startOfDay.add(const Duration(days: 1));

                            // IMPORTANT: Check if route-wise report is selected
                            if (cashierPro.isRouteReportSelected) {
                              print("objectssssssssssssssss");
                              // Route-wise fetching
                              await cashierPro
                                  .fetchTodayBillsToGlobalMapByRoute(
                                      widget.routeNumber,
                                      widget.regionId,
                                      startOfDay,
                                      endOfDay);
                            } else if (currentlySelectedStaffId != null) {
                              await cashierPro.fetchTodayBillsToGlobalMap(
                                  currentlySelectedStaffId,
                                  startOfDay,
                                  endOfDay);
                            } else {
                              // Handle the case where no StaffId is selected
                              try {
                                await cashierPro.fetchTodayBillsToGlobalMap(
                                    currentlySelectedStaffId!,
                                    startOfDay,
                                    endOfDay);
                              } catch (e) {
                                // Handle the exception if the forced non-null fails
                                print(
                                    "Error: currentlySelectedStaffId is null.");
                              }
                            }
                          } else {
                            final startOfDay = DateTime(
                                cashierPro.cashierModeOfsaleDateFilterTime.year,
                                cashierPro
                                    .cashierModeOfsaleDateFilterTime.month,
                                cashierPro.cashierModeOfsaleDateFilterTime.day);
                            final endOfDay =
                                startOfDay.add(const Duration(days: 1));

                            // IMPORTANT: Check if route-wise report is selected
                            if (cashierPro.isRouteReportSelected) {
                              // Route-wise fetching
                              await cashierPro
                                  .fetchTodayBillsToGlobalMapByRoute(
                                      widget.routeNumber,
                                      widget.regionId,
                                      startOfDay,
                                      endOfDay);
                            } else if (widget.docId != '') {
                              await cashierPro.fetchTodayBillsToGlobalMap(
                                  widget.docId, startOfDay, endOfDay);
                            }
                          }

                          // Fetch summary data for the 25-column report
                          String? sName;
                          List<String>? sRoutes;
                          String? sId;
                          try {
                            final selectedSalesman = cashierPro
                                .searchedSalesMansList
                                .firstWhere((item) => item.isSelected);
                            sName = selectedSalesman.staffName;
                            sRoutes = selectedSalesman.routeNumber
                                .map((e) => e.toString())
                                .toList();
                            sId = selectedSalesman.staffId;
                          } catch (e) {
                            // Fallback if no specific salesman selected
                            sName = widget.staffName;
                            sRoutes = [widget.routeNumber];
                            sId = widget.docId;
                          }

                          await cashierPro.prepareSalesByCashSummaryForScreen(
                            staffName: sName,
                            staffRoutes: sRoutes,
                            // staffId: sId,
                            // context: context
                          );

                          // Toggle the expansion using the correct provider instance
                          // cashierPro.toggleExpand();
                          print(cashierPro.isExpanded);
                          print(cashierPro.loaderBool);
                          print("sssssssssssss");
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              buttonText,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              isExpanded
                                  ? Icons.keyboard_arrow_up
                                  : Icons.keyboard_arrow_down,
                              size: 20,
                              color: isExpanded ? Colors.black : Colors.white,
                            ),
                          ],
                        ),
                      );

                      if (!isExpanded) {
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          child: mainButton,
                        );
                      }

                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            mainButton,
                            const SizedBox(width: 15),
                            ElevatedButton.icon(
                              onPressed: () {
                                try {
                                  final tableData = prepareTableData(
                                      cashierPro.todayBillsMap,
                                      cashierPro.todayLostAdjustmentMap);
                                  final itemDetails =
                                      List<Map<String, dynamic>>.from(
                                          tableData['itemDetails'] ?? []);
                                  final totalNetAmount =
                                      (tableData['totalNetAmount'] ?? 0.0)
                                          .toDouble();

                                  if (itemDetails.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'No report data available to copy.'),
                                        backgroundColor: Colors.orange,
                                      ),
                                    );
                                    return;
                                  }

                                  _copyTableToClipboard(
                                      itemDetails, totalNetAmount);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('Table copied successfully'),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Failed to copy table: $e'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              icon: const Icon(Icons.copy, size: 18),
                              label: const Text("Copy"),
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.white,
                                backgroundColor: Colors.green.shade700,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 14),
                                elevation: 5,
                                shadowColor: Colors.black45,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  Consumer<CashierProvider>(
                    builder: (context, value, child) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                        // height: contentHeight, // Always finite
                        width: cashierProvider.isExpanded ? width * 0.8 : 0,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.hardEdge,
                        child: value.isExpanded
                            ? value.loaderBool
                                ? const Center(
                                    child: CircularProgressIndicator(
                                        color: blue2C3F),
                                  )
                                : SingleChildScrollView(
                                    scrollDirection: Axis.vertical,
                                    child: _buildItemsTable(value.todayBillsMap,
                                        value.todayLostAdjustmentMap),
                                  )
                            : null,
                      );
                    },
                  ),
                  SizedBox(
                    height: height / 20,
                  ),
                  Consumer<CashierProvider>(
                      builder: (context58, cashierPro, child) {
                    return cashierPro.cashierSalesReportAmountList.isNotEmpty
                        ? GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisSpacing: 14,
                              crossAxisCount: 3,
                              mainAxisSpacing: 14,
                              mainAxisExtent: 150,
                            ),
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount:
                                cashierPro.cashierSalesReportAmountList.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context55, int index) {
                              if (!cashierPro.isDriverSelected && index == 8) {
                                return const SizedBox.shrink();
                              }

                              // Calculate VAT-inclusive amount for Coupon Book Sale (index 10)
                              double amount = _amountAt(cashierPro, index);
                              final count = _countAt(cashierPro, index);
                              final label = _headLabel(index);
                              final headIconPath = _headImagePath(index);

                              if (index == 10) {
                                return Consumer<CashierProvider>(
                                  builder: (context, cashierProInner, child) {
                                    return InkWell(
                                      onTap: () async {
                                        if (_isTapping) return;
                                        _isTapping = true;

                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (context) => Center(
                                            child: Image.asset(
                                                'assets/loading-ezgif.com-gif-to-webp-converter.webp'),
                                          ),
                                        );

                                        try {
                                          print(
                                              "fromWhere: ${widget.fromWhere}");
                                          DateTime day = cashierProInner
                                              .selectedCashierDateTime;
                                          DateTime startDate = DateTime(
                                              day.year, day.month, day.day);
                                          DateTime endDate = DateTime(
                                              day.year,
                                              day.month,
                                              day.day,
                                              23,
                                              59,
                                              59,
                                              999);
                                          final isRouteSelection =
                                              cashierPro.isRouteReportSelected;
                                          final String targetId =
                                              isRouteSelection
                                                  ? widget.routeNumber
                                                  : cashierProInner
                                                      .searchStaffId;
                                          print(targetId);
                                          print("targetId111111111111");
                                          print("clicked here");

                                          await Future.wait([
                                            cashierProInner
                                                .fetchCouponBookSales(
                                              targetId,
                                              startDate,
                                              endDate,
                                              isRoute: isRouteSelection,
                                            ),
                                            Future.delayed(const Duration(
                                                milliseconds: 500)),
                                          ]);

                                          Navigator.pop(context);
                                          callNext(
                                            const CouponBookSaleForCashier(
                                                fromWhere: 'CASHIER'),
                                            context,
                                          );
                                        } finally {
                                          _isTapping = false;
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 10),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(18),
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.grey.withOpacity(0.2),
                                              spreadRadius: 2,
                                              blurRadius: 13.5,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                          image: const DecorationImage(
                                            image: AssetImage(
                                                "assets/images/bachgroundmain.png"),
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                              decoration: BoxDecoration(
                                                color: whiteEBEB,
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  if (headIconPath.isNotEmpty)
                                                    Image.asset(
                                                      headIconPath,
                                                      scale: 3.8,
                                                      color:
                                                          _headColorAt(index),
                                                    ),
                                                  if (headIconPath.isNotEmpty)
                                                    const SizedBox(width: 5),
                                                  Text_Widget(
                                                    text: label,
                                                    fontSize: width / 80,
                                                    fontweight: wt600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT28,
                                            Row(
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text_Widget(
                                                      text: "$count",
                                                      fontSize: 24,
                                                      fontweight: wt600,
                                                      color:
                                                          _countColorAt(index),
                                                    ),
                                                    Text_Widget(
                                                      text: "Count",
                                                      fontSize: 15,
                                                      fontweight: wt500,
                                                      color: grey5454,
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(width: width / 16),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Text_Widget(
                                                          // text: "${displayAmount.toStringAsFixed(2)} AED",
                                                          text:
                                                              "${cashierProInner.totalCouponBookSaleAmount.toStringAsFixed(4)} AED",
                                                          fontSize: 24,
                                                          fontweight: wt600,
                                                          color: _amountColorAt(
                                                              index),
                                                        ),
                                                      ],
                                                    ),
                                                    Text_Widget(
                                                      text: "Payments",
                                                      fontSize: 15,
                                                      fontweight: wt500,
                                                      color: grey5454,
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(width: width / 16),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text_Widget(
                                                        text:
                                                            "${cashierPro.totalCouponsFromData}",
                                                        fontSize: 24,
                                                        fontweight: wt600,
                                                        color: Colors.green,
                                                      ),
                                                      Text_Widget(
                                                        text: "Total Coupons",
                                                        fontSize: 15,
                                                        fontweight: wt500,
                                                        color: grey5454,
                                                        textOverflow:
                                                            TextOverflow
                                                                .ellipsis,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              }

                              return InkWell(
                                onTap: cashierPro.isRouteReportSelected
                                    ? () async {
                                        if (_isTapping) return;
                                        _isTapping = true;

                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (context) => Center(
                                            child: Image.asset(
                                                'assets/loading-ezgif.com-gif-to-webp-converter.webp'),
                                          ),
                                        );

                                        try {
                                          DateTime day = cashierPro
                                              .selectedCashierDateTime;
                                          DateTime startDate = DateTime(
                                              day.year, day.month, day.day);
                                          DateTime endDate = DateTime(
                                              day.year,
                                              day.month,
                                              day.day,
                                              23,
                                              59,
                                              59,
                                              999);

                                          if (index == 0) {
                                            print(
                                                ' KJRFNJKRNERF ${widget.docId}');
                                            await Future.wait([
                                              cashierPro
                                                  .fetchTotalProductsByRouteFromTotalSales(
                                                      widget.routeNumber,
                                                      widget.regionId),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                TotalSalesAmountForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 1) {
                                            print("khnvknvkjnvkj");
                                            await Future.wait([
                                              cashierPro
                                                  .fetchCustomersByRouteCashReceived(
                                                      widget.routeNumber,
                                                      widget.regionId,
                                                      startDate,
                                                      endDate),
                                              cashierPro
                                                  .fetchCouponReceivedByRoute(
                                                      widget.routeNumber,
                                                      widget.regionId,
                                                      startDate,
                                                      endDate),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                TotalReceivedAmountForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 2) {
                                            print("khnvknvkjnvkj2");
                                            print(widget.routeNumber);
                                            print(widget.regionId);
                                            await Future.wait([
                                              cashierPro.fetchCustomersByRoute(
                                                widget.routeNumber,
                                                'CASH',
                                                widget.regionId,
                                              ),
                                              cashierPro
                                                  .fetchCouponReceivedByRoute(
                                                      widget.routeNumber,
                                                      widget.regionId,
                                                      startDate,
                                                      endDate),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                SalesByCashForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 3) {
                                            print("this card called");
                                            await Future.wait([
                                              cashierPro.fetchCustomersByRoute(
                                                widget.routeNumber,
                                                'CARD',
                                                widget.regionId,
                                              ),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                SalesByCardForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 4) {
                                            print("jnfkjrnenferf");
                                            await Future.wait([
                                              cashierPro.fetchCustomersByRoute(
                                                widget.routeNumber,
                                                'CREDIT',
                                                widget.regionId,
                                              ),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                CorporateCustomersForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 5) {
                                            print("khnvknvkjnvkj5555");
                                            await Future.wait([
                                              cashierPro
                                                  .fetchCustomersByRouteCredit(
                                                      widget.routeNumber,
                                                      widget.regionId,
                                                      startDate,
                                                      endDate),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                SalesByCreditCutomersForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 7) {
                                            print("DKEMKLMLRF");
                                            await Future.wait([
                                              cashierPro.fetchCustomersByRoute(
                                                  widget.routeNumber,
                                                  'LOST',
                                                  widget.regionId),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                BottleLossForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 6) {
                                            print("DEMKFLMRFLRFASASASASASA");
                                            print("111111111111111111111");

                                            final startOfDay = DateTime(
                                                cashierPro
                                                    .cashierModeOfsaleDateFilterTime
                                                    .year,
                                                cashierPro
                                                    .cashierModeOfsaleDateFilterTime
                                                    .month,
                                                cashierPro
                                                    .cashierModeOfsaleDateFilterTime
                                                    .day);
                                            final endOfDay = startOfDay
                                                .add(const Duration(days: 1));

                                            await Future.wait([
                                              cashierPro
                                                  .fetchCouponReportsForRoutes(
                                                widget.routeNumber,
                                                widget.regionId,
                                                startOfDay,
                                                endOfDay,
                                              ),
                                              cashierPro
                                                  .fetchCouponReceivedDataRoute(
                                                routeNumber: widget.routeNumber,
                                                regionId: widget.regionId,
                                                startOfDay: startOfDay,
                                                endOfDay: endOfDay,
                                              ),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            cashierPro.resetDateFiltertext();
                                            Navigator.pop(context);
                                            callNext(
                                                CouponSaleForCashier(
                                                  fromWhere: 'CASHIER',
                                                  routeSelected: true,
                                                ),
                                                context);
                                          } else if (index == 8) {
                                            print("FLKMKLREMLF ");
                                            await Future.wait([
                                              cashierPro
                                                  .fetchShortageOrExcessByRoute(
                                                widget.routeNumber,
                                                widget.regionId,
                                                'Shortage',
                                                selectedDate: cashierPro
                                                    .selectedCashierDateTime,
                                              ),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                shortageExcess(
                                                    fromWhere: 'CASHIER',
                                                    dataType: 'Shortage'),
                                                context);
                                          } else if (index == 9) {
                                            print("N KFKJERFNERFN  ");
                                            await Future.wait([
                                              cashierPro
                                                  .fetchDepositReturnsByRoute(
                                                      widget.routeNumber,
                                                      widget.regionId,
                                                      ''),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                DepositReturn(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 10) {
                                            print(widget.fromWhere);
                                            final isRouteSelection =
                                                widget.fromWhere == 'ROUTE';
                                            final String targetId =
                                                isRouteSelection
                                                    ? (() {
                                                        final dynamic
                                                            routeValue =
                                                            cashierPro
                                                                .searchStaffId;
                                                        if (routeValue
                                                                is List &&
                                                            routeValue
                                                                .isNotEmpty) {
                                                          return routeValue
                                                              .first
                                                              .toString();
                                                        }
                                                        return routeValue
                                                            .toString();
                                                      })()
                                                    : cashierPro.searchStaffId;
                                            print("clicked here");

                                            await Future.wait([
                                              cashierPro.fetchCouponBookSales(
                                                cashierPro.searchStaffId,
                                                startDate,
                                                endDate,
                                                isRoute: cashierPro
                                                    .isRouteReportSelected,
                                              ),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                const CouponBookSaleForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 11) {
                                            // ★ NEW BLOCK
                                            print(
                                                "Online Payments clicked here");
                                            await Future.wait([
                                              cashierPro.fetchCustomersByRoute(
                                                widget.routeNumber,
                                                'ONLINE',
                                                widget.regionId,
                                              ),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                              SalesByOnlineForCashier(
                                                  fromWhere: 'CASHIER'),
                                              context,
                                            );
                                          }
                                        } finally {
                                          _isTapping = false;
                                        }
                                      }
                                    : () async {
                                        if (_isTapping) return;
                                        _isTapping = true;

                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (context) => Center(
                                            child: Image.asset(
                                                'assets/loading-ezgif.com-gif-to-webp-converter.webp'),
                                          ),
                                        );

                                        try {
                                          DateTime day = cashierPro
                                              .selectedCashierDateTime;
                                          DateTime startDate = DateTime(
                                              day.year, day.month, day.day);
                                          DateTime endDate = DateTime(
                                              day.year,
                                              day.month,
                                              day.day,
                                              23,
                                              59,
                                              59,
                                              999);

                                          if (index == 0) {
                                            print(
                                                ' First index clicked ........ ');
                                            await Future.wait([
                                              cashierPro
                                                  .fetchTotalProductsFromTotalSales(
                                                      cashierPro.searchStaffId),

                                              ///string changed
                                              // cashierPro.fetchSeOrRouteSalesReport(cashierPro.searchStaffId,startDate,endDate),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                TotalSalesAmountForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 1) {
                                            print("khnvknvkjnvkj");
                                            await Future.wait([
                                              ///string changed

                                              cashierPro
                                                  .fetchCustomersByCashReceived(
                                                      cashierPro.searchStaffId,
                                                      startDate,
                                                      endDate),

                                              cashierPro
                                                  .fetchCouponReceivedByStaff(
                                                      cashierPro.searchStaffId,
                                                      startDate,
                                                      endDate),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                TotalReceivedAmountForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 2) {
                                            print("khnvknvkjnvkj2");
                                            await Future.wait([
                                              cashierPro
                                                  .fetchCustomersByPaymentType(
                                                      cashierPro.searchStaffId,
                                                      'CASH'),
                                              cashierPro
                                                  .fetchCouponReceivedByStaff(
                                                      cashierPro.searchStaffId,
                                                      startDate,
                                                      endDate),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                SalesByCashForCashier(
                                                  fromWhere: 'CASHIER',
                                                  item: widget.searchedModel,
                                                ),
                                                context);
                                          } else if (index == 3) {
                                            print("this card called1111111");
                                            await Future.wait([
                                              cashierPro
                                                  .fetchCustomersByPaymentType(
                                                      cashierPro.searchStaffId,
                                                      'CARD'),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                SalesByCardForCashier(
                                                  fromWhere: 'CASHIER',
                                                  item: widget.searchedModel,
                                                ),
                                                context);
                                          } else if (index == 4) {
                                            print("jnfkjrnenferf");
                                            await Future.wait([
                                              cashierPro
                                                  .fetchCustomersByPaymentType(
                                                      cashierPro.searchStaffId,
                                                      'CREDIT'),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                CorporateCustomersForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 5) {
                                            print("khnvknvkjnvkj5555");
                                            await Future.wait([
                                              cashierPro.fetchCustomersCredit(
                                                  cashierPro.searchStaffId,
                                                  startDate,
                                                  endDate),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                SalesByCreditCutomersForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 6) {
                                            print("DEMKFLMRFLRF");
                                            DateTime selectedDate = cashierPro
                                                .selectedCashierDateTime;

                                            DateTime startOfDay = DateTime(
                                              selectedDate.year,
                                              selectedDate.month,
                                              selectedDate.day,
                                            );

                                            DateTime endOfDay = startOfDay
                                                .add(const Duration(days: 1));

                                            await Future.wait([
                                              cashierPro
                                                  .fetchCouponReportsByRoute(
                                                      widget.routeNumber,
                                                      startOfDay,
                                                      endOfDay,
                                                      cashierPro.searchStaffId),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            cashierPro.resetDateFiltertext();
                                            Navigator.pop(context);
                                            callNext(
                                                CouponSaleForCashier(
                                                  fromWhere: 'CASHIER',
                                                ),
                                                context);
                                          } else if (index == 7) {
                                            print("DKEMKLMLRF");
                                            await Future.wait([
                                              ///string changed
                                              cashierPro
                                                  .fetchCustomersByPaymentType(
                                                      cashierPro.searchStaffId,
                                                      'LOST'),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                BottleLossForCashier(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 8) {
                                            print("FLKMKLREMLF ");

                                            await Future.wait([
                                              ///string changed
                                              cashierPro.fetchShortageOrExcess(
                                                cashierPro.searchStaffId,
                                                'Shortage',
                                                selectedDate: cashierPro
                                                    .selectedCashierDateTime,
                                              ),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                shortageExcess(
                                                    fromWhere: 'CASHIER',
                                                    dataType: 'Shortage'),
                                                context);
                                          } else if (index == 9) {
                                            print("N KFKJERFNERFN  ");
                                            await Future.wait([
                                              ///string changed
                                              cashierPro.fetchDepositReturns(
                                                  cashierPro.searchStaffId, ''),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                                DepositReturn(
                                                    fromWhere: 'CASHIER'),
                                                context);
                                          } else if (index == 10) {
                                            final isRouteSelection =
                                                widget.fromWhere == 'ROUTE';
                                            final String targetId =
                                                isRouteSelection
                                                    ? (() {
                                                        final dynamic
                                                            routeValue =
                                                            cashierPro
                                                                .searchStaffId;
                                                        if (routeValue
                                                                is List &&
                                                            routeValue
                                                                .isNotEmpty) {
                                                          return routeValue
                                                              .first
                                                              .toString();
                                                        }
                                                        return routeValue
                                                            .toString();
                                                      })()
                                                    : cashierPro.searchStaffId;
                                            print("clicked here");

                                            await Future.wait([
                                              ///string changed
                                              cashierPro.fetchCouponBookSales(
                                                cashierPro.searchStaffId,
                                                startDate,
                                                endDate,
                                                isRoute: false,
                                              ),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                              const CouponBookSaleForCashier(
                                                  fromWhere: 'CASHIER'),
                                              context,
                                            );
                                          } else if (index == 11) {
                                            // ★ NEW BLOCK
                                            print(
                                                "Online Payments clicked here");
                                            await Future.wait([
                                              cashierPro
                                                  .fetchCustomersByPaymentType(
                                                      cashierPro.searchStaffId,
                                                      'ONLINE'),
                                              Future.delayed(const Duration(
                                                  milliseconds: 500)),
                                            ]);
                                            Navigator.pop(context);
                                            callNext(
                                              SalesByOnlineForCashier(
                                                  fromWhere: 'CASHIER'),
                                              context,
                                            );
                                          }
                                        } finally {
                                          _isTapping = false;
                                        }
                                      },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(18),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.2),
                                        spreadRadius: 2,
                                        blurRadius: 13.5,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                    image: const DecorationImage(
                                      image: AssetImage(
                                          "assets/images/bachgroundmain.png"),
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  child: index == 0 || index == 1
                                      ? Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text_Widget(
                                              text:
                                                  "${amount.toStringAsFixed(4)} AED",
                                              fontSize: 32,
                                              fontweight: wt800,
                                              color: index == 0
                                                  ? blue3F9D
                                                  : greenC346,
                                            ),
                                            sizedBoxHT8,
                                            Text_Widget(
                                              text: _gridLabel(index),
                                              fontSize: 15,
                                              fontweight: wt500,
                                              color: index == 2
                                                  ? Colors.red
                                                  : Colors.black,
                                            ),
                                          ],
                                        )
                                      : Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 5),
                                              decoration: BoxDecoration(
                                                color: whiteEBEB,
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  if (headIconPath.isNotEmpty)
                                                    Image.asset(
                                                      headIconPath,
                                                      scale: 3.8,
                                                      color:
                                                          _headColorAt(index),
                                                    ),
                                                  if (headIconPath.isNotEmpty)
                                                    const SizedBox(width: 5),
                                                  Text_Widget(
                                                    text: label,
                                                    fontSize: width / 80,
                                                    fontweight: wt600,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxHT28,
                                            Row(
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text_Widget(
                                                      text: "$count",
                                                      fontSize: 24,
                                                      fontweight: wt600,
                                                      color:
                                                          _countColorAt(index),
                                                    ),
                                                    Text_Widget(
                                                      text: "Count",
                                                      fontSize: 15,
                                                      fontweight: wt500,
                                                      color: grey5454,
                                                    ),
                                                  ],
                                                ),
                                                label == "Sales By Coupon"
                                                    ? const SizedBox.shrink()
                                                    : SizedBox(
                                                        width: width / 20),
                                                label == "Sales By Coupon"
                                                    ? const SizedBox.shrink()
                                                    : Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            FittedBox(
                                                              fit: BoxFit
                                                                  .scaleDown,
                                                              alignment: Alignment
                                                                  .centerLeft,
                                                              child:
                                                                  Text_Widget(
                                                                text:
                                                                    "${amount.toStringAsFixed(4)} AED",
                                                                fontSize: 24,
                                                                fontweight:
                                                                    wt600,
                                                                color:
                                                                    _amountColorAt(
                                                                        index),
                                                              ),
                                                            ),
                                                            Text_Widget(
                                                              text: "Payments",
                                                              fontSize: 15,
                                                              fontweight: wt500,
                                                              color: grey5454,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                if (label ==
                                                    "Deposit Returned") ...[
                                                  SizedBox(width: width / 20),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        FittedBox(
                                                          fit: BoxFit.scaleDown,
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          child: Text_Widget(
                                                            text: cashierPro
                                                                .totalDepositReturnBottles
                                                                .toStringAsFixed(
                                                                    2),
                                                            fontSize: 24,
                                                            fontweight: wt600,
                                                            color: Colors.blue,
                                                          ),
                                                        ),
                                                        Text_Widget(
                                                          text: "Total Amount",
                                                          fontSize: 15,
                                                          fontweight: wt500,
                                                          color: grey5454,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ],
                                            ),
                                          ],
                                        ),
                                ),
                              );
                            },
                          )
                        : const CircularProgressIndicator(
                            color: blue2C3F,
                          );
                  }),
                  SizedBox(
                    height: height / 20,
                  ),
                  cashierProvider.isRouteReportSelected
                      ? Consumer<CashierProvider>(
                          builder: (context25, cashierPro, child) {
                            return Visibility(
                              visible: cashierPro.isRouteReportSelected,
                              child: Container(
                                width: width * 0.25,
                                padding: const EdgeInsets.all(20),
                                margin: const EdgeInsets.only(right: 20),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.blue[200]!),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 8,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Settlement Summary',
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.blue[800],
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      _buildSettlementRow(
                                        'Total Receivable',
                                        '${cashierPro.settlementReceivableAmount.toStringAsFixed(2)} AED',
                                        Colors.blue[700]!,
                                      ),
                                      const Divider(height: 24),

                                      _buildSettlementRow(
                                        'Round Off',
                                        '${cashierPro.settlementRoundOffAmount.toStringAsFixed(2)} AED',
                                        Colors.purple[700]!,
                                      ),
                                      const Divider(height: 24),
                                      _buildSettlementRow(
                                        'Received',
                                        '${cashierPro.settlementCashReceived.toStringAsFixed(2)} AED',
                                        Colors.green[700]!,
                                      ),
                                      const Divider(height: 24),
                                      _buildSettlementRow(
                                        'Credit',
                                        '${cashierPro.settlementCredit.toStringAsFixed(2)} AED',
                                        Colors.orange[700]!,
                                      ),
                                      const Divider(height: 24),
                                      _buildSettlementRow(
                                        'Excess Amount',
                                        '${cashierPro.settlementExcessAmount.toStringAsFixed(2)} AED',
                                        Colors.red[700]!,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        )
                      : const SizedBox(),
                  SizedBox(
                    height: height / 40,
                  ),
                  const Divider(
                    color: greyB2B2,
                  ),
                  SizedBox(
                    height: height / 40,
                  ),
                  Consumer<CashierProvider>(
                      builder: (context32, cashierPro, child) {
                    return Visibility(
                      visible: widget.fromWhere != 'BRANCH_MANAGER' &&
                          !cashierPro.isRouteReportSelected,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Credit Details",
                                  fontSize: 16,
                                  fontweight: wt500,
                                  color: black5454,
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  margin: const EdgeInsets.only(bottom: 8),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 8),
                                  width: 570,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(11),
                                    color: whiteFFFF,
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(
                                            0x1A000000), // Shadow color with 10% opacity (0x1A)
                                        offset: Offset(0,
                                            1), // 0px horizontal, 1px vertical offset
                                        blurRadius: 20, // 20px blur radius
                                        spreadRadius: 0, // 0px spread radius
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 15),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Consumer<CashierProvider>(
                                                    builder: (context32,
                                                        cashierPro, child) {
                                                  return SizedBox(
                                                    width: width / 8,
                                                    child: Text_Widget(
                                                      text: cashierPro
                                                          .searchStaffType,
                                                      fontSize: width / 110,
                                                      fontweight: wt500,
                                                      color: black1111,
                                                    ),
                                                  );
                                                }),
                                                Consumer<CashierProvider>(
                                                    builder: (context32,
                                                        cashierPro, child) {
                                                  return SizedBox(
                                                    width: width / 8,
                                                    child: Text_Widget(
                                                      text: cashierPro
                                                          .searchStaffName,
                                                      fontSize: width / 100,
                                                      fontweight: wt500,
                                                      color: black1111,
                                                    ),
                                                  );
                                                }),
                                              ],
                                            ),
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                  text: "Credit Due",
                                                  fontSize: width / 100,
                                                  fontweight: wt500,
                                                  color: grey5454,
                                                ),
                                                Consumer<CashierProvider>(
                                                    builder: (context32,
                                                        cashierPro, child) {
                                                  return Text_Widget(
                                                    text:
                                                        "${cashierPro.searchStaffCreditLimit} AED",
                                                    fontSize: width / 100,
                                                    fontweight: wt500,
                                                    color: grey5454,
                                                  );
                                                }),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(right: 15),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              width: width / 8,
                                              decoration: const BoxDecoration(
                                                color: whiteFFFF,
                                                border: Border(
                                                  bottom: BorderSide(
                                                    color: blue0DED,
                                                  ),
                                                ),
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text_Widget(
                                                    text: "Credit Amount",
                                                    fontSize: width / 100,
                                                    fontweight: wt500,
                                                    color: grey5454,
                                                  ),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Consumer<CashierProvider>(
                                                          builder: (context32,
                                                              cashierPro,
                                                              child) {
                                                        return RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text:
                                                                    "${cashierPro.totalCreditAmountForStaff.abs().toStringAsFixed(2)} AED",
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  fontSize:
                                                                      width /
                                                                          80,
                                                                  color:
                                                                      grey9B9B,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      }),
                                                      Consumer<CashierProvider>(
                                                          builder: (context56,
                                                              cashierPro,
                                                              child) {
                                                        return InkWell(
                                                            onTap: () async {
                                                              cashierPro
                                                                  .clearEditCt();
                                                              bool
                                                                  creditRequest =
                                                                  await cashierPro
                                                                      .creditLimitRequestSentOrNot(
                                                                          cashierPro
                                                                              .searchStaffId);
                                                              if (!creditRequest) {
                                                                showDialog(
                                                                  context:
                                                                      context,
                                                                  builder:
                                                                      (context) =>
                                                                          AlertDialog(
                                                                    contentPadding: const EdgeInsets
                                                                        .symmetric(
                                                                        horizontal:
                                                                            15),
                                                                    backgroundColor:
                                                                        whiteFFFF,
                                                                    titlePadding:
                                                                        const EdgeInsets
                                                                            .all(
                                                                            0),
                                                                    title:
                                                                        Container(
                                                                      padding: const EdgeInsets
                                                                          .symmetric(
                                                                          vertical:
                                                                              12),
                                                                      decoration:
                                                                          const BoxDecoration(
                                                                        borderRadius:
                                                                            BorderRadius.only(
                                                                          bottomRight:
                                                                              Radius.circular(10),
                                                                          bottomLeft:
                                                                              Radius.circular(10),
                                                                          topRight:
                                                                              Radius.circular(22),
                                                                          topLeft:
                                                                              Radius.circular(22),
                                                                        ),
                                                                        color:
                                                                            whiteFFFF,
                                                                        boxShadow: [
                                                                          BoxShadow(
                                                                            color:
                                                                                Color(0x0D000000), // Shadow color with 5% opacity (#0000000D)
                                                                            offset:
                                                                                Offset(0, 4), // 0px horizontal and 4px vertical offset
                                                                            blurRadius:
                                                                                4, // 4px blur radius
                                                                            spreadRadius:
                                                                                0, // 0px spread radius (no spread)
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      child:
                                                                          Text_Widget(
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                        text:
                                                                            "Edit Credit Limit",
                                                                        fontSize:
                                                                            16,
                                                                        fontweight:
                                                                            wt500,
                                                                        color:
                                                                            black1111,
                                                                      ),
                                                                    ),
                                                                    content:
                                                                        SizedBox(
                                                                      width:
                                                                          width /
                                                                              5,
                                                                      child:
                                                                          Column(
                                                                        mainAxisSize:
                                                                            MainAxisSize.min,
                                                                        children: [
                                                                          const SizedBox(
                                                                            height:
                                                                                30,
                                                                          ),
                                                                          Padding(
                                                                            padding:
                                                                                const EdgeInsets.symmetric(horizontal: 15),
                                                                            child:
                                                                                Column(
                                                                              children: [
                                                                                const SizedBox(
                                                                                  height: 20,
                                                                                ),
                                                                                Container(
                                                                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                                                                  height: 75,
                                                                                  decoration: BoxDecoration(color: whiteFFFF, borderRadius: BorderRadius.circular(9), border: Border.all(color: black1111)),
                                                                                  child: Consumer<CashierProvider>(builder: (context34, cashierPro, child) {
                                                                                    return TextFormField(
                                                                                      controller: cashierPro.editCreditLimitCt,
                                                                                      decoration: InputDecoration(
                                                                                        border: InputBorder.none,
                                                                                        labelText: "Credit Limit",
                                                                                        labelStyle: GoogleFonts.poppins(
                                                                                          fontSize: 14,
                                                                                          color: grey5454,
                                                                                          fontWeight: FontWeight.w400,
                                                                                        ),
                                                                                      ),
                                                                                    );
                                                                                  }),
                                                                                ),
                                                                                const SizedBox(
                                                                                  height: 30,
                                                                                ),
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                    actions: [
                                                                      InkWell(
                                                                        onTap:
                                                                            () {
                                                                          back(
                                                                              context);
                                                                        },
                                                                        child:
                                                                            Container(
                                                                          width:
                                                                              width / 10,
                                                                          padding: const EdgeInsets
                                                                              .symmetric(
                                                                              vertical: 12),
                                                                          decoration: BoxDecoration(
                                                                              borderRadius: BorderRadius.circular(42),
                                                                              color: whiteFFFF,
                                                                              border: Border.all(color: black1111)),
                                                                          child:
                                                                              Text_Widget(
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            text:
                                                                                "Cancel",
                                                                            fontSize:
                                                                                16,
                                                                            fontweight:
                                                                                wt500,
                                                                            color:
                                                                                black1111,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Consumer<CashierProvider>(builder: (context25,
                                                                          cashierPro,
                                                                          child) {
                                                                        return InkWell(
                                                                          onTap:
                                                                              () {
                                                                            if (cashierPro.editCreditLimitCt.text.isNotEmpty) {
                                                                              finish(context);
                                                                              cashierPro.editCreditLimit(widget.searchedModel);
                                                                            } else {
                                                                              showSnackbar(context, "Please enter amount");
                                                                            }
                                                                          },
                                                                          child:
                                                                              Container(
                                                                            width:
                                                                                width / 10,
                                                                            padding:
                                                                                const EdgeInsets.symmetric(vertical: 12),
                                                                            decoration:
                                                                                BoxDecoration(
                                                                              borderRadius: BorderRadius.circular(42),
                                                                              color: blue2C3F,
                                                                            ),
                                                                            child:
                                                                                Text_Widget(
                                                                              textAlign: TextAlign.center,
                                                                              text: "Submit",
                                                                              fontSize: 16,
                                                                              fontweight: wt500,
                                                                              color: whiteFFFF,
                                                                            ),
                                                                          ),
                                                                        );
                                                                      }),
                                                                    ],
                                                                  ),
                                                                );
                                                              } else {
                                                                showSnackbar(
                                                                    context,
                                                                    "Request already sent");
                                                              }
                                                            },
                                                            child: Image.asset(
                                                              "assets/web/icons/streamline_credit-card-2.png",
                                                              scale: 2,
                                                            ));
                                                      })
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Consumer<CashierProvider>(
                                            builder:
                                                (context, cashierPro, child) {
                                              if (cashierPro.excessAmountSub <=
                                                  0) return const SizedBox();

                                              return Expanded(
                                                child: Container(
                                                  margin: const EdgeInsets.only(
                                                      right: 16),
                                                  padding: const EdgeInsets
                                                      .symmetric(vertical: 15),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            9),
                                                    color:
                                                        const Color(0xFFFFE5E5),
                                                    border: Border.all(
                                                        color: Colors.red),
                                                  ),
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        "Excess Amount",
                                                        style: TextStyle(
                                                            fontSize: 16,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color: Colors.red),
                                                      ),
                                                      RichText(
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text:
                                                                  "${cashierPro.excessAmountSub.toStringAsFixed(2)} AED",
                                                              style: GoogleFonts
                                                                  .poppins(
                                                                fontSize: 20,
                                                                color:
                                                                    Colors.red,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                          Visibility(
                                            visible: widget.fromWhere !=
                                                'BRANCH_MANAGER',
                                            child: InkWell(
                                              onTap: () {
                                                print("ddddddddddddddddd");
                                                if (widget.fromWhere ==
                                                    'ROUTE') {
                                                  final cashierProvider =
                                                      Provider.of<
                                                              CashierProvider>(
                                                          context,
                                                          listen: false);

                                                  SearchSalesmanDetailsModel?
                                                      selectedSalesman;

                                                  try {
                                                    selectedSalesman = cashierProvider
                                                        .searchedSalesMansList
                                                        .firstWhere((element) =>
                                                            element.isSelected);
                                                  } catch (e) {
                                                    selectedSalesman = null;
                                                  }

                                                  final staffIdToUse =
                                                      selectedSalesman != null
                                                          ? selectedSalesman
                                                              .staffId
                                                          : widget.docId;
                                                  final staffNameToUse =
                                                      selectedSalesman != null
                                                          ? selectedSalesman
                                                              .staffName
                                                          : widget.staffName;
                                                  final staffJobRolee =
                                                      selectedSalesman != null
                                                          ? selectedSalesman
                                                              .staffJobRole
                                                          : widget.staffJobRole;
                                                  print(
                                                      "Selected Staff ID (ROUTE): $staffIdToUse");
                                                  print(
                                                      "Selected Staff Name : $staffNameToUse");
                                                  cashierProvider
                                                      .creditSearchController
                                                      .clear();
                                                  cashierProvider
                                                      .filterStartDate = null;
                                                  cashierProvider
                                                      .filterEndDate = null;
                                                  callNext(
                                                      CreditSettlementScreen(
                                                        staffId: staffIdToUse,
                                                        route:
                                                            widget.routeNumber,
                                                        staffName:
                                                            staffNameToUse,
                                                        staffJobRole:
                                                            staffJobRolee,
                                                        routeList:
                                                            widget.routeList,
                                                        isSelectedStaff: true,
                                                        fromWhere: 'DASHBOARD',
                                                        autoOpenDialog: true,
                                                      ),
                                                      context);
                                                } else if (widget.fromWhere ==
                                                    'SALES_EXECUTIVE') {
                                                  final cashierProvider =
                                                      Provider.of<
                                                              CashierProvider>(
                                                          context,
                                                          listen: false);
                                                  cashierProvider
                                                      .creditSearchController
                                                      .clear();
                                                  cashierProvider
                                                      .filterStartDate = null;
                                                  cashierProvider
                                                      .filterEndDate = null;
                                                  callNext(
                                                      CreditSettlementScreen(
                                                        staffId: widget.docId,
                                                        route:
                                                            widget.routeNumber,
                                                        staffName:
                                                            widget.staffName,
                                                        staffJobRole:
                                                            widget.staffJobRole,
                                                        routeList:
                                                            widget.routeList,
                                                        isSelectedStaff: true,
                                                        fromWhere: 'DASHBOARD',
                                                        autoOpenDialog: true,
                                                      ),
                                                      context);
                                                }
                                              },
                                              child: Container(
                                                  height: 40,
                                                  width: 185,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              9),
                                                      image: const DecorationImage(
                                                          image: AssetImage(
                                                              "assets/web/images/settlebg.png"),
                                                          fit: BoxFit.cover)),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      const Icon(
                                                        Icons.credit_card,
                                                        color: whiteFFFF,
                                                        size: 15,
                                                      ),
                                                      const SizedBox(
                                                        width: 5,
                                                      ),
                                                      Text(
                                                        "Credit Settlement",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 14,
                                                          color: whiteFFFF,
                                                        ),
                                                      ),
                                                    ],
                                                  )),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 65,
                          ),
                          Consumer<CashierProvider>(
                              builder: (context32, cashierPro, child) {
                            return !cashierPro.isCashSettled
                                ? Expanded(
                                    child: Column(
                                      children: [
                                        // Row(
                                        //   children: [
                                        //     Expanded(
                                        //       child: Container(
                                        //         // width: 546,
                                        //         padding:
                                        //             const EdgeInsets.symmetric(
                                        //                 vertical: 10),
                                        //         decoration: BoxDecoration(
                                        //             borderRadius:
                                        //                 BorderRadius.circular(
                                        //                     9),
                                        //             color: blue008E),
                                        //         child: Column(
                                        //           mainAxisAlignment:
                                        //               MainAxisAlignment.center,
                                        //           children: [
                                        //             Text_Widget(
                                        //               text: "Receivable Amount",
                                        //               fontSize: 16,
                                        //               fontweight: wt600,
                                        //               color: whiteFFFF,
                                        //             ),
                                        //             const SizedBox(
                                        //               height: 5,
                                        //             ),
                                        //             Consumer<CashierProvider>(
                                        //                 builder: (context25,
                                        //                     cashierPro, child) {
                                        //               return Text_Widget(
                                        //                 // text: "${((cashierPro.totalSalesByCashAmount + cashierPro.couponReceivedCash + cashierPro.shortageAmount) - cashierPro.depositReturnedAmount.abs()).toStringAsFixed(2)} AED",
                                        //                 text:
                                        //                     "${((cashierPro.totalSalesByCashAmount + cashierPro.couponReceivedCash + cashierPro.shortageAmount) - cashierPro.depositReturnedAmount.abs() - cashierPro.cashExcessTransferAmount + cashierPro.cardExcessTransferAmount).toStringAsFixed(2)} AED",
                                        //                 fontSize: 20,
                                        //                 fontweight: wt600,
                                        //                 color: whiteFFFF,
                                        //               );
                                        //               // return Text_Widget(
                                        //               //   text: "${(cashierPro.totalSalesByCashAmount + cashierPro.excessAmount) - (cashierPro.depositReturnedAmount.abs() + cashierPro.shortageAmount)
                                        //               //   } AED",
                                        //               //   fontSize: 20,
                                        //               //   fontweight: wt600,
                                        //               //   color: whiteFFFF,
                                        //               // );
                                        //             }),
                                        //           ],
                                        //         ),
                                        //       ),
                                        //     ),
                                        //   ],
                                        // ),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 10),
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            9),
                                                    color: blue008E),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text_Widget(
                                                      text: "Receivable Amount",
                                                      fontSize: 16,
                                                      fontweight: wt600,
                                                      color: whiteFFFF,
                                                    ),
                                                    const SizedBox(
                                                      height: 5,
                                                    ),
                                                    Consumer<CashierProvider>(
                                                        builder: (context25,
                                                            cashierPro, child) {
                                                      return Text_Widget(
                                                        text:
                                                            "${((cashierPro.totalSalesByCashAmount + cashierPro.couponReceivedCash + cashierPro.shortageAmount) - cashierPro.depositReturnedAmount.abs() - cashierPro.cashExcessTransferAmount + cashierPro.cardExcessTransferAmount).toStringAsFixed(2)} AED",
                                                        fontSize: 20,
                                                        fontweight: wt600,
                                                        color: whiteFFFF,
                                                      );
                                                    }),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 16),
                                            Expanded(
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 10),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(9),
                                                  color: whiteFFFF,
                                                  boxShadow: const [
                                                    BoxShadow(
                                                      color: Color(0x21000000),
                                                      offset: Offset(0, 0),
                                                      blurRadius: 5,
                                                      spreadRadius: 0,
                                                    ),
                                                  ],
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text_Widget(
                                                      text: "Round Off",
                                                      fontSize: 16,
                                                      fontweight: wt500,
                                                      color: grey5454,
                                                    ),
                                                    Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .baseline,
                                                      textBaseline: TextBaseline
                                                          .alphabetic,
                                                      children: [
                                                        Flexible(
                                                          child: Consumer<
                                                              CashierProvider>(
                                                            builder:
                                                                (contextRound,
                                                                    cashierPro,
                                                                    child) {
                                                              return SizedBox(
                                                                width: 125,
                                                                child:
                                                                    TextFormField(
                                                                  controller:
                                                                      cashierPro
                                                                          .roundOffCt,
                                                                  style: GoogleFonts
                                                                      .poppins(
                                                                    fontSize:
                                                                        20,
                                                                    color:
                                                                        black1111,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                  ),
                                                                  keyboardType: const TextInputType
                                                                      .numberWithOptions(
                                                                      decimal:
                                                                          true),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  decoration:
                                                                      InputDecoration(
                                                                    isDense:
                                                                        true,
                                                                    contentPadding:
                                                                        EdgeInsets
                                                                            .zero,
                                                                    border:
                                                                        InputBorder
                                                                            .none,
                                                                    hintText:
                                                                        "Round Off",
                                                                    hintStyle:
                                                                        GoogleFonts
                                                                            .poppins(
                                                                      fontSize:
                                                                          14,
                                                                      color: grey5454
                                                                          .withOpacity(
                                                                              0.5),
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                    suffixText:
                                                                        " | ",
                                                                    suffixStyle:
                                                                        GoogleFonts
                                                                            .poppins(
                                                                      fontSize:
                                                                          20,
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                    ),
                                                                  ),
                                                                      onChanged:
                                                                          (text) {

                                                                        cashierPro.calculateDailySettlementPendingAmount(
                                                                            cashierPro.receiveAmountCt.text);

                                                                        if (cashierPro
                                                                            .receiveAmountCt
                                                                            .text
                                                                            .isNotEmpty) {
                                                                          cashierPro.calculateExcessAmount(cashierPro
                                                                              .receiveAmountCt
                                                                              .text);
                                                                        }
                                                                        cashierPro
                                                                            .notifyListeners();
                                                                      },
                                                                ),
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                        Text(
                                                          "AED",
                                                          style: GoogleFonts
                                                              .poppins(
                                                            fontSize: 13,
                                                            color: grey5454,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: height / 40,
                                        ),
                                        Visibility(
                                          visible: widget.fromWhere !=
                                              'BRANCH_MANAGER',
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 15),
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(9),
                                                        color: whiteFFFF,
                                                        boxShadow: const [
                                                          BoxShadow(
                                                            color: Color(
                                                                0x21000000), // Shadow color with 12.5% opacity (#00000021)
                                                            offset: Offset(0,
                                                                0), // 0px horizontal and 0px vertical offset
                                                            blurRadius:
                                                                5, // 5px blur radius
                                                            spreadRadius:
                                                                0, // 0px spread radius (no spread)
                                                          ),
                                                        ],
                                                      ),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          Text_Widget(
                                                            text:
                                                                "Receiving Amount",
                                                            fontSize: 16,
                                                            fontweight: wt500,
                                                            color: grey5454,
                                                          ),
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .baseline,
                                                            textBaseline:
                                                                TextBaseline
                                                                    .alphabetic,
                                                            children: [
                                                              Flexible(
                                                                child: Consumer<
                                                                        CashierProvider>(
                                                                    builder: (context58,
                                                                        cashierPro,
                                                                        child) {
                                                                  return SizedBox(
                                                                      width:
                                                                          125, // Adjust width as needed
                                                                      // child: TextFormField(
                                                                      //     enabled: cashierPro.totalSalesByCashAmount > 0,
                                                                      //     controller: cashierPro.receiveAmountCt,
                                                                      //     // keyboardType: const TextInputType.numberWithOptions(decimal: true,),
                                                                      //     style: GoogleFonts.poppins(
                                                                      //       fontSize:
                                                                      //           20,
                                                                      //       color:
                                                                      //           black1111,
                                                                      //       fontWeight:
                                                                      //           FontWeight.w600,
                                                                      //     ),
                                                                      //     keyboardType: TextInputType.phone,
                                                                      //     inputFormatters: [
                                                                      //       // FilteringTextInputFormatter.digitsOnly,
                                                                      //       LengthLimitingTextInputFormatter(
                                                                      //           7),
                                                                      //     ],
                                                                      //     decoration: InputDecoration(
                                                                      //       isDense:
                                                                      //           true,
                                                                      //       contentPadding:
                                                                      //           EdgeInsets.zero,
                                                                      //       border:
                                                                      //           InputBorder.none,
                                                                      //       hintText: cashierPro.totalSalesByCashAmount == 0
                                                                      //           ? "No cash to receive"
                                                                      //           : "Enter amount",
                                                                      //       hintStyle:
                                                                      //           GoogleFonts.poppins(
                                                                      //         fontSize:
                                                                      //             14,
                                                                      //         color: cashierPro.totalSalesByCashAmount == 0
                                                                      //             ? grey5454.withOpacity(0.5)
                                                                      //             : black1111,
                                                                      //         fontWeight:
                                                                      //             FontWeight.w500,
                                                                      //       ),
                                                                      //       suffixText:
                                                                      //           " | ",
                                                                      //       suffixStyle:
                                                                      //           GoogleFonts.poppins(
                                                                      //         fontSize:
                                                                      //             20,
                                                                      //         color:
                                                                      //             black1111,
                                                                      //         fontWeight:
                                                                      //             FontWeight.w600,
                                                                      //       ),
                                                                      //     ),
                                                                      //     textAlign: TextAlign.center,
                                                                      //     onChanged: (text) {
                                                                      //       double receivableAmount = cashierPro.totalSalesByCashAmount +
                                                                      //           cashierPro.couponReceivedCash +
                                                                      //           cashierPro.totalCreditAmountForStaff.abs() +
                                                                      //           (cashierPro.shortageAmount - cashierPro.depositReturnedAmount.abs());
                                                                      //
                                                                      //       if (receivableAmount >
                                                                      //           0) {
                                                                      //         if (text.isEmpty) {
                                                                      //           cashierPro.excessAmountSub = cashierPro.dbExcessAmount;
                                                                      //           cashierPro.notifyListeners();
                                                                      //           return;
                                                                      //         }
                                                                      //
                                                                      //         cashierPro.calculateDailySettlementPendingAmount(text);
                                                                      //         cashierPro.calculateExcessAmount(text);
                                                                      //       }
                                                                      //     }),
                                                                          child: TextFormField(
                                                                          enabled: cashierPro.totalSalesByCashAmount > 0 &&
                                                                      cashierPro.roundOffCt.text.trim().isNotEmpty,
                                                                      controller: cashierPro.receiveAmountCt,
                                                                      style: GoogleFonts.poppins(
                                                                      fontSize: 20,
                                                                      color: black1111,
                                                                      fontWeight: FontWeight.w600,
                                                                      ),
                                                                      keyboardType: TextInputType.phone,
                                                                      textAlign: TextAlign.center,
                                                                      inputFormatters: [
                                                                      LengthLimitingTextInputFormatter(7),
                                                                      ],
                                                                      decoration: InputDecoration(
                                                                      isDense: true,
                                                                      contentPadding: EdgeInsets.zero,
                                                                      border: InputBorder.none,
                                                                      hintText: cashierPro.totalSalesByCashAmount == 0
                                                                      ? "No cash to receive"
                                                                          : (cashierPro.roundOffCt.text.trim().isEmpty
                                                                      ? "Enter round off"
                                                                          : "Enter amount"),
                                                                      hintStyle: GoogleFonts.poppins(
                                                                      fontSize: 14,
                                                                      color: cashierPro.totalSalesByCashAmount == 0 ||
                                                                      cashierPro.roundOffCt.text.trim().isEmpty
                                                                      ? grey5454.withOpacity(0.5)
                                                                          : black1111,
                                                                      fontWeight: FontWeight.w500,
                                                                      ),
                                                                      suffixText: " | ",
                                                                      suffixStyle: GoogleFonts.poppins(
                                                                      fontSize: 20,
                                                                      color: black1111,
                                                                      fontWeight: FontWeight.w600,
                                                                      ),
                                                                      ),
                                                                      onChanged: (text) {
                                                                      double receivableAmount = cashierPro.totalSalesByCashAmount +
                                                                      cashierPro.couponReceivedCash +
                                                                      cashierPro.totalCreditAmountForStaff.abs() +
                                                                      (cashierPro.shortageAmount - cashierPro.depositReturnedAmount.abs());

                                                                      if (receivableAmount > 0) {
                                                                      if (text.isEmpty) {
                                                                      cashierPro.excessAmountSub = cashierPro.dbExcessAmount;
                                                                      cashierPro.notifyListeners();
                                                                      return;
                                                                      }

                                                                      cashierPro.calculateDailySettlementPendingAmount(text);
                                                                      cashierPro.calculateExcessAmount(text);
                                                                      }
                                                                      },
                                                                      )
                                                                  );}),
                                                              ),
                                                              Text(
                                                                "AED",
                                                                style:
                                                                    GoogleFonts
                                                                        .poppins(
                                                                  fontSize: 13,
                                                                  color:
                                                                      grey5454,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    width: 16,
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 15),
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(9),
                                                          color: orangeFFDFBC,
                                                          border: Border.all(
                                                              color:
                                                                  orangeF67F00)),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          Text_Widget(
                                                            text:
                                                                "Pending Amount",
                                                            fontSize: 16,
                                                            fontweight: wt500,
                                                            color: grey5454,
                                                          ),
                                                          Consumer<
                                                                  CashierProvider>(
                                                              builder:
                                                                  (context23,
                                                                      cashierPro,
                                                                      child) {
                                                            return RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text:
                                                                        "${cashierPro.salesPendingAmount.toStringAsFixed(2)} AED",
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      fontSize:
                                                                          20,
                                                                      color:
                                                                          black1111,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: "AED",
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      fontSize:
                                                                          13,
                                                                      color:
                                                                          grey5454,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            );
                                                          }),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(
                                                height: height / 40,
                                              ),
                                              Consumer<CashierProvider>(builder:
                                                  (context25, cashierPro,
                                                      child) {
                                                return InkWell(
                                                    // onTap: cashierPro.isLoadingDailySettlement ? null : () {
                                                    //   if (cashierPro.totalSalesByCashAmount == 0) {
                                                    //     showSnackbar(context, "Your receivable amount is empty");
                                                    //   } else if (cashierPro.receiveAmountCt.text.isNotEmpty) {
                                                    //     if(cashierPro.dialyClosingStatus=='Closed'){
                                                    //       showSalesSubmitDialog(context,cashierPro.receiveAmountCt.text.toString(),
                                                    //           cashierPro.salesPendingAmount.toStringAsFixed(2));
                                                    //     }else{
                                                    //       showSnackbar(context, "Daily Closing Not Done Yet");
                                                    //     }
                                                    //   } else {
                                                    //     showSnackbar(context, "Please enter amount");
                                                    //   }
                                                    // },
                                                    onTap: cashierPro
                                                            .isLoadingDailySettlement
                                                        ? null
                                                        : () {
                                                            if (cashierPro
                                                                    .totalSalesByCashAmount ==
                                                                0) {
                                                              double
                                                                  totalSales =
                                                                  cashierPro
                                                                          .totalSalesAmount +
                                                                      cashierPro
                                                                          .saleByCouponAmount;

                                                              if (totalSales >
                                                                  0) {
                                                                if (cashierPro
                                                                        .dialyClosingStatus ==
                                                                    'Closed') {
                                                                  showSalesSubmitDialog(
                                                                      context,
                                                                      "0",
                                                                      "0");
                                                                } else {
                                                                  showSnackbar(
                                                                      context,
                                                                      "Daily Closing Not Done Yet");
                                                                }
                                                              } else {
                                                                showSnackbar(
                                                                    context,
                                                                    "No sales to submit");
                                                              }
                                                            } else if (cashierPro
                                                                .receiveAmountCt
                                                                .text
                                                                .isNotEmpty) {
                                                              if (cashierPro
                                                                      .dialyClosingStatus ==
                                                                  'Closed') {
                                                                showSalesSubmitDialog(
                                                                    context,
                                                                    cashierPro
                                                                        .receiveAmountCt
                                                                        .text
                                                                        .toString(),
                                                                    cashierPro
                                                                        .salesPendingAmount
                                                                        .toStringAsFixed(
                                                                            2));
                                                              } else {
                                                                showSnackbar(
                                                                    context,
                                                                    "Daily Closing Not Done Yet");
                                                              }
                                                            } else {
                                                              showSnackbar(
                                                                  context,
                                                                  "Please enter amount");
                                                            }
                                                          },
                                                    child: Container(
                                                      width: double.infinity,
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 15),
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(42),
                                                        color: blue2C3F,
                                                      ),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          cashierPro
                                                                  .isLoadingDailySettlement
                                                              ? const SizedBox(
                                                                  width: 20,
                                                                  height: 20,
                                                                  child:
                                                                      CircularProgressIndicator(
                                                                    color:
                                                                        blue0DED,
                                                                  ))
                                                              : Text_Widget(
                                                                  text:
                                                                      "Submit",
                                                                  fontSize: 19,
                                                                  fontweight:
                                                                      wt600,
                                                                  color:
                                                                      whiteFFFF,
                                                                ),
                                                        ],
                                                      ),
                                                    ));
                                              }),
                                              SizedBox(
                                                height: height / 40,
                                              ),
                                              // InkWell(
                                              //   onTap: () {
                                              //     callNext(CouponDetailsForCashier(), context);
                                              //   },
                                              //   child: Container(
                                              //     width: double.infinity,
                                              //     padding:
                                              //         const EdgeInsets.symmetric(vertical: 15),
                                              //     decoration: BoxDecoration(
                                              //         borderRadius: BorderRadius.circular(42),
                                              //         color: blueDBF3,
                                              //         border: Border.all(color: blue2C3F)),
                                              //     child: Column(
                                              //       mainAxisAlignment: MainAxisAlignment.center,
                                              //       children: [
                                              //         Text_Widget(
                                              //           text: "Coupen Details",
                                              //           fontSize: 16,
                                              //           fontweight: wt500,
                                              //           color: blue2C3F,
                                              //         ),
                                              //       ],
                                              //     ),
                                              //   ),
                                              // ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                : const SizedBox.shrink();
                            // :const Expanded(child: SizedBox.shrink());
                          }),
                          Consumer<CashierProvider>(
                              builder: (context25, cashierPro, child) {
                            return Row(
                              children: [
                                if (cashierPro.isSettlementDataLoaded &&
                                    cashierPro.isCashSettled)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 40),
                                    child: Container(
                                      width: width * 0.25,
                                      padding: const EdgeInsets.all(20),
                                      margin: const EdgeInsets.only(right: 20),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                            color: Colors.blue[200]!),
                                        boxShadow: [
                                          BoxShadow(
                                            color:
                                                Colors.black.withOpacity(0.1),
                                            blurRadius: 8,
                                            spreadRadius: 2,
                                          ),
                                        ],
                                      ),
                                      child: SingleChildScrollView(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Settlement Summary',
                                              style: GoogleFonts.poppins(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.blue[800],
                                              ),
                                            ),
                                            const SizedBox(height: 16),
                                            _buildSettlementRow(
                                              'Total Receivable',
                                              '${cashierPro.settlementReceivableAmount.toStringAsFixed(2)} AED',
                                              Colors.blue[700]!,
                                            ),
                                            const Divider(height: 24),

                                            _buildSettlementRow(
                                              'Round Off',
                                              '${cashierPro.settlementRoundOffAmount.toStringAsFixed(2)} AED',
                                              Colors.purple[700]!,
                                            ),
                                            const Divider(height: 24),
                                            _buildSettlementRow(
                                              'Received',
                                              '${cashierPro.settlementCashReceived.toStringAsFixed(2)} AED',
                                              Colors.green[700]!,
                                            ),
                                            const Divider(height: 24),
                                            _buildSettlementRow(
                                              'Credit',
                                              '${cashierPro.settlementCredit.toStringAsFixed(2)} AED',
                                              Colors.orange[700]!,
                                            ),
                                            const Divider(height: 24),
                                            _buildSettlementRow(
                                              'Excess Amount',
                                              '${cashierPro.settlementExcessAmount.toStringAsFixed(2)} AED',
                                              Colors.red[700]!,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                Visibility(
                                  visible: cashierPro.isCashSettled,
                                  child: Container(
                                    height: 200,
                                    width: width * 0.30,
                                    // color: Colors.green,

                                    child: const Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'Cash received by cashier and settled.',
                                          style: TextStyle(
                                            fontSize: 17,
                                            color: Colors.green,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            )
          ]);
        }),
      ),
    );
  }

  Widget _buildAmountDisplay(String title, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blue[100]!),
            ),
            child: Text(
              amount,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showSalesSubmitDialog(
      BuildContext context, String receivingAmount, String pendingAmount) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.4,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with icon
                const Center(
                  child: Column(
                    children: [
                      Icon(Icons.payment, size: 32, color: Colors.blue),
                      SizedBox(height: 8),
                      Text(
                        "Payment Confirmation",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Consumer<CashierProvider>(
                    builder: (context, cashierPro, child) {
                  if (cashierPro.totalSalesByCashAmount == 0) {
                    return Container(
                      padding: const EdgeInsets.all(16),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue[200]!),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info_outline,
                              color: Colors.blue[700], size: 20),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              "All payments received via online payment. No cash received.",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.blue[900],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }),
                // Amount Display Cards
                Consumer<CashierProvider>(
                    builder: (context25, cashierPro, child) {
                  return Visibility(
                    /// For Normal Payment
                    visible: cashierPro.checkIsCreditSettlement() >= 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 20),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Column(
                        children: [

                          if (cashierPro.roundOffCt.text.trim().isNotEmpty) ...[
                            _buildAmountDisplay("Round Off",
                                "${(double.tryParse(cashierPro.roundOffCt.text.trim()) ?? 0).toStringAsFixed(2)} AED"),
                            const SizedBox(height: 12),
                          ],
                          _buildAmountDisplay("Receiving Amount",
                              "${(double.tryParse(receivingAmount.isEmpty ? "0" : receivingAmount) ?? 0).toStringAsFixed(2)} AED"),
                          const SizedBox(height: 12),
                          _buildAmountDisplay(
                              "Pending Amount", "$pendingAmount AED"),


                          if (cashierPro.excessAmountSub > 0) ...[
                            const SizedBox(height: 12),
                            _buildAmountDisplay("Excess Amount",
                                "${cashierPro.excessAmountSub.toStringAsFixed(2)} AED"),
                          ],
                        ],
                      ),
                    ),
                  );
                }),
                Consumer<CashierProvider>(
                    builder: (context25, cashierPro, child) {
                  return Visibility(
                    /// For Credit Settlement Payment
                    visible: cashierPro.checkIsCreditSettlement() < 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 20),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Column(
                        children: [
                          _buildAmountDisplay("Receivable Amount",
                              "${"${(cashierPro.totalSalesByCashAmount + cashierPro.shortageAmount) - cashierPro.depositReturnedAmount.abs()} AED"}"),
                          const SizedBox(height: 10),
                          _buildAmountDisplay("Receiving Amount",
                              "${(double.tryParse(cashierPro.receiveAmountCt.text.isEmpty ? "0" : cashierPro.receiveAmountCt.text) ?? 0).toStringAsFixed(2)} AED"),
                          const SizedBox(height: 10),
                          _buildAmountDisplay(
                            "Credit Settlement Amount",
                            "${cashierPro.checkIsCreditSettlement().abs().toStringAsFixed(2)} AED",
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 24),

                // Warning Message
                if (double.tryParse(pendingAmount) != null &&
                    double.parse(pendingAmount) > 0)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.warning_amber_rounded,
                            color: Colors.red, size: 20),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            "Are you sure you want to add this pending amount to credit?",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 28),

                // Buttons Row
                Consumer<CashierProvider>(
                    builder: (context25, cashierPro, child) {
                  return cashierPro.isLoadingDailySettlement
                      ? const Align(
                          alignment: Alignment.center,
                          child: SizedBox(
                              width: 32,
                              height: 32,
                              child: CircularProgressIndicator(
                                color: blue0DED,
                              )),
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Colors.grey),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () => Navigator.pop(context),
                                child: const Text(
                                  "CANCEL",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            cashierPro.isLoadingDailySettlement
                                ? const Expanded(
                                    child: Center(
                                      child: SizedBox(
                                        width: 28,
                                        height: 28,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.blue,
                                        ),
                                      ),
                                    ),
                                  )
                                : Expanded(
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 14),
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        elevation: 2,
                                      ),
                                      onPressed: () {
                                        cashierPro.addDailySettlement(
                                            context,
                                            widget.searchedModel,
                                            cashierPro.totalSalesByCashAmount,
                                            cashierPro.totalSalesByCardAmount,
                                            cashierPro.totalPenalty,
                                            cashierPro
                                                .totalSalesByCashAmountCount,
                                            cashierPro.totalCountByCard,
                                            cashierPro.totalPenaltyCount,
                                            double.tryParse(cashierPro
                                                    .receiveAmountCt.text
                                                    .trim()) ??
                                                0,
                                            cashierPro.selectedCashierDateTime);
                                      },
                                      child: const Text(
                                        "SUBMIT",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                          ],
                        );
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget _buildSettlementRow(String label, String value, Color valueColor) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.grey[700],
        ),
      ),
      Text(
        value,
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: valueColor,
        ),
      ),
    ],
  );
}

Map<String, dynamic> prepareTableData(
  Map<String, dynamic> todayBillsMap,
  Map<String, dynamic> todayLostMap,
) {
  final Map<String, Map<String, dynamic>> groupedData = {};

  print('📊 Processing ${todayBillsMap.length} bills...');

  todayBillsMap.forEach((billId, billData) {
    print('\n🔍 Processing Bill: $billId');

    // ✅ Process FOC_BOTTLES FIRST — before payment type gate
    // FOC bills can have empty PAYMENT_TYPE since no cash is involved
    final double focBottles = (billData['FOC_BOTTLES'] ?? 0).toDouble();
    if (focBottles > 0) {
      const focItemName = 'FIVE_GALLON_BOTTLE';
      const focMode = 'FOC';
      final focKey = '$focItemName-$focMode-0';
      if (groupedData.containsKey(focKey)) {
        groupedData[focKey]!['qty'] += focBottles;
      } else {
        groupedData[focKey] = {
          'item': focItemName,
          'mode': focMode,
          'qty': focBottles,
          'price': 0,
          'taxable': 0,
          'vat': 0,
          'net': 0,
        };
      }
      print('   ✅ FOC: $focBottles bottles added');
    }

    // ✅ Process M_FOC_BOTTLES FIRST — before payment type gate
    // M_FOC bills can have empty PAYMENT_TYPE since no cash is involved
    final double mFocBottles = (billData['M_FOC_BOTTLES'] ?? 0).toDouble();
    if (mFocBottles > 0) {
      const mFocItemName = 'FIVE_GALLON_BOTTLE';
      const mFocMode = 'M_FOC';
      final mFocKey = '$mFocItemName-$mFocMode-0';
      if (groupedData.containsKey(mFocKey)) {
        groupedData[mFocKey]!['qty'] += mFocBottles;
      } else {
        groupedData[mFocKey] = {
          'item': mFocItemName,
          'mode': mFocMode,
          'qty': mFocBottles,
          'price': 0,
          'taxable': 0,
          'vat': 0,
          'net': 0,
        };
      }
      print('   ✅ M_FOC: $mFocBottles bottles added');
    }

    // Payment type check comes AFTER FOC/M_FOC
    List<dynamic> paymentList = billData['PAYMENT_TYPE'] ?? [];
    print('   Payment List: $paymentList');

    if (paymentList.isEmpty) {
      List<dynamic> agreementsCheck = billData['AGREEMENTS'] ?? [];
      if (agreementsCheck.contains('RETURN')) {
        print(' ℹ️ RETURN bill with empty PAYMENT_TYPE — defaulting to CASH');
        paymentList = ['CASH'];
      } else {
        print(
            ' ℹ️ Empty PAYMENT_TYPE — defaulting to CASH for facility/watchman');
        paymentList = ['CASH'];
      }
    }

    final String billTaxCategory =
        (billData['TAX_CATEGORY'] ?? 'EXCLUDING').toString();

    // Read COUPON_DETAILS array for multi-coupon
    final List<dynamic> couponDetailsList =
        (billData['COUPON_DETAILS'] as List<dynamic>?) ?? [];

    // Total redeemed coupon count across all coupons
    final double couponCount = couponDetailsList.fold(
      0.0,
      (sum, entry) =>
          sum +
          ((entry is Map ? (entry['redeemed_count'] ?? 0) : 0) as num)
              .toDouble(),
    );

    print('   Multi-Coupon Count (total redeemed): $couponCount');

    double totalQty = 0;
    double customerPrice = 0;

    if (billData['FIVE_GALLON_BOTTLE'] != null &&
        billData['FIVE_GALLON_BOTTLE'] is Map) {
      totalQty = (billData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toDouble();
      customerPrice = (billData['CUSTOMER_PRICE'] ?? 0).toDouble();
      print(
          '   Found FIVE_GALLON_BOTTLE map: totalQty=$totalQty, customerPrice=$customerPrice');
    } else if (billData['FILLED_FIVE_GALLON_BOTTLE'] != null) {
      totalQty = (billData['FILLED_FIVE_GALLON_BOTTLE'] ?? 0).toDouble();
      customerPrice = (billData['CUSTOMER_PRICE'] ?? 0).toDouble();
      print(
          '   Found FILLED_FIVE_GALLON_BOTTLE: totalQty=$totalQty, customerPrice=$customerPrice');
    }

    if (totalQty > 0) {
      const itemName = 'FIVE_GALLON_BOTTLE';

      double depositQtyToSubtract = 0;
      if (billData['FIVE_GALLON_BOTTLE'] != null &&
          billData['FIVE_GALLON_BOTTLE'] is Map) {
        final fiveGallonMap =
            billData['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>;
        depositQtyToSubtract = (fiveGallonMap['DEPOSIT'] ?? 0).toDouble();

        List<dynamic> agreements = billData['AGREEMENTS'] ?? [];
        if (agreements.contains('RETURN')) {
          depositQtyToSubtract = 0;
        }
      }

      print(
          '   Total Qty: $totalQty, Deposit to subtract: $depositQtyToSubtract');

      // BLOCK 1: Coupon redemptions from COUPON_DETAILS
      bool hasCoupon =
          paymentList.any((p) => p.toString().toUpperCase() == 'COUPON');

      if (hasCoupon && couponDetailsList.isNotEmpty) {
        for (var couponEntry in couponDetailsList) {
          if (couponEntry is! Map) continue;

          final int redeemedCount = (couponEntry['redeemed_count'] ?? 0) as int;
          final double leafPrice = (couponEntry['leaf_price'] ?? 0).toDouble();
          final double totalAmount =
              (couponEntry['total_amount'] ?? 0).toDouble();
          final String couponName =
              (couponEntry['coupon_name'] ?? '').toString().trim();

          if (redeemedCount <= 0) continue;

          final double couponQty = redeemedCount.toDouble();
          const couponMode = 'COUPON';
          final double couponTaxable = couponQty * leafPrice;
          const double couponVat = 0.0;
          final double couponNet = couponTaxable;

          final couponKey = '$itemName-$couponMode-$leafPrice-$couponName';
          print(
              '   → COUPON Redemption: name=$couponName, qty=$couponQty, leafPrice=$leafPrice, total=$totalAmount');

          if (groupedData.containsKey(couponKey)) {
            groupedData[couponKey]!['qty'] += couponQty;
            groupedData[couponKey]!['taxable'] += couponTaxable;
            groupedData[couponKey]!['vat'] += couponVat;
            groupedData[couponKey]!['net'] += couponNet;
          } else {
            groupedData[couponKey] = {
              'item':
                  couponName.isNotEmpty ? '$itemName ($couponName)' : itemName,
              'mode': couponMode,
              'qty': couponQty,
              'price': leafPrice,
              'taxable': couponTaxable,
              'vat': couponVat,
              'net': couponNet,
            };
          }
        }
      }

      bool hasCredit =
          paymentList.any((p) => p.toString().toUpperCase() == 'CREDIT');

      if (hasCredit) {
        final double creditQty = totalQty - couponCount;

        if (creditQty > 0 && customerPrice > 0) {
          const creditMode = 'CREDIT';
          double unitPrice;
          double itemTaxable;
          double itemVat = 0;
          double itemNet = 0;

          if (billTaxCategory == 'INCLUDING') {
            unitPrice = customerPrice / 1.05;
            itemTaxable = creditQty * unitPrice;
            itemNet = creditQty * customerPrice;
            itemVat = itemNet - itemTaxable;
          } else {
            unitPrice = customerPrice;
            itemTaxable = creditQty * unitPrice;
            itemVat = itemTaxable * 0.05;
            itemNet = itemTaxable + itemVat;
          }

          // final key = '$itemName-$creditMode-$customerPrice';
          final key = '$itemName-$creditMode-$customerPrice-$billTaxCategory';
          if (groupedData.containsKey(key)) {
            groupedData[key]!['qty'] += creditQty;
            groupedData[key]!['taxable'] += itemTaxable;
            groupedData[key]!['vat'] += itemVat;
            groupedData[key]!['net'] += itemNet;
          } else {
            groupedData[key] = {
              'item': itemName,
              'mode': creditMode,
              'qty': creditQty,
              'customerPrice': customerPrice,
              'price': unitPrice,
              'taxable': itemTaxable,
              'vat': itemVat,
              'net': itemNet,
            };
          }
        }
      }

      // bool hasCashOrCard = paymentList.any((p) {
      //   final mode = p.toString().toUpperCase();
      //   return mode == 'CASH' || mode == 'CARD';
      // });
      //
      // if (hasCashOrCard) {
      //   final double cashQty = totalQty - couponCount;
      //
      //   if (cashQty > 0 && customerPrice > 0) {
      //     const cashMode = 'CASH';
      //     double unitPrice;
      //     double itemTaxable;
      //     double itemVat = 0;
      //     double itemNet = 0;
      //
      //     if (billTaxCategory == 'INCLUDING') {
      //       unitPrice = customerPrice / 1.05;
      //       itemTaxable = cashQty * unitPrice;
      //       itemNet = cashQty * customerPrice;
      //       itemVat = itemNet - itemTaxable;
      //     } else {
      //       unitPrice = customerPrice;
      //       itemTaxable = cashQty * unitPrice;
      //       itemVat = itemTaxable * 0.05;
      //       itemNet = itemTaxable + itemVat;
      //     }
      //
      //     // final key = '$itemName-$cashMode-$customerPrice';
      //     final key = '$itemName-$cashMode-$customerPrice-$billTaxCategory';
      //     if (groupedData.containsKey(key)) {
      //       groupedData[key]!['qty'] += cashQty;
      //       groupedData[key]!['taxable'] += itemTaxable;
      //       groupedData[key]!['vat'] += itemVat;
      //       groupedData[key]!['net'] += itemNet;
      //     } else {
      //       groupedData[key] = {
      //         'item': itemName,
      //         'mode': cashMode,
      //         'qty': cashQty,
      //         'customerPrice': customerPrice,
      //         'price': unitPrice,
      //         'taxable': itemTaxable,
      //         'vat': itemVat,
      //         'net': itemNet,
      //       };
      //     }
      //   }
      // }
      bool hasCashOrCard = paymentList.any((p) {
        final mode = p.toString().toUpperCase();
        return mode == 'CASH' || mode == 'CARD';
      });

      if (hasCashOrCard) {
        final double cashQty = totalQty - couponCount;

        if (cashQty > 0 && customerPrice > 0) {
          const cashMode = 'CASH';
          double unitPrice;
          double itemTaxable;
          double itemVat = 0;
          double itemNet = 0;

          if (billTaxCategory == 'INCLUDING') {
            unitPrice = customerPrice / 1.05;
            itemTaxable = cashQty * unitPrice;
            itemNet = cashQty * customerPrice;
            itemVat = itemNet - itemTaxable;
          } else {
            unitPrice = customerPrice;
            itemTaxable = cashQty * unitPrice;
            itemVat = itemTaxable * 0.05;
            itemNet = itemTaxable + itemVat;
          }

          final double bankAmountToSubtract =
              paymentList.any((p) => p.toString().toUpperCase() == 'ONLINE')
                  ? (billData['BANK_AMOUNT'] ?? 0).toDouble()
                  : 0.0;
          itemNet -= bankAmountToSubtract;

          final key = '$itemName-$cashMode-$customerPrice-$billTaxCategory';
          if (groupedData.containsKey(key)) {
            groupedData[key]!['qty'] += cashQty;
            groupedData[key]!['taxable'] += itemTaxable;
            groupedData[key]!['vat'] += itemVat;
            groupedData[key]!['net'] += itemNet;
          } else {
            groupedData[key] = {
              'item': itemName,
              'mode': cashMode,
              'qty': cashQty,
              'customerPrice': customerPrice,
              'price': unitPrice,
              'taxable': itemTaxable,
              'vat': itemVat,
              'net': itemNet,
            };
          }
        }
      }
      bool hasOnline =
          paymentList.any((p) => p.toString().toUpperCase() == 'ONLINE');

      if (hasOnline) {
        final double onlineQty = totalQty - couponCount;

        if (onlineQty > 0 && customerPrice > 0) {
          const onlineMode = 'ONLINE';
          double unitPrice;
          double itemTaxable;
          double itemVat = 0;
          double itemNet = 0;

          if (billTaxCategory == 'INCLUDING') {
            unitPrice = customerPrice / 1.05;
            itemTaxable = onlineQty * unitPrice;
            itemNet = onlineQty * customerPrice;
            itemVat = itemNet - itemTaxable;
          } else {
            unitPrice = customerPrice;
            itemTaxable = onlineQty * unitPrice;
            itemVat = itemTaxable * 0.05;
            itemNet = itemTaxable + itemVat;
          }

          final key = '$itemName-$onlineMode-$customerPrice-$billTaxCategory';
          if (groupedData.containsKey(key)) {
            groupedData[key]!['qty'] += onlineQty;
            groupedData[key]!['taxable'] += itemTaxable;
            groupedData[key]!['vat'] += itemVat;
            groupedData[key]!['net'] += itemNet;
          } else {
            groupedData[key] = {
              'item': itemName,
              'mode': onlineMode,
              'qty': onlineQty,
              'customerPrice': customerPrice,
              'price': unitPrice,
              'taxable': itemTaxable,
              'vat': itemVat,
              'net': itemNet,
            };
          }
        }
      }
    }

    /// Process DEPOSIT and FACILITY data
    if (billData['FIVE_GALLON_BOTTLE'] != null &&
        billData['FIVE_GALLON_BOTTLE'] is Map) {
      final fiveGallonMap =
          billData['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>;

      final double depositQty = (fiveGallonMap['DEPOSIT'] ?? 0).toDouble();
      final double depositPrice = (fiveGallonMap['DEPOSIT_PRICE'] != null &&
              (fiveGallonMap['DEPOSIT_PRICE'] as num).toDouble() > 0)
          ? (fiveGallonMap['DEPOSIT_PRICE'] as num).toDouble()
          : 20.0;
      final double facilityQty = (fiveGallonMap['FACILITY'] ?? 0).toDouble();

      List<dynamic> agreements = billData['AGREEMENTS'] ?? [];
      bool hasReturnAgreement = agreements.contains('RETURN');
      bool hasLostAgreement = agreements.contains('LOST');

      if (depositQty > 0 && depositPrice > 0 && !hasReturnAgreement) {
        const depositItemName = 'FIVE GALLON BOTTLE (DEPOSIT)';
        String depositMode = 'UNKNOWN';
        for (var payment in paymentList) {
          String mode = payment.toString().toUpperCase();
          if (mode == 'CARD') mode = 'CASH';
          if (mode != 'COUPON') {
            depositMode = mode;
            break;
          }
        }

        if (depositMode != 'UNKNOWN') {
          final double depositTaxable = depositQty * depositPrice;
          const double depositVat = 0;
          final double depositNet = depositTaxable;

          final depositKey = '$depositItemName-$depositMode-$depositPrice';

          if (groupedData.containsKey(depositKey)) {
            groupedData[depositKey]!['qty'] += depositQty;
            groupedData[depositKey]!['taxable'] += depositTaxable;
            groupedData[depositKey]!['vat'] += depositVat;
            groupedData[depositKey]!['net'] += depositNet;
          } else {
            groupedData[depositKey] = {
              'item': depositItemName,
              'mode': depositMode,
              'qty': depositQty,
              'price': depositPrice,
              'taxable': depositTaxable,
              'vat': depositVat,
              'net': depositNet,
            };
          }
        }
      }

      if (facilityQty > 0 && !(hasReturnAgreement || hasLostAgreement)) {
        const facilityItemName = 'FIVE_GALLON_BOTTLE (FACILITY)';
        String facilityMode = 'UNKNOWN';
        for (var payment in paymentList) {
          String mode = payment.toString().toUpperCase();
          if (mode == 'CARD') mode = 'CASH';
          if (mode != 'COUPON') {
            facilityMode = mode;
            break;
          }
        }

        if (facilityMode != 'UNKNOWN') {
          final facilityKey = '$facilityItemName-$facilityMode-0';

          if (groupedData.containsKey(facilityKey)) {
            groupedData[facilityKey]!['qty'] += facilityQty;
          } else {
            groupedData[facilityKey] = {
              'item': facilityItemName,
              'mode': facilityMode,
              'qty': facilityQty,
              'price': 0,
              'taxable': 0,
              'vat': 0,
              'net': 0,
            };
          }
        }
      }
    }

    // PRODUCTS
    if (billData['PRODUCTS'] != null && billData['PRODUCTS'] is Map) {
      final productsMap = billData['PRODUCTS'] as Map<String, dynamic>;
      List<dynamic> agreements = billData['AGREEMENTS'] ?? [];
      bool hasReturnAgreement = agreements.contains('RETURN');
      bool hasLostAgreement = agreements.contains('LOST');

      for (var entry in productsMap.entries) {
        final item = entry.value;
        if (item is Map && item['NAME'] != null) {
          final itemName = item['NAME'].toString();
          final double productFoc = (item['FOC'] ?? 0).toDouble();
          final double qty = (item['QUANTITY'] ?? 0).toDouble();
          final double price = (item['PRICE'] ?? 0).toDouble();
          final String plan = (item['PLAN'] ?? '').toString();
          final String? agreementType = item['AGREEMENT_TYPE']?.toString();
          final String itemTaxCategory =
              (item['PRODUCT_VAT_CATEGORY'] ?? billTaxCategory).toString();
          bool isFacilityPlan = plan.toUpperCase() == 'FACILITY';
          bool isLostProduct = agreementType == 'LOST';
          if (isFacilityPlan && (hasReturnAgreement || hasLostAgreement))
            continue;
          if (isLostProduct) continue;
          final String category = (item['CATEGORY'] ?? '').toString();

          if (productFoc > 0 &&
              (category.toLowerCase() == 'pet bottles' ||
                  category.toLowerCase() == 'others')) {
            final focKey = '$itemName-FOC';
            if (groupedData.containsKey(focKey)) {
              groupedData[focKey]!['qty'] += productFoc;
            } else {
              groupedData[focKey] = {
                'item': itemName,
                'mode': 'FOC',
                'qty': productFoc,
                'price': 0,
                'taxable': 0,
                'vat': 0,
                'net': 0,
              };
            }
          }
          if (qty <= 0) continue;
          final String productStatus =
              (item['PRODUCT_STATUS'] ?? '').toString();
          if (productStatus == 'COUPON_PRODUCT') continue;
          String productModeOfSale = 'UNKNOWN';
          for (var payment in paymentList) {
            String mode = payment.toString().toUpperCase();
            if (mode == 'CARD') mode = 'CASH';
            if (mode != 'COUPON') {
              productModeOfSale = mode;
              break;
            }
          }

          if (productModeOfSale != 'UNKNOWN') {
            double itemTaxable = 0;
            double itemVat = 0;
            double itemNet = 0;
            double unitPrice = 0;

            if (plan.toUpperCase() == 'FACILITY') {
              productModeOfSale = 'FACILITY';
            } else {
              // if (billTaxCategory == 'INCLUDING') {
              if (itemTaxCategory == 'INCLUDING') {
                unitPrice = price / 1.05;
                itemTaxable = qty * unitPrice;
                itemNet = qty * price;
                itemVat = itemNet - itemTaxable;
              } else {
                unitPrice = qty > 0 ? price / qty / 1.05 : price / 1.05;
                itemTaxable = qty * unitPrice;
                itemVat = itemTaxable * 0.05;
                itemNet = itemTaxable + itemVat;
              }
            }

            // final key = '$itemName-$productModeOfSale-$price';
            // final key = '$itemName-$productModeOfSale-$price-$billTaxCategory';
            final key = '$itemName-$productModeOfSale-$price-$itemTaxCategory';
            if (groupedData.containsKey(key)) {
              groupedData[key]!['qty'] += qty;
              groupedData[key]!['taxable'] += itemTaxable;
              groupedData[key]!['vat'] += itemVat;
              groupedData[key]!['net'] += itemNet;
            } else {
              groupedData[key] = {
                'item': itemName,
                'mode': productModeOfSale,
                'qty': qty,
                'customerPrice':
                    itemTaxCategory == 'INCLUDING' ? price : unitPrice,
                'price': unitPrice,
                'taxable': itemTaxable,
                'vat': itemVat,
                'net': itemNet,
              };
            }
          }
        }
      }
    }

    // BLOCK 2: Coupon booklet SALES from COUPON_DATA map
    if (billData['COUPON_DATA'] != null && billData['COUPON_DATA'] is Map) {
      final couponDataMap = billData['COUPON_DATA'] as Map<String, dynamic>;
      print(
          '   Processing ${couponDataMap.length} COUPON_DATA entries (booklet sales)');

      String modeOfSale = 'UNKNOWN';
      for (var payment in paymentList) {
        String mode = payment.toString().toUpperCase();
        if (mode == 'CARD') mode = 'CASH';
        if (mode != 'COUPON') {
          modeOfSale = mode;
          break;
        }
      }

      if (modeOfSale != 'UNKNOWN') {
        couponDataMap.forEach((couponKey, couponEntry) {
          if (couponEntry is! Map) return;

          final String couponName =
              (couponEntry['NAME'] ?? couponKey).toString().trim();
          final double qty = (couponEntry['QUANTITY'] ?? 0).toDouble();
          final double price = (couponEntry['PRICE'] ?? 0).toDouble();

          if (qty <= 0 || price <= 0) return;

          print(
              '   → COUPON_DATA Sale: name=$couponName, qty=$qty, price=$price, mode=$modeOfSale');

          double unitPrice;
          double itemTaxable;
          double itemVat = 0;
          double itemNet = 0;

          if (billTaxCategory == 'INCLUDING') {
            unitPrice = price / 1.05;
            itemTaxable = qty * unitPrice;
            itemNet = qty * price;
            itemVat = itemNet - itemTaxable;
          } else {
            unitPrice = price;
            itemTaxable = qty * unitPrice;
            itemVat = itemTaxable * 0.05;
            itemNet = itemTaxable + itemVat;
          }

          final String couponSaleItemName = 'COUPON SALE: $couponName';
          final key = '$couponSaleItemName-$modeOfSale-$price';

          if (groupedData.containsKey(key)) {
            groupedData[key]!['qty'] += qty;
            groupedData[key]!['taxable'] += itemTaxable;
            groupedData[key]!['vat'] += itemVat;
            groupedData[key]!['net'] += itemNet;
          } else {
            groupedData[key] = {
              'item': couponSaleItemName,
              'mode': modeOfSale,
              'qty': qty,
              'customerPrice': price,
              'price': unitPrice,
              'taxable': itemTaxable,
              'vat': itemVat,
              'net': itemNet,
            };
          }
        });
      }
    }

    /// Process LOST AGREEMENT data
    List<dynamic> agreements = billData['AGREEMENTS'] ?? [];
    bool hasLostAgreement = agreements.contains('LOST');

    if (hasLostAgreement &&
        billData['FIVE_GALLON_BOTTLE'] != null &&
        billData['FIVE_GALLON_BOTTLE'] is Map) {
      final fiveGallonMap =
          billData['FIVE_GALLON_BOTTLE'] as Map<String, dynamic>;

      final double lostFacilityQty =
          (fiveGallonMap['FACILITY'] ?? 0).toDouble();
      if (lostFacilityQty > 0) {
        const lostFacilityItemName = 'FIVE_GALLON_BOTTLE (FACILITY) - LOST';
        const facilityMode = 'CASH';

        final double facilityPrice = lostFacilityQty * 20;
        final facilityKey = '$lostFacilityItemName-$facilityMode-20';

        if (groupedData.containsKey(facilityKey)) {
          groupedData[facilityKey]!['qty'] += lostFacilityQty;
          groupedData[facilityKey]!['taxable'] += facilityPrice;
          groupedData[facilityKey]!['net'] += facilityPrice;
        } else {
          groupedData[facilityKey] = {
            'item': lostFacilityItemName,
            'mode': facilityMode,
            'qty': lostFacilityQty,
            'price': 20,
            'taxable': facilityPrice,
            'vat': 0,
            'net': facilityPrice,
          };
        }
      }

      final double lostDepositQty = (fiveGallonMap['DEPOSIT'] ?? 0).toDouble();
      if (lostDepositQty > 0) {
        const lostDepositItemName = 'FIVE_GALLON_BOTTLE (DEPOSIT) - LOST';
        const depositMode = 'CASH';
        final depositKey = '$lostDepositItemName-$depositMode-0';

        if (groupedData.containsKey(depositKey)) {
          groupedData[depositKey]!['qty'] += lostDepositQty;
        } else {
          groupedData[depositKey] = {
            'item': lostDepositItemName,
            'mode': depositMode,
            'qty': lostDepositQty,
            'price': 0,
            'taxable': 0,
            'vat': 0,
            'net': 0,
          };
        }
      }
    }

    if (hasLostAgreement &&
        billData['PRODUCTS'] != null &&
        billData['PRODUCTS'] is Map) {
      final productsMap = billData['PRODUCTS'] as Map<String, dynamic>;

      for (var entry in productsMap.entries) {
        final item = entry.value;
        if (item is Map &&
            item['NAME'] != null &&
            item['AGREEMENT_TYPE'] == 'LOST') {
          final itemName = '${item['NAME'].toString()} - LOST';
          final double qty = (item['QUANTITY'] ?? 0).toDouble();
          final double price = (item['PRICE'] ?? 0).toDouble();
          const productMode = 'CASH';

          if (qty > 0 && price > 0) {
            final double itemTaxable = qty * price;
            final key = '$itemName-$productMode-$price';

            if (groupedData.containsKey(key)) {
              groupedData[key]!['qty'] += qty;
              groupedData[key]!['taxable'] += itemTaxable;
              groupedData[key]!['net'] += itemTaxable;
            } else {
              groupedData[key] = {
                'item': itemName,
                'mode': productMode,
                'qty': qty,
                'customerPrice': price,
                'price': price,
                'taxable': itemTaxable,
                'vat': 0,
                'net': itemTaxable,
              };
            }
          }
        }
      }
    }
  });

  todayLostMap.forEach((docId, lostData) {
    final String callType = lostData['CALL_TYPE'] ?? '';

    if (callType == 'LostAgreement') {
      if (lostData['LOST_PRODUCTS_GIVEN'] != null &&
          lostData['LOST_PRODUCTS_GIVEN'] is Map) {
        final lostProductsGiven =
            lostData['LOST_PRODUCTS_GIVEN'] as Map<String, dynamic>;

        lostProductsGiven.forEach((productKey, productData) {
          if (productData is Map) {
            final String productName = productData['PRODUCT_NAME'] ?? '';
            final double quantity = (productData['QUANTITY'] ?? 0).toDouble();
            final double price = (productData['PRICE'] ?? 0).toDouble();
            final double customerPrice =
                (productData['CUSTOMER_PRICE'] ?? 0).toDouble();
            if (quantity > 0) {
              String itemName;
              double finalPrice;

              if (productKey == 'FIVE_GALLON') {
                itemName = 'FIVE_GALLON_BOTTLE (LOST)';
                finalPrice = 20;
              } else {
                itemName = '$productName - LOST';
                finalPrice = price;
              }

              const mode = 'CASH';
              final double taxable = quantity * finalPrice;
              final key = '$itemName-$mode-$finalPrice';

              if (groupedData.containsKey(key)) {
                groupedData[key]!['qty'] += quantity;
                groupedData[key]!['taxable'] += taxable;
                groupedData[key]!['net'] += taxable;
              } else {
                groupedData[key] = {
                  'item': itemName,
                  'mode': mode,
                  'qty': quantity,
                  'customerPrice': price,
                  'price': finalPrice,
                  'taxable': taxable,
                  'vat': 0,
                  'net': taxable,
                };
              }
            }
          }
        });
      }
    } else if (callType == 'LostAdjustment') {
      if (lostData['LOST_PRODUCTS_NOT_GIVEN'] != null &&
          lostData['LOST_PRODUCTS_NOT_GIVEN'] is Map) {
        final lostProductsNotGiven =
            lostData['LOST_PRODUCTS_NOT_GIVEN'] as Map<String, dynamic>;

        lostProductsNotGiven.forEach((productKey, productData) {
          if (productData is Map) {
            final String productName = productData['PRODUCT_NAME'] ?? '';
            final double notGivenQty =
                (productData['NOT_GIVEN_QUANTITY'] ?? 0).toDouble();
            final double price = (productData['PRICE'] ?? 0).toDouble();
            final double customerPrice =
                (productData['CUSTOMER_PRICE'] ?? 0).toDouble();
            if (notGivenQty > 0) {
              final String itemName = '$productName - LOST';
              const mode = 'CASH';
              final double taxable = notGivenQty * price;
              final key = '$itemName-$mode-$price';

              if (groupedData.containsKey(key)) {
                groupedData[key]!['qty'] += notGivenQty;
                groupedData[key]!['taxable'] += taxable;
                groupedData[key]!['net'] += taxable;
              } else {
                groupedData[key] = {
                  'item': itemName,
                  'mode': mode,
                  'qty': notGivenQty,
                  'customerPrice': customerPrice,
                  'price': price,
                  'taxable': taxable,
                  'vat': 0,
                  'net': taxable,
                };
              }
            }
          }
        });
      }
    }
  });

  print('\n📈 Final grouped data: ${groupedData.length} entries');

  // final List<Map<String, dynamic>> itemDetails = groupedData.values.toList();
  final List<Map<String, dynamic>> itemDetails =
      groupedData.values.where((item) {
    final name = item['item'].toString().toUpperCase();
    if (name.contains('FIVE_GALLON_BOTTLE') &&
        name.contains('FACILITY') &&
        !name.contains('LOST')) return false;
    return true;
  }).toList();

  int _getCategoryOrder(String itemName) {
    String upperItem = itemName.toUpperCase().replaceAll(' ', '_');
    if (upperItem.contains('FIVE_GALLON') && upperItem.contains('FACILITY'))
      return 1;
    if (upperItem.contains('FIVE_GALLON') && upperItem.contains('DEPOSIT'))
      return 2;
    if (upperItem.contains('FIVE_GALLON') &&
        !upperItem.contains('FACILITY') &&
        !upperItem.contains('DEPOSIT') &&
        !upperItem.contains('FOC')) return 3;
    if (upperItem.contains('FIVE_GALLON') && upperItem.contains('FOC'))
      return 4;
    if (upperItem.contains('COUPON_SALE') || upperItem.contains('COUPON SALE'))
      return 5;
    if (itemName.contains('ml') ||
        itemName.contains('ML') ||
        itemName.contains('pcs') ||
        itemName.contains('Pcs')) return 6;
    return 7;
  }

  int _getModeOrder(String mode) {
    switch (mode.toUpperCase()) {
      case 'CASH':
        return 1;
      case 'CARD':
        return 2;
      case 'ONLINE':
        return 3;
      case 'COUPON':
        return 4;
      case 'CREDIT':
        return 5;
      case 'FOC':
        return 6;
      case 'M_FOC':
        return 7;
      case 'FACILITY':
        return 8;
      default:
        return 9;
    }
  }

  itemDetails.sort((a, b) {
    int categoryA = _getCategoryOrder(a['item']);
    int categoryB = _getCategoryOrder(b['item']);
    if (categoryA != categoryB) return categoryA.compareTo(categoryB);

    int nameComparison = (a['item'] as String).compareTo(b['item'] as String);
    if (nameComparison != 0) return nameComparison;

    return _getModeOrder(a['mode']).compareTo(_getModeOrder(b['mode']));
  });

  double totalNetAmount = 0;
  for (var item in itemDetails) {
    totalNetAmount += (item['net'] ?? 0);
  }

  return {
    'itemDetails': itemDetails,
    'totalNetAmount': totalNetAmount,
  };
}

Widget _buildItemsTable(
  Map<String, dynamic> todayBillsMap,
  Map<String, dynamic> todayLostMap,
) {
  final Map<String, dynamic> tableData =
      prepareTableData(todayBillsMap, todayLostMap);
  final List<Map<String, dynamic>> itemDetails =
      List<Map<String, dynamic>>.from(tableData['itemDetails'] ?? []);
  final double totalNetAmount = (tableData['totalNetAmount'] ?? 0.0).toDouble();

  if (itemDetails.isEmpty) {
    return const Center(
      child: Text("No sold items found for today."),
    );
  }

  return DataTable(
    headingRowColor: WidgetStateProperty.all(Colors.blue.shade100),
    columnSpacing: 35,
    columns: const [
      DataColumn(
          label: Text('S.No', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label:
              Text('Item Name', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Mode of Sale',
              style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Qty', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Price', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Unit Price',
              style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Taxable Amount',
              style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('VAT', style: TextStyle(fontWeight: FontWeight.bold))),
      DataColumn(
          label: Text('Net', style: TextStyle(fontWeight: FontWeight.bold))),
    ],
    rows: [
      ...List.generate(itemDetails.length, (index) {
        final data = itemDetails[index];
        return DataRow(cells: [
          DataCell(Text('${index + 1}')),
          DataCell(
            SizedBox(
              width: 320,
              child: Text(
                data['item'] ?? '',
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ),
          DataCell(Text(data['mode'] ?? '')),
          DataCell(Text(data['qty'].toString())),
          DataCell(Text(
              data['customerPrice'] == null || data['customerPrice'] == 0
                  ? '-'
                  : (data['customerPrice'] as double).toStringAsFixed(2))),
          DataCell(Text(
              data['price'] == 0 ? '-' : data['price'].toStringAsFixed(2))),
          DataCell(Text(
              data['taxable'] == 0 ? '-' : data['taxable'].toStringAsFixed(2))),
          DataCell(
              Text(data['vat'] == 0 ? '-' : data['vat'].toStringAsFixed(2))),
          DataCell(
              Text(data['net'] == 0 ? '-' : data['net'].toStringAsFixed(2))),
        ]);
      }),
      DataRow(
        color: WidgetStateProperty.all(Colors.white),
        cells: [
          const DataCell(Text('')),
          const DataCell(Text('')),
          const DataCell(Text('')),
          const DataCell(Text('')),
          const DataCell(Text('')),
          const DataCell(Text('')),
          const DataCell(Text('')),
          const DataCell(Text('TOTAL:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
          DataCell(Text(
            totalNetAmount.toStringAsFixed(2),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          )),
        ],
      ),
    ],
  );
}

void _copyTableToClipboard(
    List<Map<String, dynamic>> itemDetails, double totalNetAmount) {
  // Generate HTML table string with matching styles (light blue header, borders, fonts)
  final sb = StringBuffer();
  sb.write('''
<table style="border-collapse: collapse; border: 1px solid #e0e0e0; font-family: sans-serif; font-size: 13px; color: #333333; width: 100%;">
  <thead>
    <tr style="background-color: #bbdefb; color: #1e3a8a; border-bottom: 2px solid #90caf9;">
      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left; font-weight: bold;">S.No</th>
      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left; font-weight: bold;">Item Name</th>
      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left; font-weight: bold;">Mode of Sale</th>
      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right; font-weight: bold;">Qty</th>
     <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right; font-weight: bold;">Price</th>
<th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right; font-weight: bold;">Unit Price</th>
      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right; font-weight: bold;">Taxable Amount</th>
      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right; font-weight: bold;">VAT</th>
      <th style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right; font-weight: bold;">Net</th>
    </tr>
  </thead>
  <tbody>
''');

  for (int i = 0; i < itemDetails.length; i++) {
    final data = itemDetails[i];
    final String priceStr =
        data['price'] == 0 ? '-' : data['price'].toStringAsFixed(2);
    final String taxableStr =
        data['taxable'] == 0 ? '-' : data['taxable'].toStringAsFixed(2);
    final String vatStr =
        data['vat'] == 0 ? '-' : data['vat'].toStringAsFixed(2);
    final String netStr =
        data['net'] == 0 ? '-' : data['net'].toStringAsFixed(2);
    final String customerPriceStr =
        (data['customerPrice'] == null || data['customerPrice'] == 0)
            ? '-'
            : (data['customerPrice'] as double).toStringAsFixed(2);
    // Alternating rows styling
    final String bg = (i % 2 == 1)
        ? 'background-color: #f9fafb;'
        : 'background-color: #ffffff;';

    sb.write('''
    <tr style="$bg border-bottom: 1px solid #e0e0e0;">
      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left;">${i + 1}</td>
      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left;">${data['item'] ?? ''}</td>
      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: left;">${data['mode'] ?? ''}</td>
      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right;">${data['qty']}</td>
      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right;">$customerPriceStr</td>
      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right;">$priceStr</td>
      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right;">$taxableStr</td>
      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right;">$vatStr</td>
      <td style="padding: 10px 14px; border: 1px solid #e0e0e0; text-align: right;">$netStr</td>
    </tr>
''');
  }

  sb.write('''
    <tr style="background-color: #ffffff; font-weight: bold; border-top: 2px solid #90caf9;">
      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: left;"></td>
      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: right;"></td>  
      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: left;"></td>
      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: left;"></td>
      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: right;"></td>
      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: right;"></td>
      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: right;"></td>
      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: right; color: #1e3a8a;">TOTAL:</td>
      <td style="padding: 12px 14px; border: 1px solid #e0e0e0; text-align: right; color: #1e3a8a;">${totalNetAmount.toStringAsFixed(2)}</td>
    </tr>
  </tbody>
</table>
''');

  final String htmlText = sb.toString();

  final tsvSb = StringBuffer();
  tsvSb.writeln(
      'S.No\tItem Name\tMode of Sale\tQty\tPrice\tUnit Price\tTaxable Amount\tVAT\tNet');
  for (int i = 0; i < itemDetails.length; i++) {
    final data = itemDetails[i];
    final String customerPriceStr =
        (data['customerPrice'] == null || data['customerPrice'] == 0)
            ? '-'
            : (data['customerPrice'] as double).toStringAsFixed(2);
    final String priceStr =
        data['price'] == 0 ? '-' : data['price'].toStringAsFixed(2);
    final String taxableStr =
        data['taxable'] == 0 ? '-' : data['taxable'].toStringAsFixed(2);
    final String vatStr =
        data['vat'] == 0 ? '-' : data['vat'].toStringAsFixed(2);
    final String netStr =
        data['net'] == 0 ? '-' : data['net'].toStringAsFixed(2);
    tsvSb.writeln(
        '${i + 1}\t${data['item'] ?? ''}\t${data['mode'] ?? ''}\t${data['qty']}\t$customerPriceStr\t$priceStr\t$taxableStr\t$vatStr\t$netStr');
  }
  tsvSb.writeln('\t\t\t\t\t\tTOTAL:\t${totalNetAmount.toStringAsFixed(2)}');
  final String plainText = tsvSb.toString();

  const jsCode = r'''
    window.copyHtmlToClipboard = function(htmlText, plainText) {
      if (navigator.clipboard && window.ClipboardItem) {
        const htmlBlob = new Blob([htmlText], { type: 'text/html' });
        const textBlob = new Blob([plainText], { type: 'text/plain' });
        const item = new ClipboardItem({
          'text/html': htmlBlob,
          'text/plain': textBlob
        });
        navigator.clipboard.write([item]).then(function() {
          console.log('HTML copy successful');
        }).catch(function(err) {
          console.error('navigator.clipboard failed', err);
          fallback(htmlText);
        });
      } else {
        fallback(htmlText);
      }

      function fallback(html) {
        const container = document.createElement('div');
        container.innerHTML = html;
        container.style.position = 'fixed';
        container.style.pointerEvents = 'none';
        container.style.opacity = '0';
        document.body.appendChild(container);

        const range = document.createRange();
        range.selectNode(container);
        const selection = window.getSelection();
        selection.removeAllRanges();
        selection.addRange(range);

        try {
          document.execCommand('copy');
          console.log('Fallback copy successful');
        } catch (e) {
          console.error('Fallback copy failed', e);
        }
        selection.removeAllRanges();
        document.body.removeChild(container);
      }
    };
  ''';

  try {
    js.context.callMethod('eval', [jsCode]);
    js.context.callMethod('copyHtmlToClipboard', [htmlText, plainText]);
  } catch (e) {
    Clipboard.setData(ClipboardData(text: plainText));
  }
}
