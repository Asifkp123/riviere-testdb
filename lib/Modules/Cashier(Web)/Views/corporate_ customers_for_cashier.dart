import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../Constants/SizedBox.dart';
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

class CorporateCustomersForCashier extends StatelessWidget {
  String fromWhere;
   CorporateCustomersForCashier({super.key,required this.fromWhere});

  @override
  Widget build(BuildContext context) {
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
                                } else if(fromWhere=="HC"){
                                  hcDPro.showSalesByCashScreenHCBck();
                                }else if(fromWhere=="FINANCE"){
                                  dashPro.backSale();
                                }else if(fromWhere=="BM"){
                                  back(context);
                                }else if(fromWhere=="GM"){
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
                        text: 'Corporate Customers',
                        fontSize: 16,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      const Spacer(),
                      InkWell(
                        onTap: () {
                          final dataList = (fromWhere == "FINANCE" ||
                                  fromWhere == "BM" ||
                                  fromWhere == "GM")
                              ? Provider.of<FinanaceManagerMainProvider>(
                                      context,
                                      listen: false)
                                  .customersByPaymentTypeList
                              : Provider.of<CashierProvider>(context,
                                      listen: false)
                                  .customersByPaymentTypeList;

                          final sourceList = fromWhere == "CASHIER"
                  ? _mergeDuplicateCancelLostRows(dataList)
                  : dataList;
              final filteredList = sourceList.where((row) {
                            final double totalAmount =
                                (row['totalAmount'] ?? 0).toDouble();
                            if (fromWhere == "CASHIER" && totalAmount == 0) {
                              return false;
                            }
                            return true;
                          }).toList();

                          CashierSalesExcelHelper.exportCorporateCustomersExcel(
                              filteredList);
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
          fromWhere=="DASHBOARD"||fromWhere=="FINANCE"|| fromWhere=="BM" ||fromWhere=="GM"?
          const SizedBox():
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
                return _buildSalesmanCard(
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
                  Image.asset('assets/finantialManager/corporatecustomer.png', scale: 4),
                  sizedBoxWT8,
                  Text(
                    'Corporate Customers',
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
          fromWhere == "HC"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context, hcProvider, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${hcProvider.corporateCustomerCount}', 'Count'),
                  _buildSummaryColumn('${hcProvider.corporateCustomerAmount} AED', 'Payments'),
                ],
              );
            },
          ): fromWhere=="FINANCE"||fromWhere=="BM"||fromWhere=="GM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context, hcProvider, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${hcProvider.totalSalesByCorporateCustomersCount}', 'Count'),
                  _buildSummaryColumn('${hcProvider.totalSalesByCorporateCustomers} AED', 'Payments'),
                ],
              );
            },
          ):
          Consumer<CashierProvider>(
              builder: (context21,cashierPro,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn('${cashierPro.totalSalesByCorporateCustomersCount}', 'Count'),
                    _buildSummaryColumn('${amountFormat(cashierPro.totalSalesByCorporateCustomers)} AED', 'Payments'),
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
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: yellowB500,
                    ),
                  )
              ),
              TextSpan(
                  text: ' AED',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: yellowB500,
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
                color: yellowB500,
              ),
            )
        ),
        sizedBoxHT8,
        Text(
            label,
            style:GoogleFonts.poppins(
              textStyle:  const TextStyle(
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
    final height = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTableHeader(),
        Expanded(
          child:  Consumer(
            builder: (context, provider, _) {
              final dataList = (fromWhere == "FINANCE" || fromWhere == "BM"||fromWhere=="GM")
                  ? context.watch<FinanaceManagerMainProvider>().customersByPaymentTypeList
                  : context.watch<CashierProvider>().customersByPaymentTypeList;

              if (dataList.isEmpty) {
                return Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: height / 5),
                    child: Text_Widget(
                      text: "No Data Found",
                      fontSize: font14,
                      fontweight: wt500,
                      color: Colors.black,
                    ),
                  ),
                );
              }
              final sourceList = fromWhere == "CASHIER"
                  ? _mergeDuplicateCancelLostRows(dataList)
                  : dataList;
              final filteredList = sourceList.where((row) {
                final double totalAmount = (row['totalAmount'] ?? 0).toDouble();

                if (fromWhere == "CASHIER" && totalAmount == 0) {
                  return false;
                }
                return true;
              }).toList();


              return ListView.separated(
                itemCount:  filteredList.length,
                separatorBuilder: (_, __) =>
                const Divider(color: greyDADA, height: 1),
                itemBuilder: (context, index) =>
                    _buildPaymentRow(filteredList[index], index),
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
      'Mobile number': 1.5,
      'Customer Code': 1.2,
      'Product': 2.2, // 👈 slightly more space for product names
      'Price': 1,
      'Qty': 0.8,
      'Amount': 1.2,
      'Time': 1.2,
    };

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      child: Row(
        children: headers.map((header) {
          Alignment alignment = Alignment.center;
          if (header == 'Customer Name') {
            alignment = Alignment.centerLeft;
          }

          return Expanded(
            flex: (flexMap[header]! * 10).toInt(),
            child: Align(
              alignment: alignment,
              child: Text(
                header,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: black1111,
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
    final double totalAmount = (row['totalAmount'] ?? 0).toDouble();
    final  time = row['time'];
    final List products = row['products'] ?? [];

    // Ensure there’s always at least one visible product
    final productList = products.isNotEmpty
        ? List<Map<String, dynamic>>.from(products)
        : [
      {'productName': '-', 'price': 0.0, 'qty': 0}
    ];

    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // 👈 Aligns everything from top
        children: [
          // SL No
          _buildMultiLineCell(
            texts: [if (productList.isNotEmpty) '${index + 1}'],
            alignment: Alignment.center,
            flex: 0.5,
          ),

          // Customer Name
          _buildMultiLineCell(
            texts: [row['customer name'] ?? ''],
            alignment: Alignment.centerLeft,
            flex: 2,
          ),

          // Mobile Number
          _buildMultiLineCell(
            texts: [row['customer phone'] ?? ''],
            alignment: Alignment.center,
            flex: 1.5,
          ),

          // Customer Code
          _buildMultiLineCell(
            texts: [(((row['customer code'] ?? row['CUSTOMER_CODE'] ?? '').toString().trim().isNotEmpty) ? (row['customer code'] ?? row['CUSTOMER_CODE']).toString().trim() : '-')],
            alignment: Alignment.center,
            flex: 1.2,
          ),

          // Product Names
          _buildMultiLineCell(
            texts: productList.map((p) => (p['productName'] ?? '-') as String).toList(),
            alignment: Alignment.center,
            flex: 2.2,
          ),

          // Price per product
          _buildMultiLineCell(
            texts: productList
                .map((p) => '${(p['price'] ?? 0).toStringAsFixed(2)} AED')
                .toList(),
            alignment: Alignment.centerRight,
            flex: 1,
          ),

          // Qty per product
          _buildMultiLineCell(
            texts: productList
                .map((p) => (p['qty'] ?? 0).toString())
                .toList(),
            alignment: Alignment.center,
            flex: 0.8,
          ),

          // Total Amount (only once)
          _buildMultiLineCell(
            texts: [totalAmount.toStringAsFixed(2) + ' AED'],
            alignment: Alignment.centerRight,
            flex: 1.2,
          ),

          // Time (only once)
          _buildMultiLineCell(
            texts: [row['time']?.toString() ?? ''],
            alignment: Alignment.center,
            flex: 1.2,
          ),
        ],
      ),
    );
  }

  /// ✅ Handles multi-line columns (e.g. multiple products) with top alignment
  Widget _buildMultiLineCell({
    required List<String> texts,
    required Alignment alignment,
    required double flex,
  }) {
    return Expanded(
      flex: (flex * 10).toInt(),
      child: Column(
        crossAxisAlignment: alignment == Alignment.centerLeft
            ? CrossAxisAlignment.start
            : alignment == Alignment.centerRight
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start, // 👈 aligns text to top
        children: texts
            .map(
              (t) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 1.5),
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
    );
  }


}
