import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import '../Services/cashier_sales_excel_helper.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Cashier(Web)/models/searchRoute_Model.dart';
import '../Services/deposit_return_excel_service.dart';

class SalesByCashForCashier extends StatelessWidget {
  String fromWhere;
  final SearchRouteAndSEModel? item;
   SalesByCashForCashier({super.key,required this.fromWhere,this.item, });

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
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
                            print("frome............"+fromWhere);
                            return InkWell(
                              onTap: () {
                                if(fromWhere=="CASHIER"){
                                  back(context);
                                }
                                else if(fromWhere=="HC"){
                                  hcDPro.showSalesByCashScreenHCBck();
                                }else if(fromWhere=="FINANCE"){
                                  dashPro.backSale();
                                }else if(fromWhere=="BM"||fromWhere=="GM"){
                                  back(context);
                                }else if(fromWhere=="GM"){
                                  back(context);
                                }else if(fromWhere=="sale"){
                                  back(context);
                                }
                                else{
                                  hcDPro.backToPreviousScreen();
                                }

                              },
                              child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                            );
                          }
                      ),
                      const SizedBox(width: 10),
                      Text_Widget(
                        text: 'Sales By Cash',
                        fontSize: 16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () async {
                          List<Map<String, dynamic>> listData;
                          if (fromWhere == "FINANCE" ||
                              fromWhere == "BM" ||
                              fromWhere == "GM") {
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
                          } else if (fromWhere == "sale") {
                            listData = Provider.of<HeadCashierMainProvider>(
                                    context,
                                    listen: false)
                                .customersByPaymentTypeList;
                          } else {
                            final cashierPro = Provider.of<CashierProvider>(
                                context,
                                listen: false);
                            listData = [
                              ...cashierPro.customersByPaymentTypeList,
                              ...cashierPro.couponReceivedList,
                            ];
                          }
                          CashierSalesExcelHelper.exportSalesByCashExcel(
                              listData);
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
          fromWhere=="DASHBOARD"||fromWhere=="FINANCE"|| fromWhere=="BM"|| fromWhere=="GM" ?
          SizedBox():
          fromWhere=="HC"?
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
                return cashierPro.isRouteReportSelected?SizedBox():_buildSalesmanCard(
                 cashierPro.searchStaffType,   // default
                  cashierPro.searchStaffName ?? '',
                  Colors.black,
                );

              }
          ),

          Consumer<CashierProvider>(
            builder: (ctx, cashierPro, child) {
              if (cashierPro.isRouteReportSelected) return const SizedBox.shrink();
              if (fromWhere != "CASHIER") return const SizedBox.shrink();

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
                          "Excess Cash → Card",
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
                                controller: cashierPro.cashExcessAmountCt,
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
                                    cashierPro.validateAndSetCashExcess(val, ctx),
                              ),
                            ),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () async {
                                if (cashierPro.cashExcessAmountCt.text.trim().isEmpty) return;
                                showDialog(
                                  context: ctx,
                                  barrierDismissible: false,
                                  builder: (context) => const Center(
                                    child: CircularProgressIndicator(color: blue2C3F),
                                  ),
                                );
                                final bool success = await cashierPro.submitCashExcessToCard(
                                  cashierPro.selectedCashierDateTime,item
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
            style: TextStyle(
              fontSize: 12,
              fontWeight: wt500,
              color: grey5454,
            ),
          ),
          sizedBoxHT3,
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: wt500,
              color: valueColor,
            ),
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
                  Image.asset('assets/web/images/salesByCash.png', scale: 4),
                  const SizedBox(width: 8),
                  Text(
                    'Sales By Cash',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: wt600,
                        color: black1111
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          fromWhere == "HC"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context, hcProvider, child) {
               return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${hcProvider.salesByCashCount}', 'Count'),
                  _buildSummaryColumn('${hcProvider.salesByCash} AED', 'Payments'),
                ],
              );
            },
          ): fromWhere == "FINANCE"||fromWhere == "BM"|| fromWhere=="GM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context, hcProvider, child) {
               return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${hcProvider.totalSalesByCashAmountCount}', 'Count'),
                  _buildSummaryColumn('${hcProvider.totalSalesByCashAmount} AED', 'Payments'),
                ],
              );
            },
          ):
          fromWhere == "sale"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context, hcProvider, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${hcProvider.totalSalesByCashAmountCount}', 'Count'),
                  _buildSummaryColumn('${hcProvider.totalSalesByCashAmount} AED', 'Payments'),
                ],
              );
            },
          ):
          Consumer<CashierProvider>(
            builder: (context21,cashierPro,child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${cashierPro.totalSalesByCashAmountCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(cashierPro.totalSalesByCashAmount+cashierPro.couponReceivedCash)} AED', 'Payments'),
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
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: orange770A,
                ),
              ),
              const TextSpan(
                text: ' AED',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: grey5454,
                ),
              ),
            ],
          ),
        )
            : Text(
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
        fromWhere == "FINANCE" || fromWhere == "BM"|| fromWhere=="GM"
            ? Expanded(
          child: Consumer<FinanaceManagerMainProvider>(
            builder: (context34, cashierPro, child) {
              return cashierPro.customersByPaymentTypeList.isNotEmpty
                  ? NotificationListener<ScrollNotification>(
                      onNotification: (scrollInfo) {
                        if (scrollInfo.metrics.pixels >=
                                scrollInfo.metrics.maxScrollExtent - 300 &&
                            cashierPro.hasMorePaymentTypes &&
                            !cashierPro.isLoadingMorePaymentTypes) {
                          cashierPro.loadMoreCustomersByPaymentType();
                        }
                        return false;
                      },
                      child: ListView.builder(
                        itemCount: cashierPro.customersByPaymentTypeList.length +
                            (cashierPro.isLoadingMorePaymentTypes ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index ==
                              cashierPro.customersByPaymentTypeList.length) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16.0),
                              child: Center(
                                child: CircularProgressIndicator(
                                    color: orange770A),
                              ),
                            );
                          }
                          return _buildPaymentRow(
                              cashierPro.customersByPaymentTypeList[index],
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
             fromWhere == "sale"
            ? Expanded(
          child: Consumer<HeadCashierMainProvider>(
            builder: (context34, cashierPro, child) {
              return cashierPro.customersByPaymentTypeList.isNotEmpty
                  ? ListView.builder(
                itemCount:
                cashierPro.customersByPaymentTypeList.length,
                itemBuilder: (context, index) => _buildPaymentRow(
                    cashierPro.customersByPaymentTypeList[index],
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
              final combinedList = [
                ..._mergeDuplicateCancelLostRows(
                    cashierPro.customersByPaymentTypeList),
                ...cashierPro.couponReceivedList,
              ];
              return combinedList.isNotEmpty
                  ? ListView.builder(
                itemCount: combinedList.length,
                itemBuilder: (context, index) => _buildPaymentRow(
                    combinedList[index],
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
      'Time'
    ];

    final flexMap = {
      'SL No.': 0.5,
      'Customer Name': 2,
      'Route': 1.2,
      'Mobile number': 1.5,
      'Customer Code': 1.2,
      'Product': 2,
      'Price': 1,
      'Qty': 0.8,
      'Amount': 1.2,
      'Time': 1.2,
    };

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Row(
        children: headers.map((header) {
          final flex = flexMap[header] ?? 1;
          final isLeftAlign = ['Customer Name', 'Product'].contains(header);
          return Expanded(
            flex: flex.round(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Align(
                alignment:
                isLeftAlign ? Alignment.centerLeft : Alignment.center,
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

  double _safeDouble(dynamic val) {
    if (val == null) return 0.0;
    if (val is num) return val.toDouble();
    return double.tryParse(val.toString()) ?? 0.0;
  }

  String _safeQty(dynamic val) {
    if (val == null) return '0';
    if (val is int) return val.toString();
    if (val is double) {
      return val == val.roundToDouble() ? val.toInt().toString() : val.toString();
    }
    final n = num.tryParse(val.toString());
    if (n != null) {
      return n == n.roundToDouble() ? n.toInt().toString() : n.toString();
    }
    return val.toString();
  }

  String _safeFormatTime(dynamic timeVal) {
    if (timeVal == null) return 'N/A';
    if (timeVal is DateTime) return outputTimeFormat.format(timeVal);
    try {
      final parsed = DateTime.tryParse(timeVal.toString());
      if (parsed != null) {
        return outputTimeFormat.format(parsed.toLocal());
      }
    } catch (_) {}
    final s = timeVal.toString().trim();
    return s.isNotEmpty ? s : 'N/A';
  }

  List<Map<String, dynamic>> _mergeDuplicateCancelLostRows(
      List<Map<String, dynamic>> list) {
    final List<Map<String, dynamic>> mergedList = [];
    final Map<String, int> anyRowIndexById = {};
    final Map<String, int> serviceRowIndexById = {};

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
            _safeDouble(ep['price']) == _safeDouble(np['price']) &&
            _safeQty(ep['qty']) == _safeQty(np['qty']));
        if (!alreadyExists) {
          existingProducts.add(np);
        }
      }

      existing['products'] = existingProducts;
      final double oldAmt = _safeDouble(existing['totalAmount']);
      final double newAmt = _safeDouble(source['totalAmount']);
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
        // Normal BILLS row: only merge if a SERVICE_AGREEMENTS row for same custId came earlier
        if (serviceRowIndexById.containsKey(custId)) {
          mergeInto(serviceRowIndexById[custId]!, item);
          serviceRowIndexById.remove(custId);
        } else {
          anyRowIndexById[custId] = mergedList.length;
          mergedList.add(Map<String, dynamic>.from(item));
        }
        continue;
      }

      // SERVICE_AGREEMENTS row: merge into existing BILLS or SERVICE_AGREEMENTS row for same custId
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

  Widget _buildPaymentRow(Map<String, dynamic> row, int index) {
    List<Map<String, dynamic>> productList = [];
    if (row['products'] != null && row['products'] is List) {
      productList = List<Map<String, dynamic>>.from(row['products']);
    }
    if (productList.isEmpty) {
      productList.add({'productName': '', 'price': 0.0, 'qty': 0});
    }

    final isEvenRow = index % 2 == 0; // for alternating row colors

    return Column(
      children: List.generate(productList.length, (i) {
        final product = productList[i];
        return Container(
          color: isEvenRow ? Colors.grey.shade50 : Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Row(
            children: [
              _buildCell(i == 0 ? '${index + 1}' : '', flex: 0.5, center: true),
              _buildCell(i == 0 ? (row['customer name'] ?? '') : '',
                  flex: 2, left: true),
              _buildCell(i == 0 ? (row['route'] ?? '') : '', flex: 1.2, center: true),
              _buildCell(i == 0 ? (row['customer phone'] ?? '') : '',
                  flex: 1.5, center: true),
              _buildCell(i == 0 ? (((row['customer code'] ?? row['CUSTOMER_CODE'] ?? '').toString().trim().isNotEmpty) ? (row['customer code'] ?? row['CUSTOMER_CODE']).toString().trim() : '-') : '',
                  flex: 1.2, center: true),
              _buildCell(product['productName'] ?? '',
                  flex: 2, left: true),
              _buildCell(_safeDouble(product['price']).toStringAsFixed(2),
                  flex: 1, center: true),
              _buildCell(_safeQty(product['qty']),
                  flex: 0.8, center: true),
              _buildCell(
                  i == 0
                      ? '${_safeDouble(row['totalAmount']).toStringAsFixed(2)} AED'
                      : '',
                  flex: 1.2,
                  center: true),
              _buildCell(
                  i == 0
                      ? _safeFormatTime(row['time'])
                      : '',
                  flex: 1.2,
                  center: true),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildCell(String text,
      {required double flex, bool left = false, bool center = false}) {
    return Expanded(
      flex: flex.round(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Align(
          alignment: left
              ? Alignment.centerLeft
              : (center ? Alignment.center : Alignment.centerRight),
          child: Text(
            text,
            maxLines: 3,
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
      ),
    );
  }



}


class DepositReturn extends StatelessWidget {
  String fromWhere;
  DepositReturn({super.key,required this.fromWhere});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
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
                                  if(fromWhere=="CASHIER"){
                                    back(context);
                                  }else if(fromWhere=="HC"){
                                    back(context);
                                  }else if(fromWhere=="FINANCE"){
                                    dashPro.backSale();
                                  }else if(fromWhere=="BM"||fromWhere=="GM"){
                                    back(context);
                                  }else if(fromWhere=="sale"){
                                    back(context);
                                  }
                                  else{
                                    hcDPro.backToPreviousScreen();
                                  }

                                },
                                child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                              );
                            }
                        ),
                        const SizedBox(width: 10),
                        Text_Widget(
                          text: 'Deposit Return',
                          fontSize: 16,
                          fontweight: wt600,
                          color: black1111,
                        ),
                        const Spacer(),
                        _buildDownloadExcelButton(context),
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
                            flex: 3,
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

          fromWhere=="DASHBOARD"||fromWhere=="FINANCE"|| fromWhere=="BM" ||fromWhere=="GM"|| fromWhere=="sale" ?
          const SizedBox():
          fromWhere=="HC"?
          Consumer<HeadCashierMainProvider>(
              builder: (context32,cashierPro,child) {
                if (cashierPro.selectedStaffName == null ||
                    cashierPro.selectedStaffName!.isEmpty) {
                  return const SizedBox();
                }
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
                return cashierPro.isRouteReportSelected?SizedBox():_buildSalesmanCard(
                  cashierPro.searchStaffType,   // default
                  cashierPro.searchStaffName ?? '',
                  Colors.black,
                );

              }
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
            style: TextStyle(
              fontSize: 12,
              fontWeight: wt500,
              color: grey5454,
            ),
          ),
          sizedBoxHT3,
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: wt500,
              color: valueColor,
            ),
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
                  Image.asset('assets/web/images/salesByCash.png', scale: 4),
                  const SizedBox(width: 8),
                  Text(
                    'Deposit Return',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: wt600,
                        color: black1111
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          fromWhere == "HC"|| fromWhere == "sale"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context21, cashierPro, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${cashierPro.depositReturnedCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(cashierPro.depositReturnedAmount)} AED', 'Payments'),
                ],
              );
            },
          ):  fromWhere=="FINANCE"||fromWhere=="BM"||fromWhere=="GM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context21, cashierPro, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${cashierPro.totalDepositReturnCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(cashierPro.depositReturnedAmount)} AED', 'Payments'),
                ],
              );
            },
          ):

          Consumer<CashierProvider>(
              builder: (context21,cashierPro,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn('${cashierPro.totalDepositReturnCount}', 'Count'),
                    _buildSummaryColumn('${amountFormat(cashierPro.depositReturnedAmount)} AED', 'Payments'),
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
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: orange770A,
                ),
              ),
              const TextSpan(
                text: ' AED',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: grey5454,
                ),
              ),
            ],
          ),
        )
            : Text(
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
    var height=MediaQuery.of(context).size.height;
    return Column(
      children: [
        _buildTableHeader(),
        fromWhere=="FINANCE"||fromWhere=="BM"||fromWhere=="GM"?
        Expanded(
          child: Consumer<FinanaceManagerMainProvider>(
            builder: (context34, cashierPro, child) {
              return cashierPro.depositReturnList.isNotEmpty
                  ? ListView.separated(
                itemCount: cashierPro.depositReturnList.length,
                separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                itemBuilder: (context, index) =>
                    _buildPaymentRow(cashierPro.depositReturnList[index], index),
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
        Expanded(
          child: Consumer<CashierProvider>(
            builder: (context34, cashierPro, child) {
              return cashierPro.depositReturnList.isNotEmpty
                  ? ListView.separated(
                itemCount: cashierPro.depositReturnList.length,
                separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                itemBuilder: (context, index) =>
                    _buildPaymentRow(cashierPro.depositReturnList[index], index),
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

  Widget _buildTableHeader() {
    const headers = ['SL No.', 'Customer Name', 'Route', 'Mobile number', 'Customer Code', 'Product', 'Amount', 'Time'];
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) {
          final isProductColumn = header == 'Customer Name';
          return Expanded(
            flex:1,
            child: Align(
              alignment: isProductColumn ? Alignment.centerLeft : Alignment.center,
              child: Text(
                header,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: black1111),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, dynamic> row,int index) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              '${index + 1}',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(row['customer name'] ?? '', style:GoogleFonts.poppins(
                textStyle:  TextStyle(
                  fontSize: 14,
                  fontWeight:wt500,
                  color:  Colors.black,
                ),
              )),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(row['route'] ?? '', style: GoogleFonts.poppins(
                textStyle: TextStyle(fontSize: 14, fontWeight: wt500, color: Colors.black),
              )),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(row['customer phone'] ?? '', style:GoogleFonts.poppins(
                textStyle:  TextStyle(
                  fontSize: 14,
                  fontWeight:wt500,
                  color:  Colors.black,
                ),
              )),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text((((row['customer code'] ?? row['CUSTOMER_CODE'] ?? '').toString().trim().isNotEmpty) ? (row['customer code'] ?? row['CUSTOMER_CODE']).toString().trim() : '-'), style:GoogleFonts.poppins(
                textStyle:  TextStyle(
                  fontSize: 14,
                  fontWeight:wt500,
                  color:  Colors.black,
                ),
              )),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                'Five Gallon (${row['product_count'] ?? 0})',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: wt500,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text('${(double.tryParse(row['totalAmount']?.toString() ?? '') ?? (row['totalAmount'] is num ? (row['totalAmount'] as num).toDouble() : 0.0)).toStringAsFixed(2)} AED',  style:GoogleFonts.poppins(
                textStyle:  TextStyle(
                  fontSize: 14,
                  fontWeight:wt500,
                  color:  Colors.black,
                ),),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                row['time'] is DateTime
                    ? outputTimeFormat.format(row['time'])
                    : (row['time'] != null && DateTime.tryParse(row['time'].toString()) != null
                        ? outputTimeFormat.format(DateTime.parse(row['time'].toString()).toLocal())
                        : row['time']?.toString() ?? 'N/A'),
                textAlign: TextAlign.right,
                style:GoogleFonts.poppins(
                  textStyle:  TextStyle(
                    fontSize: 14,
                    fontWeight:wt500,
                    color:  Colors.black,
                  ),),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDownloadExcelButton(BuildContext context) {
    return InkWell(
      onTap: () {
        List<Map<String, dynamic>> list = [];
        String countInfo = '0';
        String totalAmountInfo = '0';
        String staffName = '';
        String staffType = '';
        String routeName = '';

        if (fromWhere == "FINANCE" ||
            fromWhere == "BM" ||
            fromWhere == "GM") {
          final financePro =
              Provider.of<FinanaceManagerMainProvider>(context, listen: false);
          list = financePro.depositReturnList;
          countInfo = '${financePro.totalDepositReturnCount}';
          totalAmountInfo = amountFormat(financePro.depositReturnedAmount);
        } else if (fromWhere == "HC" || fromWhere == "sale") {
          final hcPro =
              Provider.of<HeadCashierMainProvider>(context, listen: false);
          final cashierPro =
              Provider.of<CashierProvider>(context, listen: false);
          list = cashierPro.depositReturnList;
          countInfo = '${hcPro.depositReturnedCount}';
          totalAmountInfo = amountFormat(hcPro.depositReturnedAmount);
          staffName = hcPro.selectedStaffName ?? '';
          staffType = hcPro.isSearchingExecutive
              ? 'Sales Executive'
              : hcPro.isSearchingSalesman
                  ? 'Salesman'
                  : hcPro.isSearchingDriver
                      ? 'Driver'
                      : hcPro.searchText;
          routeName = cashierPro.searchStaffRoute.join(',');
        } else {
          final cashierPro =
              Provider.of<CashierProvider>(context, listen: false);
          list = cashierPro.depositReturnList;
          countInfo = '${cashierPro.totalDepositReturnCount}';
          totalAmountInfo = amountFormat(cashierPro.depositReturnedAmount);
          staffName = cashierPro.searchStaffName ?? '';
          staffType = cashierPro.searchStaffType;
          routeName = cashierPro.searchStaffRoute.join(',');
        }

        if (list.isEmpty) {
          showToast("No Data found to export");
          return;
        }

        DepositReturnExcelService.exportDepositReturnExcel(
          depositReturnList: list,
          routeName: routeName,
          staffName: staffName,
          staffType: staffType,
          countInfo: countInfo,
          totalAmountInfo: totalAmountInfo,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xff238D3E)),
          borderRadius: BorderRadius.circular(8),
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
              "assets/images/vscode-icons_file-type-excel.png",
              height: 20,
              width: 20,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.download,
                  color: Color(0xff238D3E),
                  size: 20,
                );
              },
            ),
            const SizedBox(width: 6),
            Text_Widget(
              text: "Download Excel",
              fontSize: 14,
              fontweight: wt600,
              color: const Color(0xff238D3E),
            ),
          ],
        ),
      ),
    );
  }
}
