import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import '../Services/sales_by_credit_excel_service.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../Finance Manager(Web)/Controllers/financeManagerMainProvider.dart';
import '../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';

class SalesByCreditCutomersForCashier extends StatelessWidget {
  String fromWhere;
  SalesByCreditCutomersForCashier({super.key,required this.fromWhere});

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
                                  }else if(fromWhere=="fmcash"){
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
                          text: 'Sales By Credit',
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
          fromWhere=="DASHBOARD"||fromWhere=="FINANCE"|| fromWhere=="BM" ||fromWhere=="GM"|| fromWhere=="sale"|| fromWhere == "fmcash"?
          SizedBox():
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
                  Text(
                    'Sales By Credit',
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
          fromWhere == "HC"||fromWhere == "sale"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context, hcProvider, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${hcProvider.salesByCreditCountInfo}', 'Count'),
                  _buildSummaryColumn('${hcProvider.salesByCreditInfo}', 'Total Amount'),
                ],
              );
            },
          ):  fromWhere == "fmcash"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context, hcProvider, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${hcProvider.salesByCreditCountInfo}', 'Count'),
                  _buildSummaryColumn('${hcProvider.salesByCreditInfo}', 'Total Amount'),
                ],
              );
            },
          ):fromWhere=="FINANCE"|| fromWhere=="BM"||fromWhere=="GM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context, hcProvider, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${hcProvider.totalCreditCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(hcProvider.totalSalesByCreditAmount)}', 'Total Amount'),
                ],
              );
            },
          ):
          Consumer<CashierProvider>(
              builder: (context21,cashierPro,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn('${cashierPro.totalCreditCount}', 'Count'),
                    _buildSummaryColumn('${amountFormat(cashierPro.totalSalesByCreditAmount-cashierPro.totalLostAmount)}', 'Total Amount'),
                  ],
                );
              }
          ),
        ],
      ),
    );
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
        fromWhere == "FINANCE" || fromWhere == "BM" || fromWhere == "fmcash"||fromWhere=="GM"
            ? Expanded(
          child: Consumer<FinanaceManagerMainProvider>(
            builder: (context34, financePro, child) {
              return financePro.customersCreditList.isNotEmpty
                  ? ListView.separated(
                itemCount: financePro.customersCreditList.length,
                separatorBuilder: (_, __) =>
                const Divider(color: greyDADA, height: 1),
                itemBuilder: (context, index) => _buildPaymentRow(
                    financePro.customersCreditList[index], index),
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
              return cashierPro.customersCreditList.isNotEmpty
                  ? ListView.separated(
                itemCount: cashierPro.customersCreditList.length,
                separatorBuilder: (_, __) =>
                const Divider(color: greyDADA, height: 1),
                itemBuilder: (context, index) => _buildPaymentRow(
                    cashierPro.customersCreditList[index], index),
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
      'Qty',
      'Price',
      'Total Price',
      'Time'
    ];

    final flexMap = {
      'SL No.': 0.7,
      'Customer Name': 1.8,
      'Route': 1.2,
      'Mobile number': 1.4,
      'Customer Code': 1.3,
      'Product': 2.5, // More space for long product names
      'Qty': 0.8,
      'Price': 0.9,
      'Total Price': 1.0,
      'Time': 1.2,
    };

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: headers.map((header) {
          final isLeftAligned = header == 'Customer Name' || header == 'Product';
          return Expanded(
            flex: (flexMap[header]! * 10).toInt(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0),
              child: Align(
                alignment: isLeftAligned ? Alignment.centerLeft : Alignment.center,
                child: Text(
                  header,
                  overflow: TextOverflow.ellipsis,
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
    List<Map<String, dynamic>> productList =
    List<Map<String, dynamic>>.from(row['products'] ?? []);

    // Ensure at least one product entry
    if (productList.isEmpty) {
      productList.add({
        'productName': 'No Products',
        'qty': 0,
        'price': 0,
      });
    }

    final flexMap = {
      'SL No.': 0.7,
      'Customer Name': 1.8,
      'Route': 1.2,
      'Mobile number': 1.4,
      'Customer Code': 1.3,
      'Product': 2.5,
      'Qty': 0.8,
      'Price': 0.9,
      'Total Price': 1.0,
      'Time': 1.2,
    };

    // Calculate total price for this row (quantity * price for each product)


    // final String taxCategory =
    // (row['taxCategory'] ?? 'INCLUDING').toString().toUpperCase();
    // final bool isExcluding = taxCategory == 'EXCLUDING';
    final String billTaxCategory =
    (row['taxCategory'] ?? 'INCLUDING').toString().toUpperCase();
    final bool isExcluding = billTaxCategory == 'EXCLUDING';
    debugPrint('TAXxxxxx = ${row['taxCategory']} | isExcluding = $isExcluding');
    double totalPrice = 0.0;
    double subtotal = 0.0;
    for (var prod in productList) {
      double qty = (prod['qty'] ?? 0).toDouble();
      double price = (prod['price'] ?? 0).toDouble();
      final String itemTaxCategory =
      (prod['taxCategory'] ?? billTaxCategory).toString().toUpperCase();
      final bool itemIsExcluding = itemTaxCategory == 'EXCLUDING';
      double itemSubtotal = qty * price;
      subtotal += itemIsExcluding ? itemSubtotal * 1.05 : itemSubtotal;
    }
    totalPrice = subtotal;
    // double totalPrice = 0.0;
    // double subtotal = 0.0;
    // for (var prod in productList) {
    //   double qty = (prod['qty'] ?? 0).toDouble();
    //   double price = (prod['price'] ?? 0).toDouble();
    //   subtotal += qty * price;
    // }
    // if (isExcluding && subtotal > 0) {
    //   totalPrice = subtotal + (subtotal * 0.05);
    // } else {
    //   totalPrice = subtotal;
    // }

    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12, width: 1)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start, // ⬅ aligns all to top
          children: [
            // SL No.
            _buildCell(i: 0, text: '${index + 1}', flex: flexMap['SL No.']!, align: Alignment.center),

            // Customer Name
            _buildCell(i: 0, text: row['customer name'] ?? '', flex: flexMap['Customer Name']!, align: Alignment.centerLeft),
            _buildCell(i: 0, text: row['route'] ?? '', flex: flexMap['Route']!, align: Alignment.center),
            // Mobile Number
            _buildCell(i: 0, text: row['customer phone'] ?? '', flex: flexMap['Mobile number']!, align: Alignment.center),

            // Customer Code
            _buildCell(
                i: 0,
                text: (((row['customer code'] ?? row['CUSTOMER_CODE'] ?? '').toString().trim().isNotEmpty) ? (row['customer code'] ?? row['CUSTOMER_CODE']).toString().trim() : '-'),
                flex: flexMap['Customer Code']!,
                align: Alignment.center),

            // Product Name (stacked list, top-aligned)
            Expanded(
              flex: (flexMap['Product']! * 10).toInt(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start, // 👈 top-aligned
                  children: productList.map<Widget>((prod) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 2.0),
                      child: Text(
                        prod['productName'] ?? '-',
                        style: GoogleFonts.poppins(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // Qty (top aligned)
            Expanded(
              flex: (flexMap['Qty']! * 10).toInt(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: productList.map<Widget>((prod) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 2.0),
                      child: Text(
                        '${prod['qty'] ?? 0}',
                        style: GoogleFonts.poppins(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // Price (top aligned)
            Expanded(
              flex: (flexMap['Price']! * 10).toInt(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: productList.map<Widget>((prod) {
                    // final double basePrice = (prod['price'] ?? 0).toDouble();
                    // final double displayPrice =
                    // isExcluding ? basePrice + (basePrice * 0.05) : basePrice;
                    final double basePrice = (prod['price'] ?? 0).toDouble();
                    final String itemTaxCategory =
                    (prod['taxCategory'] ?? billTaxCategory).toString().toUpperCase();
                    final double displayPrice =
                    itemTaxCategory == 'EXCLUDING' ? basePrice + (basePrice * 0.05) : basePrice;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 2.0),
                      child: Text(
                        displayPrice.toStringAsFixed(2),
                        style: GoogleFonts.poppins(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                          color: Colors.black87,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // Total Price (only once, top aligned)
            _buildCell(
              i: 0,
              text: totalPrice.toStringAsFixed(2),
              flex: flexMap['Total Price']!,
              align: Alignment.center,
            ),

            // Time (only once)
            _buildCell(
              i: 0,
              text: () {
                final timeVal = row['time'];
                if (timeVal == null) return '';
                if (timeVal is DateTime) {
                  return outputTimeFormat.format(timeVal);
                }
                if (timeVal.runtimeType.toString() == 'Timestamp') {
                  try {
                    return outputTimeFormat.format((timeVal as dynamic).toDate());
                  } catch (_) {}
                }
                if (timeVal is String) {
                  final parsed = DateTime.tryParse(timeVal);
                  if (parsed != null) {
                    return outputTimeFormat.format(parsed);
                  }
                  return timeVal;
                }
                return timeVal.toString();
              }(),
              flex: flexMap['Time']!,
              align: Alignment.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCell({
    required String text,
    required double flex,
    required Alignment align,
    int i = 0,
  }) {
    return Expanded(
      flex: (flex * 10).toInt(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6.0),
        child: Align(
          alignment: align,
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ),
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
            fromWhere == "fmcash" ||
            fromWhere == "GM") {
          final financePro =
              Provider.of<FinanaceManagerMainProvider>(context, listen: false);
          list = financePro.customersCreditList;
          countInfo = '${financePro.totalCreditCount}';
          totalAmountInfo = amountFormat(financePro.totalSalesByCreditAmount);
        } else if (fromWhere == "HC" || fromWhere == "sale") {
          final hcPro =
              Provider.of<HeadCashierMainProvider>(context, listen: false);
          final cashierPro =
              Provider.of<CashierProvider>(context, listen: false);
          list = cashierPro.customersCreditList;
          countInfo = '${hcPro.salesByCreditCountInfo}';
          totalAmountInfo = '${hcPro.salesByCreditInfo}';
          staffName = hcPro.selectedStaffName ?? '';
          staffType = hcPro.isSearchingExecutive
              ? 'Sales Executive'
              : hcPro.isSearchingSalesman
                  ? 'Salesman'
                  : hcPro.isSearchingDriver
                      ? 'Driver'
                      : hcPro.searchText;
          routeName = cashierPro.searchStaffRoute.join(',');
        } else if (fromWhere == "fmcash") {
          final fmPro =
              Provider.of<FinanaceManagerMainProvider>(context, listen: false);
          list = fmPro.customersCreditList;
          countInfo = '${fmPro.salesByCreditCountInfo}';
          totalAmountInfo = '${fmPro.salesByCreditInfo}';
        } else {
          final cashierPro =
              Provider.of<CashierProvider>(context, listen: false);
          list = cashierPro.customersCreditList;
          countInfo = '${cashierPro.totalCreditCount}';
          totalAmountInfo = amountFormat(
              cashierPro.totalSalesByCreditAmount - cashierPro.totalLostAmount);
          staffName = cashierPro.searchStaffName ?? '';
          staffType = cashierPro.searchStaffType;
          routeName = cashierPro.searchStaffRoute.join(',');
        }

        if (list.isEmpty) {
          showToast("No Data found to export");
          return;
        }

        SalesByCreditExcelService.exportSalesByCreditExcel(
          customersCreditList: list,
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

