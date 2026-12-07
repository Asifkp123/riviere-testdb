import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';
import '../Controllers/casher_controller.dart';
import '../Services/cashier_sales_excel_helper.dart';
import '../models/searchRoute_Model.dart';

class SalesByCardForCashier extends StatefulWidget {
  final String fromWhere;
  final SearchRouteAndSEModel? item;
  const SalesByCardForCashier({super.key, required this.fromWhere, this.item});

  @override
  State<SalesByCardForCashier> createState() => _SalesByCardForCashierState();
}

class _SalesByCardForCashierState extends State<SalesByCardForCashier> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Provider.of<CashierProvider>(context, listen: false).resetCardTypeFilter();
      }
    });
  }

  List<Map<String, dynamic>> getFilteredList(List list) =>
      Provider.of<CashierProvider>(context, listen: false).getFilteredSalesByCardList(list);

  @override
  Widget build(BuildContext context) {
    print("from where in sales by card screen is ${widget.fromWhere}");
    return LayoutBuilder(
      builder: (context,BoxConstraints constraints) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child:Column(
                children: [
                  Row(
                    children: [
                      Consumer2<HeadCashierDashboardScreenProvider,DashboardScreenProvider>(
                          builder: (context21,hcDPro,dashPro,child) {
                            return InkWell(
                              onTap: () {
                                if(widget.fromWhere=="CASHIER"){
                                  back(context);
                                }  else if(widget.fromWhere=="HC"){
                                  hcDPro.showSalesByCashScreenHCBck();
                                }else if(widget.fromWhere=="FINANCE"){
                                  dashPro.backSale();
                                }else if(widget.fromWhere=="BM"||widget.fromWhere=="GM"){
                                  back(context);
                                }else if(widget.fromWhere=="sale"){
                                  back(context);
                                }
                                else{
                                  hcDPro.showBackHeadCashierInfo();
                                }

                              },
                              child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                            );
                          }
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Sales By Card',
                        fontSize: 16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      const Spacer(),
                      // ========== MODERN FILTER DROPDOWN ==========
                      Container(
                        width: 220,
                        height: 38,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFE0E0E0)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.06),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Consumer<CashierProvider>(
                          builder: (context, cashierPro, _) {
                            return FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                              future: cashierPro.cardTypesFuture,
                              builder: (context, snapshot) {
                                List<String> filterOptions = ['All'];
                                if (snapshot.hasData && snapshot.data?.data() != null) {
                                  final data = snapshot.data!.data()!;
                                  if (data['CARD'] != null && data['CARD'] is List) {
                                    filterOptions = ['All', ...List<String>.from(data['CARD'])];
                                  }
                                }
                                if (!filterOptions.contains(cashierPro.selectedSalesByCardType)) {
                                  filterOptions.add(cashierPro.selectedSalesByCardType);
                                }
                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: cashierPro.selectedSalesByCardType,
                                    isExpanded: true,
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down_rounded,
                                      color: Color(0xFF6B7280),
                                      size: 22,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF111111),
                                    ),
                                    dropdownColor: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    items: filterOptions.map((String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(
                                          value,
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: cashierPro.selectedSalesByCardType == value ? FontWeight.w600 : FontWeight.w400,
                                            color: cashierPro.selectedSalesByCardType == value
                                                ? const Color(0xFFEC4899)
                                                : const Color(0xFF111111),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (String? newValue) {
                                      cashierPro.setSelectedSalesByCardType(newValue ?? 'All');
                                    },
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),

                      sizedBoxWT10,
                      InkWell(
                        onTap: () async {
                          List<Map<String, dynamic>> listData;
                          if (widget.fromWhere == "FINANCE" ||
                              widget.fromWhere == "BM" ||
                              widget.fromWhere == "GM") {
                            final fmPro = Provider.of<FinanaceManagerMainProvider>(
                                    context,
                                    listen: false);
                            if (fmPro.hasMorePaymentTypes &&
                                fmPro.currentPaymentStartDate != null &&
                                fmPro.currentPaymentEndDate != null) {
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (ctx) => const Center(
                                  child: CircularProgressIndicator(
                                      color: Color(0xff238D3E)),
                                ),
                              );
                              listData = await fmPro.fetchAllCustomersForExcel(
                                firstDate: fmPro.currentPaymentStartDate!,
                                endDate: fmPro.currentPaymentEndDate!,
                                fromWhere: fmPro.currentPaymentType,
                                regionId: fmPro.currentPaymentRegionId,
                              );
                              if (context.mounted) Navigator.pop(context);
                            } else {
                              listData = fmPro.customersByPaymentTypeList;
                            }
                          } else if (widget.fromWhere == "sale") {
                            listData = Provider.of<HeadCashierMainProvider>(
                                    context,
                                    listen: false)
                                .customersByPaymentTypeList;
                          } else {
                            listData = Provider.of<CashierProvider>(
                                    context,
                                    listen: false)
                                .customersByPaymentTypeList;
                          }
                          CashierSalesExcelHelper.exportSalesByCardExcel(
                              getFilteredList(listData));
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xff238D3E)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                "assets/web/images/excel icon.png",
                                height: 20,
                                width: 20,
                                color: const Color(0xff238D3E),
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.download,
                                    color: Color(0xff238D3E),
                                    size: 20,
                                  );
                                },
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: "Download Excel",
                                fontSize: 14,
                                fontweight: wt600,
                                color: const Color(0xff238D3E),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,

                  Expanded(
                    child: Row(
                      children: [

                        constraints.maxWidth>1000? Expanded(
                          flex: 1,
                          child: _buildSummarySection(),
                        ):_buildSummarySection(),

                        sizedBoxWT10,

                        Expanded(
                          flex: 4,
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
                                Expanded(child: _buildMainTableSection(context))
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
          ),
        );
      }
    );
  }
  Widget _buildSummarySection() {
    return Container(
      width: 230,
      margin: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: blue8ED0,
                ),
                child: Image.asset(
                  'assets/images/cashierRoute.png',
                ),
              ),
              sizedBoxWT5,
              Consumer<CashierProvider>(
                builder: (context32, cashierPro, child) {
                  return Expanded(                          // ← add this
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Text_Widget(
                        text: cashierPro.searchStaffRoute.isNotEmpty
                            ? cashierPro.searchStaffRoute.join(',')
                            : '',
                        fontSize: 14,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  );
                },
              )
            ],
          ),
          sizedBoxHT10,
          _buildSalesByCardHeader(),
          sizedBoxHT10,
          widget.fromWhere=="DASHBOARD"||widget.fromWhere=="FINANCE"|| widget.fromWhere=="BM" ||widget.fromWhere=="GM"|| widget.fromWhere=="sale"?
          const SizedBox():
          widget.fromWhere=="HC"?
          Consumer<HeadCashierMainProvider>(
              builder: (context32,cashierPro,child) {
                return _buildSalesmanCard(
                  cashierPro.isSearchingExecutive
                      ? 'Sales Executive'
                      : cashierPro.isSearchingSalesman
                      ? 'Salesman'
                      : cashierPro.isSearchingDriver
                      ? 'Driver'
                      : cashierPro.searchText,   // default
                  cashierPro.selectedStaffName ?? '',
                  Colors.black,
                );

              }
          ):
          Consumer<CashierProvider>(
              builder: (context32,cashierPro,child) {
                return cashierPro.isRouteReportSelected?const SizedBox():_buildSalesmanCard(
                  cashierPro.searchStaffType,   // default
                  cashierPro.searchStaffName ?? '',
                  Colors.black,
                );

              }
          ),
          Consumer<CashierProvider>(
            builder: (ctx, cashierPro, child) {
              if (cashierPro.isRouteReportSelected) return const SizedBox.shrink();
              if (widget.fromWhere != "CASHIER") return const SizedBox.shrink();

              return Column(
                children: [
                  sizedBoxHT10,
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(13),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          offset: const Offset(0, 4),
                          blurRadius: 10,
                          spreadRadius: -2,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Excess Card → Cash",
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: grey5454,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: cashierPro.cardExcessAmountCt,
                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(7),
                                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                                ],
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: black1111,
                                ),
                                decoration: InputDecoration(
                                  isDense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 8),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(color: Colors.grey.shade300),
                                  ),
                                  hintText: "Enter amount",
                                  hintStyle: GoogleFonts.poppins(
                                      fontSize: 12, color: grey5454),
                                  suffixText: "AED",
                                  suffixStyle: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: grey5454,
                                  ),
                                ),
                                onChanged: (val) =>
                                    cashierPro.validateAndSetCardExcess(val, ctx),
                              ),
                            ),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () async {
                                if (cashierPro.cardExcessAmountCt.text.trim().isEmpty) return;
                                showDialog(
                                  context: ctx,
                                  barrierDismissible: false,
                                  builder: (context) => const Center(
                                    child: CircularProgressIndicator(color: blue2C3F),
                                  ),
                                );
                                final bool success = await cashierPro.submitCardExcessToCash(
                                  cashierPro.selectedCashierDateTime, widget.item
                                );
                                if (ctx.mounted) Navigator.pop(ctx);
                                if (success && ctx.mounted) {
                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                    SnackBar(
                                      content: Center(
                                        child: Text(
                                          "Transfer successful",
                                          style: GoogleFonts.poppins(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                      backgroundColor: Colors.green,
                                      duration: const Duration(seconds: 2),
                                    ),
                                  );
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: blue2C3F,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  "Submit",
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSalesmanCard(String title, String value, Color valueColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: _buildBoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 12,
                fontWeight: wt500,
                color: grey5454,
              ),
            )
          ),
          sizedBoxHT3,
          Text(
            value,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: 14,
                fontWeight: wt500,
                color: valueColor,
              ),
            )
          ),
        ],
      ),
    );
  }

  Widget _buildSalesByCardHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(13),
        image: const DecorationImage(
          image: AssetImage('assets/images/Component 22.png'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 16),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFEBEBEB),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/finantialManager/salesbycard.png', scale: 4),
                 sizedBoxWT8,
                  Text(
                    'Sales By Card',
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: wt600,
                          color: black1111
                      )
                    ),
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT15,
          widget.fromWhere == "HC"
              ? Consumer2<HeadCashierMainProvider, CashierProvider>(
            builder: (context, hcProvider, cashierPro, child) {
              final filtered = cashierPro.getFilteredSalesByCardList(hcProvider.customersByPaymentTypeList);
              final count = cashierPro.selectedSalesByCardType == 'All'
                  ? '${hcProvider.salesByCardCount}'
                  : '${filtered.length}';
              final amount = cashierPro.selectedSalesByCardType == 'All'
                  ? '${hcProvider.salesByCard}'
                  : amountFormat(filtered.fold<double>(0.0, (acc, item) => acc + ((item['totalAmount'] ?? 0) as num).toDouble()));
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn(count, 'Count'),
                  _buildSummaryColumn('$amount AED', 'Payments'),
                ],
              );
            },
          ): widget.fromWhere=="FINANCE" || widget.fromWhere=="BM" || widget.fromWhere=="GM"
              ? Consumer2<FinanaceManagerMainProvider, CashierProvider>(
            builder: (context, hcProvider, cashierPro, child) {
              final filtered = cashierPro.getFilteredSalesByCardList(hcProvider.customersByPaymentTypeList);
              final count = cashierPro.selectedSalesByCardType == 'All'
                  ? '${hcProvider.totalCountByCard}'
                  : '${filtered.length}';
              final amount = cashierPro.selectedSalesByCardType == 'All'
                  ? '${hcProvider.totalSalesByCardAmount}'
                  : amountFormat(filtered.fold<double>(0.0, (acc, item) => acc + ((item['totalAmount'] ?? 0) as num).toDouble()));
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn(count, 'Count'),
                  _buildSummaryColumn('$amount AED', 'Payments'),
                ],
              );
            },
          ):
          widget.fromWhere=="sale"
              ? Consumer2<HeadCashierMainProvider, CashierProvider>(
            builder: (context, hcProvider, cashierPro, child) {
              final filtered = cashierPro.getFilteredSalesByCardList(hcProvider.customersByPaymentTypeList);
              final count = cashierPro.selectedSalesByCardType == 'All'
                  ? '${hcProvider.totalCountByCard}'
                  : '${filtered.length}';
              final amount = cashierPro.selectedSalesByCardType == 'All'
                  ? amountFormat(hcProvider.totalSalesByCardAmount)
                  : amountFormat(filtered.fold<double>(0.0, (acc, item) => acc + ((item['totalAmount'] ?? 0) as num).toDouble()));
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn(count, 'Count'),
                  _buildSummaryColumn('$amount AED', 'Payments'),
                ],
              );
            },
          ):
          Consumer<CashierProvider>(
              builder: (context21,cashierPro,child) {
                final merged = _mergeDuplicateCancelLostRows(
                  cashierPro.customersByPaymentTypeList);
              final filtered = cashierPro.getFilteredSalesByCardList(merged);
                final count = cashierPro.selectedSalesByCardType == 'All'
                    ? '${cashierPro.totalCountByCard}'
                    : '${filtered.length}';
                final amount = cashierPro.selectedSalesByCardType == 'All'
                    ? amountFormat(cashierPro.totalSalesByCardAmount)
                    : amountFormat(filtered.fold<double>(0.0, (acc, item) => acc + ((item['totalAmount'] ?? 0) as num).toDouble()));
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn(count, 'Count'),
                    _buildSummaryColumn('$amount AED', 'Payments'),
                  ],
                );
              }
          ),
        ],
      ),
    );
  }
  Widget _buildSummaryColumn(String value, String label) {
    final isAED = value.contains('AED');
    return Column(
      children: [
        isAED
            ? RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: value.split(' ')[0],
                style:GoogleFonts.poppins(
                  textStyle:  const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: green7100,
                  )
                ),
              ),
              TextSpan(
                text: ' AED',
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: grey5454,
                  ),
                )
              ),
            ],
          ),
        )
            : Text(
          value,
          style:GoogleFonts.poppins(
            textStyle:  const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: green7100,
            )
          ),
        ),
       sizedBoxHT8,
        Text(
          label,
          style: GoogleFonts.poppins(
            textStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: grey5454,
            ),
          )
        ),
      ],
    );
  }

  BoxDecoration _buildBoxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          offset: const Offset(0, 4),
          blurRadius: 10,
          spreadRadius: -2,
        ),
      ],
    );
  }

  Widget _buildMainTableSection(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        _buildTableHeader(),
        widget.fromWhere == "FINANCE" || widget.fromWhere == "BM"||widget.fromWhere=="GM"
            ? Expanded(
          child: Consumer2<FinanaceManagerMainProvider, CashierProvider>(
            builder: (context34, fmPro, cashierPro, child) {
              final filtered = cashierPro.getFilteredSalesByCardList(fmPro.customersByPaymentTypeList);
              return filtered.isNotEmpty
                  ? NotificationListener<ScrollNotification>(
                      onNotification: (scrollInfo) {
                        if (scrollInfo.metrics.pixels >=
                                scrollInfo.metrics.maxScrollExtent - 300 &&
                            fmPro.hasMorePaymentTypes &&
                            !fmPro.isLoadingMorePaymentTypes) {
                          fmPro.loadMoreCustomersByPaymentType();
                        }
                        return false;
                      },
                      child: ListView.builder(
                        itemCount: filtered.length +
                            (fmPro.isLoadingMorePaymentTypes ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == filtered.length) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16.0),
                              child: Center(
                                child: CircularProgressIndicator(
                                    color: green7100),
                              ),
                            );
                          }
                          return _buildPaymentRow(
                              filtered[index],
                              index);
                        },
                      ),
                    )
                  : Container(
                height: height / 2,
                alignment: Alignment.center,
                child: Text_Widget(
                  text: "No Data found",
                  fontSize: font14,
                  fontweight: wt500,
                  color: Colors.black,
                ),
              );
            },
          ),
        ):
        widget.fromWhere == "sale"
            ? Expanded(
          child: Consumer2<HeadCashierMainProvider, CashierProvider>(
            builder: (context34, hcPro, cashierPro, child) {
              final filtered = cashierPro.getFilteredSalesByCardList(hcPro.customersByPaymentTypeList);
              return filtered.isNotEmpty
                  ? ListView.builder(
                itemCount:
                filtered.length,
                itemBuilder: (context, index) => _buildPaymentRow(
                    filtered[index],
                    index),
              )
                  : Container(
                height: height / 2,
                alignment: Alignment.center,
                child: Text_Widget(
                  text: "No Data found",
                  fontSize: font14,
                  fontweight: wt500,
                  color: Colors.black,
                ),
              );
            },
          ),
        )
            : Expanded(
          child: Consumer<CashierProvider>(
            builder: (context34, cashierPro, child) {
              final merged = _mergeDuplicateCancelLostRows(
                  cashierPro.customersByPaymentTypeList);
              final filtered = cashierPro.getFilteredSalesByCardList(merged);
              return filtered.isNotEmpty
                  ? ListView.builder(
                itemCount:
                filtered.length,
                itemBuilder: (context, index) => _buildPaymentRow(
                    filtered[index],
                    index),
              )
                  : Container(
                height: height / 2,
                alignment: Alignment.center,
                child: Text_Widget(
                  text: "No Data found",
                  fontSize: font14,
                  fontweight: wt500,
                  color: Colors.black,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  List<Map<String, dynamic>> _mergeDuplicateCancelLostRows(
      List<Map<String, dynamic>> list) {
    final List<Map<String, dynamic>> mergedList = [];
    final Map<String, int> anyRowIndexById = {};
    final Map<String, int> serviceRowIndexById = {};

    double toDouble(dynamic val) {
      if (val is num) return val.toDouble();
      return double.tryParse(val?.toString() ?? '') ?? 0.0;
    }

    String resolveCustKey(Map<String, dynamic> item) {
      String custId = (item['customer id'] ?? '').toString().trim();
      if (custId.isEmpty) {
        custId = (item['customer code'] ?? item['CUSTOMER_CODE'] ?? '')
            .toString()
            .trim();
      }
      if (custId.isEmpty) {
        final name = (item['customer name'] ?? '').toString().trim();
        final phone = (item['customer phone'] ?? '').toString().trim();
        if (name.isNotEmpty || phone.isNotEmpty) {
          custId = '${name}_$phone';
        }
      }
      return custId;
    }

    void mergeInto(int targetIdx, Map<String, dynamic> source) {
      final Map<String, dynamic> existing =
          Map<String, dynamic>.from(mergedList[targetIdx]);
      final List<Map<String, dynamic>> existingProducts =
          List<Map<String, dynamic>>.from(existing['products'] ?? []);
      final List<Map<String, dynamic>> newProducts =
          List<Map<String, dynamic>>.from(source['products'] ?? []);

      for (final np in newProducts) {
        final bool alreadyExists = existingProducts.any((ep) =>
            (ep['productName'] ?? '') == (np['productName'] ?? '') &&
            toDouble(ep['price']) == toDouble(np['price']) &&
            toDouble(ep['qty']) == toDouble(np['qty']));
        if (!alreadyExists) {
          existingProducts.add(np);
        }
      }

      existing['products'] = existingProducts;
      final double oldAmt = toDouble(existing['totalAmount']);
      final double newAmt = toDouble(source['totalAmount']);
      if (newAmt > oldAmt) {
        existing['totalAmount'] = newAmt;
      }
      if ((existing['billId'] ?? '').toString().trim().isEmpty &&
          (source['billId'] ?? '').toString().trim().isNotEmpty) {
        existing['billId'] = source['billId'];
      }
      mergedList[targetIdx] = existing;
    }

    for (final item in list) {
      final String billId = (item['billId'] ?? '').toString().trim();
      final bool isServiceRow = billId.isEmpty;
      final String custId = resolveCustKey(item);

      if (custId.isEmpty) {
        mergedList.add(item);
        continue;
      }

      if (!isServiceRow) {
        if (serviceRowIndexById.containsKey(custId)) {
          mergeInto(serviceRowIndexById[custId]!, item);
          serviceRowIndexById.remove(custId);
        } else {
          anyRowIndexById[custId] = mergedList.length;
          mergedList.add(Map<String, dynamic>.from(item));
        }
        continue;
      }

      if (anyRowIndexById.containsKey(custId)) {
        mergeInto(anyRowIndexById[custId]!, item);
      } else {
        final int idx = mergedList.length;
        anyRowIndexById[custId] = idx;
        serviceRowIndexById[custId] = idx;
        mergedList.add(Map<String, dynamic>.from(item));
      }
    }
    return mergedList;
  }

  Widget _buildTableHeader() {
    const headers = [
      'SL No.',
      'Customer Name',
      'Route',
      'Mobile number',
      'Customer Code',
      'Product',
      'Price',
      'Qty',
      'Amount',
      'Payment Method',
      'Time'
    ];

    final flexMap = {
      'SL No.': 0.6,
      'Customer Name': 2,
      'Route': 1.2,
      'Mobile number': 1.5,
      'Customer Code': 1.2,
      'Product': 2.4,
      'Price': 1,
      'Qty': 0.8,
      'Amount': 1.2,
      'Payment Method': 1.4,
      'Time': 1.2,
    };

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Row(
        children: headers.map((header) {
          final flex = flexMap[header] ?? 1;
          final isLeftAlign = ['Customer Name', 'Product'].contains(header);
          final isRightAlign = ['Price', 'Amount'].contains(header);

          return Expanded(
            flex: (flex * 10).round(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Align(
                alignment: isLeftAlign
                    ? Alignment.centerLeft
                    : (isRightAlign ? Alignment.centerRight : Alignment.center),
                child: Text(
                  header,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, dynamic> row, int index) {
    List<Map<String, dynamic>> productList = [];
    if (row['products'] != null && row['products'] is List) {
      productList = List<Map<String, dynamic>>.from(row['products']);
    }

    if (productList.isEmpty) {
      productList.add({'productName': '-', 'price': 0.0, 'qty': 0});
    }

    String cardType = '';
    void checkAndSet(dynamic val) {
      if (cardType.isNotEmpty) return;
      if (val == null) return;
      if (val is Map) {
        final t = val['TYPE'] ?? val['type'] ?? val['NAME'] ?? val['name'];
        if (t != null && t.toString().trim().isNotEmpty) {
          cardType = t.toString().trim();
        }
      } else if (val.toString().trim().isNotEmpty && val.toString().trim() != '-') {
        cardType = val.toString().trim();
      }
    }

    checkAndSet(row['cardType']);
    checkAndSet(row['card_type']);
    checkAndSet(row['CARD_TYPE']);
    checkAndSet(row['paymentMethod']);
    checkAndSet(row['payment_method']);
    checkAndSet(row['PAYMENT_METHOD']);
    checkAndSet(row['cardPaymentType']);
    checkAndSet(row['card_payment_type']);
    checkAndSet(row['bankType']);
    checkAndSet(row['BANK_TYPE']);
    checkAndSet(row['type']);
    checkAndSet(row['TYPE']);

    final isEvenRow = index % 2 == 0;

    return Container(
      color: isEvenRow ? Colors.grey.shade50 : Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // 👈 Aligns all cells to top
        children: [
          _buildTopAlignedCell(iText: ['${index + 1}'], flex: 0.6, center: true),
          _buildTopAlignedCell(iText: [row['customer name'] ?? ''], flex: 2, left: true),
          _buildTopAlignedCell(iText: [row['route'] ?? ''], flex: 1.2, center: true),
          _buildTopAlignedCell(iText: [row['customer phone'] ?? ''], flex: 1.5, center: true),
          _buildTopAlignedCell(
              iText: [(((row['customer code'] ?? row['CUSTOMER_CODE'] ?? '').toString().trim().isNotEmpty) ? (row['customer code'] ?? row['CUSTOMER_CODE']).toString().trim() : '-')],
              flex: 1.2,
              center: true),

          // Product (multi-line)
          _buildTopAlignedCell(
            iText: productList.map<String>((p) => p['productName']?.toString() ?? '-').toList(),
            flex: 2.4,
            left: true,
          ),

          // Price (multi-line, right aligned)
          _buildTopAlignedCell(
            iText: productList
                .map<String>((p) => '${(double.tryParse(p['price']?.toString() ?? '') ?? (p['price'] is num ? (p['price'] as num).toDouble() : 0.0)).toStringAsFixed(2)} AED')
                .toList(),
            flex: 1,
            right: true,
          ),

          // Qty (multi-line, center)
          _buildTopAlignedCell(
            iText: productList.map<String>((p) => (p['qty'] ?? 0).toString()).toList(),
            flex: 0.8,
            center: true,
          ),

          // Amount (only once)
          _buildTopAlignedCell(
            iText: ['${(double.tryParse(row['totalAmount']?.toString() ?? '') ?? (row['totalAmount'] is num ? (row['totalAmount'] as num).toDouble() : 0.0)).toStringAsFixed(2)} AED'],
            flex: 1.2,
            right: true,
          ),

          // Payment Method (only once)
          _buildTopAlignedCell(
            iText: [cardType.isNotEmpty ? cardType : '-'],
            flex: 1.4,
            center: true,
          ),

          // Time (only once)
          _buildTopAlignedCell(
            iText: [row['time']?.toString() ?? ''],
            flex: 1.2,
            center: true,
          ),
        ],
      ),
    );
  }

  /// 🔹 Common reusable cell widget for top-aligned, multi-line data
  Widget _buildTopAlignedCell({
    required List<String> iText,
    required double flex,
    bool left = false,
    bool center = false,
    bool right = false,
  }) {
    return Expanded(
      flex: (flex * 10).round(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          crossAxisAlignment: left
              ? CrossAxisAlignment.start
              : (right ? CrossAxisAlignment.end : CrossAxisAlignment.center),
          mainAxisAlignment: MainAxisAlignment.start, // 👈 top-aligned
          children: iText
              .map(
                (t) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 1),
              child: Text(
                t,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          )
              .toList(),
        ),
      ),
    );
  }



}
class SalesByOnlineForCashier extends StatefulWidget {
  final String fromWhere;
  const SalesByOnlineForCashier({super.key, required this.fromWhere});

  @override
  State<SalesByOnlineForCashier> createState() => _SalesByOnlineForCashierState();
}

class _SalesByOnlineForCashierState extends State<SalesByOnlineForCashier> {
  String selectedType = 'All';
  List<String> filterOptions = ['All', 'Payment Link', 'Insta Shop', 'Bank Transfer'];

  List<Map<String, dynamic>> getFilteredList(List list) {
    if (selectedType == 'All') return List<Map<String, dynamic>>.from(list);
    return list
        .where((item) =>
            (item['paymentMethod'] ?? item['payment_method'] ?? '').toString() ==
            selectedType)
        .toList()
        .cast<Map<String, dynamic>>();
  }

  @override
  void initState() {
    super.initState();
    _fetchOnlineTypes();
  }

  Future<void> _fetchOnlineTypes() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('PAYMENT_TYPES')
          .doc('PAYMENT_TYPES')
          .get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        if (data['ONLINE'] != null && data['ONLINE'] is List) {
          final List<String> onlineList = List<String>.from(data['ONLINE']);
          if (mounted && onlineList.isNotEmpty) {
            setState(() {
              filterOptions = ['All', ...onlineList];
            });
          }
        }
      }
    } catch (e) {
      print("Error fetching online payment types: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, BoxConstraints constraints) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () => back(context),
                      child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                    ),
                    sizedBoxWT10,
                    Text_Widget(
                      text: 'Online Payments',
                      fontSize: 16,
                      fontweight: wt600,
                      color: black1111,
                    ),
                    const Spacer(),
                    // ========== MODERN FILTER DROPDOWN ==========
                    Container(
                      width: 220,
                      height: 38,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE0E0E0)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedType,
                          isExpanded: true,
                          icon: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: Color(0xFF6B7280),
                            size: 22,
                          ),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF111111),
                          ),
                          dropdownColor: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          items: filterOptions.map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: selectedType == value ? FontWeight.w600 : FontWeight.w400,
                                  color: selectedType == value
                                      ? const Color(0xFFEC4899)
                                      : const Color(0xFF111111),
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedType = newValue ?? 'All';
                            });
                          },
                        ),
                      ),
                    ),
                    sizedBoxWT10,
                    // ========== DOWNLOAD EXCEL BUTTON ==========
                    InkWell(
                      onTap: () {
                        final List<Map<String, dynamic>> listData;
                        if (widget.fromWhere == "FINANCE" ||
                            widget.fromWhere == "BM" ||
                            widget.fromWhere == "GM" ||
                            widget.fromWhere == "FM") {
                          listData = Provider.of<FinanaceManagerMainProvider>(
                                  context,
                                  listen: false)
                              .customersByPaymentTypeList;
                        } else if (widget.fromWhere == "sale" ||
                            widget.fromWhere == "HC") {
                          listData = Provider.of<HeadCashierMainProvider>(
                                  context,
                                  listen: false)
                              .customersByPaymentTypeList;
                        } else {
                          listData = Provider.of<CashierProvider>(
                                  context,
                                  listen: false)
                              .customersByPaymentTypeList;
                        }
                        CashierSalesExcelHelper.exportSalesByOnlineExcel(
                            getFilteredList(listData));
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xff238D3E)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              "assets/web/images/excel icon.png",
                              height: 20,
                              width: 20,
                              color: const Color(0xff238D3E),
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.download,
                                  color: Color(0xff238D3E),
                                  size: 20,
                                );
                              },
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "Download Excel",
                              fontSize: 14,
                              fontweight: wt600,
                              color: const Color(0xff238D3E),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,

                Expanded(
                  child: Row(
                    children: [
                      constraints.maxWidth > 1000
                          ? Expanded(flex: 1, child: _buildSummarySection())
                          : _buildSummarySection(),
                      sizedBoxWT10,
                      Expanded(
                        flex: 4,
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
                              Expanded(child: _buildMainTableSection(context)),
                            ],
                          ),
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
    );
  }

  Widget _buildSummarySection() {
    return Container(
      width: 230,
      margin: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: blue8ED0,
                ),
                child: Image.asset('assets/images/cashierRoute.png'),
              ),
              sizedBoxWT5,
              Consumer<CashierProvider>(
                builder: (context32, cashierPro, child) {
                  return Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Text_Widget(
                        text: cashierPro.searchStaffRoute.isNotEmpty
                            ? cashierPro.searchStaffRoute.join(',')
                            : '',
                        fontSize: 14,
                        fontweight: wt600,
                        color: black1111,
                      ),
                    ),
                  );
                },
              )
            ],
          ),
          sizedBoxHT10,
          _buildOnlineHeader(),
          sizedBoxHT10,
          widget.fromWhere == "HC" ||
                  widget.fromWhere == "BM" ||
                  widget.fromWhere == "GM" ||
                  widget.fromWhere == "FINANCE" ||
                  widget.fromWhere == "FM"
              ? const SizedBox()
              :
          Consumer<CashierProvider>(
            builder: (context32, cashierPro, child) {
              return cashierPro.isRouteReportSelected
                  ? const SizedBox()
                  : _buildSalesmanCard(
                cashierPro.searchStaffType,
                cashierPro.searchStaffName ?? '',
                Colors.black,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSalesmanCard(String title, String value, Color valueColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 4),
            blurRadius: 10,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 12, fontWeight: wt500, color: grey5454)),
          sizedBoxHT3,
          Text(value, style: TextStyle(fontSize: 14, fontWeight: wt500, color: valueColor)),
        ],
      ),
    );
  }

  Widget _buildOnlineHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(13),
        image: const DecorationImage(
          image: AssetImage('assets/images/Component 22.png'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 16),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFEBEBEB),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.account_balance, size: 18, color: pink1fFA0),
                  const SizedBox(width: 8),
                  Text(
                    'Online Payments',
                    style: TextStyle(fontSize: 14, fontWeight: wt600, color: black1111),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          widget.fromWhere == "HC"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context, hcProvider, child) {
              final filtered = getFilteredList(hcProvider.customersByPaymentTypeList);
              final count = selectedType == 'All'
                  ? '${hcProvider.totalCountByOnline}'
                  : '${filtered.length}';
              final amount = selectedType == 'All'
                  ? '${hcProvider.totalSalesByOnlineAmount}'
                  : amountFormat(filtered.fold<double>(0.0, (acc, item) => acc + ((item['totalAmount'] ?? 0) as num).toDouble()));
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn(count, 'Count'),
                  _buildSummaryColumn('$amount AED', 'Payments'),
                ],
              );
            },
          ):
          widget.fromWhere == "BM" ||
                  widget.fromWhere == "GM" ||
                  widget.fromWhere == "FINANCE" ||
                  widget.fromWhere == "FM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context, hcProvider, child) {
              final filtered = getFilteredList(hcProvider.customersByPaymentTypeList);
              final count = selectedType == 'All'
                  ? '${hcProvider.totalCountByOnline}'
                  : '${filtered.length}';
              final amount = selectedType == 'All'
                  ? '${hcProvider.totalSalesByOnlineAmount}'
                  : amountFormat(filtered.fold<double>(0.0, (acc, item) => acc + ((item['totalAmount'] ?? 0) as num).toDouble()));
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn(count, 'Count'),
                  _buildSummaryColumn('$amount AED', 'Payments'),
                ],
              );
            },
          ):
          Consumer<CashierProvider>(
            builder: (context21, cashierPro, child) {
              final filtered = getFilteredList(cashierPro.customersByPaymentTypeList);
              final count = selectedType == 'All'
                  ? '${cashierPro.totalCountByOnline}'
                  : '${filtered.length}';
              final amount = selectedType == 'All'
                  ? amountFormat(cashierPro.totalSalesByOnlineAmount)
                  : amountFormat(filtered.fold<double>(0.0, (acc, item) => acc + ((item['totalAmount'] ?? 0) as num).toDouble()));
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn(count, 'Count'),
                  _buildSummaryColumn('$amount AED', 'Payments'),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryColumn(String value, String label) {
    final isAED = value.contains('AED');
    return Column(
      children: [
        isAED
            ? RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: value.split(' ')[0],
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: pink1fFA0),
              ),
              const TextSpan(
                text: ' AED',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: grey5454),
              ),
            ],
          ),
        )
            : Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: pink1fFA0)),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: grey5454)),
      ],
    );
  }

  Widget _buildMainTableSection(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        _buildTableHeader(),
        widget.fromWhere == "HC"
            ? Expanded(
          child: Consumer<HeadCashierMainProvider>(
            builder: (context34, cashierPro, child) {
              final merged = _mergeDuplicateCancelLostRows(
                  cashierPro.customersByPaymentTypeList);
              final filtered = getFilteredList(merged);
              return filtered.isNotEmpty          // ★ FIXED
                  ? ListView.builder(
                itemCount: filtered.length,       // ★ FIXED
                itemBuilder: (context, index) =>
                    _buildPaymentRow(filtered[index], index),
              )
                  : Container(
                height: height / 2,
                alignment: Alignment.center,
                child: Text_Widget(text: "No Data found", fontSize: font14, fontweight: wt500, color: Colors.black),
              );
            },
          ),
        )
            :
        widget.fromWhere == "BM" ||
                widget.fromWhere == "GM" ||
                widget.fromWhere == "FINANCE" ||
                widget.fromWhere == "FM"
            ? Expanded(
          child: Consumer<FinanaceManagerMainProvider>(
            builder: (context34, cashierPro, child) {
              final filtered = getFilteredList(cashierPro.customersByPaymentTypeList);
              return filtered.isNotEmpty          // ★ FIXED
                  ? ListView.builder(
                itemCount: filtered.length,       // ★ FIXED
                itemBuilder: (context, index) =>
                    _buildPaymentRow(filtered[index], index),
              )
                  : Container(
                height: height / 2,
                alignment: Alignment.center,
                child: Text_Widget(text: "No Data found", fontSize: font14, fontweight: wt500, color: Colors.black),
              );
            },
          ),
        ):
        Expanded(
          child: Consumer<CashierProvider>(
            builder: (context34, cashierPro, child) {
              final merged = _mergeDuplicateCancelLostRows(
                  cashierPro.customersByPaymentTypeList);
              final filtered = getFilteredList(merged);
              return filtered.isNotEmpty          // ★ FIXED
                  ? ListView.builder(
                itemCount: filtered.length,       // ★ FIXED
                itemBuilder: (context, index) =>
                    _buildPaymentRow(filtered[index], index),
              )
                  : Container(
                height: height / 2,
                alignment: Alignment.center,
                child: Text_Widget(text: "No Data found", fontSize: font14, fontweight: wt500, color: Colors.black),
              );
            },
          ),
        ),
      ],
    );
  }

  List<Map<String, dynamic>> _mergeDuplicateCancelLostRows(
      List<Map<String, dynamic>> list) {
    final List<Map<String, dynamic>> mergedList = [];
    final Map<String, int> anyRowIndexById = {};
    final Map<String, int> serviceRowIndexById = {};

    double toDouble(dynamic val) {
      if (val is num) return val.toDouble();
      return double.tryParse(val?.toString() ?? '') ?? 0.0;
    }

    String resolveCustKey(Map<String, dynamic> item) {
      String custId = (item['customer id'] ?? '').toString().trim();
      if (custId.isEmpty) {
        custId = (item['customer code'] ?? item['CUSTOMER_CODE'] ?? '')
            .toString()
            .trim();
      }
      if (custId.isEmpty) {
        final name = (item['customer name'] ?? '').toString().trim();
        final phone = (item['customer phone'] ?? '').toString().trim();
        if (name.isNotEmpty || phone.isNotEmpty) {
          custId = '${name}_$phone';
        }
      }
      return custId;
    }

    void mergeInto(int targetIdx, Map<String, dynamic> source) {
      final Map<String, dynamic> existing =
          Map<String, dynamic>.from(mergedList[targetIdx]);
      final List<Map<String, dynamic>> existingProducts =
          List<Map<String, dynamic>>.from(existing['products'] ?? []);
      final List<Map<String, dynamic>> newProducts =
          List<Map<String, dynamic>>.from(source['products'] ?? []);

      for (final np in newProducts) {
        final bool alreadyExists = existingProducts.any((ep) =>
            (ep['productName'] ?? '') == (np['productName'] ?? '') &&
            toDouble(ep['price']) == toDouble(np['price']) &&
            toDouble(ep['qty']) == toDouble(np['qty']));
        if (!alreadyExists) {
          existingProducts.add(np);
        }
      }

      existing['products'] = existingProducts;
      final double oldAmt = toDouble(existing['totalAmount']);
      final double newAmt = toDouble(source['totalAmount']);
      if (newAmt > oldAmt) {
        existing['totalAmount'] = newAmt;
      }
      if ((existing['billId'] ?? '').toString().trim().isEmpty &&
          (source['billId'] ?? '').toString().trim().isNotEmpty) {
        existing['billId'] = source['billId'];
      }
      mergedList[targetIdx] = existing;
    }

    for (final item in list) {
      final String billId = (item['billId'] ?? '').toString().trim();
      final bool isServiceRow = billId.isEmpty;
      final String custId = resolveCustKey(item);

      if (custId.isEmpty) {
        mergedList.add(item);
        continue;
      }

      if (!isServiceRow) {
        if (serviceRowIndexById.containsKey(custId)) {
          mergeInto(serviceRowIndexById[custId]!, item);
          serviceRowIndexById.remove(custId);
        } else {
          anyRowIndexById[custId] = mergedList.length;
          mergedList.add(Map<String, dynamic>.from(item));
        }
        continue;
      }

      if (anyRowIndexById.containsKey(custId)) {
        mergeInto(anyRowIndexById[custId]!, item);
      } else {
        final int idx = mergedList.length;
        anyRowIndexById[custId] = idx;
        serviceRowIndexById[custId] = idx;
        mergedList.add(Map<String, dynamic>.from(item));
      }
    }
    return mergedList;
  }

  Widget _buildTableHeader() {
    const headers = [
      'SL No.',
      'Customer Name',
      'Route',
      'Mobile number',
      'Customer Code',
      'Product',
      'Price',
      'Qty',
      'Amount',
      'Payment Method',
      'Reference Code',
      'Confirmed Reference Code',
      'Payment Status',
      'Time'
    ];

    final flexMap = {
      'SL No.': 0.6,
      'Customer Name': 2.0,
      'Route': 1.2,
      'Mobile number': 1.5,
      'Customer Code': 1.2,
      'Product': 2.0,
      'Price': 1.0,
      'Qty': 0.8,
      'Amount': 1.2,
      'Payment Method': 1.5,
      'Reference Code': 1.5,
      'Confirmed Reference Code': 1.5,
      'Payment Status': 1.4,
      'Time': 1.2,
    };
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Row(
        children: headers.map((header) {
          final flex = flexMap[header] ?? 1.0;
          final isLeftAlign = ['Customer Name', 'Product'].contains(header);
          return Expanded(
            flex: (flex * 10).round(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Align(
                alignment: isLeftAlign ? Alignment.centerLeft : Alignment.center,
                child: Text(
                  header,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: black1111),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, dynamic> row, int index) {
    List<Map<String, dynamic>> productList = [];
    if (row['products'] != null && row['products'] is List) {
      productList = List<Map<String, dynamic>>.from(row['products']);
    }
    if (productList.isEmpty) {
      productList.add({'productName': '', 'price': 0.0, 'qty': 0});
    }
    final isEvenRow = index % 2 == 0;

    String referenceCode = '';
    void checkAndSetRef(dynamic val) {
      if (referenceCode.isNotEmpty) return;
      if (val == null) return;
      final s = val.toString().trim();
      if (s.isNotEmpty && s.toLowerCase() != 'null' && s.toLowerCase() != 'unknown' && s != '-') {
        referenceCode = s;
      }
    }

    checkAndSetRef(row['REFERENCE_CODE']);
    checkAndSetRef(row['reference_code']);
    checkAndSetRef(row['referenceCode']);
    checkAndSetRef(row['PAYMENT_REFERENCE']);
    checkAndSetRef(row['REFERENCE_NO']);
    checkAndSetRef(row['REF_CODE']);
    checkAndSetRef(row['ref_code']);

    String confirmedReferenceCode = '';
    void checkAndSetConfirmedRef(dynamic val) {
      if (confirmedReferenceCode.isNotEmpty) return;
      if (val == null) return;
      final s = val.toString().trim();
      if (s.isNotEmpty && s.toLowerCase() != 'null' && s.toLowerCase() != 'unknown' && s != '-') {
        confirmedReferenceCode = s;
      }
    }

    checkAndSetConfirmedRef(row['CONFIRMED_REFERENCE_CODE']);
    checkAndSetConfirmedRef(row['confirmed_reference_code']);
    checkAndSetConfirmedRef(row['confirmedReferenceCode']);
    checkAndSetConfirmedRef(row['CONFIRMED_REF_CODE']);
    checkAndSetConfirmedRef(row['confirmed_ref_code']);
    checkAndSetConfirmedRef(row['CONFIRMED_REFERENCE_NO']);
    checkAndSetConfirmedRef(row['confirmed_reference_no']);

    String paymentStatus = '';
    void checkAndSetStatus(dynamic val) {
      if (paymentStatus.isNotEmpty) return;
      if (val == null) return;
      final s = val.toString().trim();
      if (s.isNotEmpty && s.toLowerCase() != 'null' && s.toLowerCase() != 'unknown' && s != '-') {
        paymentStatus = s;
      }
    }

    final method = (row['paymentMethod'] ?? row['payment_method'] ?? '').toString().toUpperCase();
    if (method.contains('LINK')) {
      checkAndSetStatus(row['PAYMENT_LINK_STATUS']);
      checkAndSetStatus(row['paymentLinkStatus']);
    } else if (method.contains('BANK') || method.contains('TRANSFER')) {
      checkAndSetStatus(row['BANK_TRANSFER_STATUS']);
      checkAndSetStatus(row['bankTransferStatus']);
    }
    checkAndSetStatus(row['paymentStatus']);
    checkAndSetStatus(row['PAYMENT_STATUS']);
    checkAndSetStatus(row['PAYMENT_LINK_STATUS']);
    checkAndSetStatus(row['BANK_TRANSFER_STATUS']);
    checkAndSetStatus(row['paymentLinkStatus']);
    checkAndSetStatus(row['bankTransferStatus']);
    checkAndSetStatus(row['STATUS']);
    checkAndSetStatus(row['status']);

    Color? statusColor;
    final upperStatus = paymentStatus.toUpperCase();
    if (upperStatus == 'SUCCESS' || upperStatus == 'PAID' || upperStatus == 'APPROVED' || upperStatus == 'RECEIVED' || upperStatus == 'VERIFIED') {
      statusColor = green7100;
    } else if (upperStatus == 'PENDING') {
      statusColor = const Color(0xFFE67E22);
    } else if (upperStatus == 'FAILED' || upperStatus == 'REJECTED' || upperStatus == 'CANCELLED') {
      statusColor = Colors.red.shade700;
    }

    return Column(
      children: List.generate(productList.length, (i) {
        final product = productList[i];
        return Container(
          color: isEvenRow ? Colors.grey.shade50 : Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Row(
            children: [
              // SL No.
              _buildCell(i == 0 ? '${index + 1}' : '', flex: 0.6, center: true),
              // Customer Name
              _buildCell(i == 0 ? (row['customer name'] ?? '') : '', flex: 2.0, left: true),
              // Route
              _buildCell(i == 0 ? (row['route'] ?? '') : '', flex: 1.2, center: true),
              // Mobile number
              _buildCell(i == 0 ? (row['customer phone'] ?? '') : '', flex: 1.5, center: true),
              // Customer Code
              _buildCell(
                  i == 0
                      ? (((row['customer code'] ?? row['CUSTOMER_CODE'] ?? '').toString().trim().isNotEmpty)
                          ? (row['customer code'] ?? row['CUSTOMER_CODE']).toString().trim()
                          : '-')
                      : '',
                  flex: 1.2,
                  center: true),
              // Product (name only – Type ഇ ഇ )
              Expanded(
                flex: (2.0 * 10).round(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      product['productName'] ?? '',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ),
              // Price
              _buildCell(
                (product['price'] ?? 0).toStringAsFixed(2),
                flex: 1.0,
                center: true,
              ),
              // Qty
              _buildCell(
                (product['qty'] ?? 0).toString(),
                flex: 0.8,
                center: true,
              ),

              _buildCell(
                i == 0 ? '${(row['totalAmount'] ?? 0).toStringAsFixed(2)} AED' : '',
                flex: 1.2,
                center: true,
              ),

              // Payment Method
              _buildCell(
                i == 0 ? (row['paymentMethod'] ?? '').toString() : '',
                flex: 1.5,
                center: true,
              ),

              // Reference Code
              _buildCell(
                i == 0 ? (referenceCode.isNotEmpty ? referenceCode : '-') : '',
                flex: 1.5,
                center: true,
              ),

              // Confirmed Reference Code
              _buildCell(
                i == 0 ? (confirmedReferenceCode.isNotEmpty ? confirmedReferenceCode : '-') : '',
                flex: 1.5,
                center: true,
              ),

              // Payment Status
              _buildCell(
                i == 0 ? (paymentStatus.isNotEmpty ? paymentStatus : '-') : '',
                flex: 1.4,
                center: true,
                color: statusColor,
              ),

              // Time
              _buildCell(
                i == 0
                    ? (row['time'] is DateTime
                    ? outputTimeFormat.format(row['time'])
                    : (row['time']?.toString() ?? 'N/A'))
                    : '',
                flex: 1.2,
                center: true,
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildCell(String text, {required double flex, bool left = false, bool center = false, Color? color}) {
    return Expanded(
      flex: (flex * 10).round(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Align(
          alignment: left ? Alignment.centerLeft : (center ? Alignment.center : Alignment.centerRight),
          child: Text(
            text,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: color ?? Colors.black),
            ),
          ),
        ),
      ),
    );
  }
}