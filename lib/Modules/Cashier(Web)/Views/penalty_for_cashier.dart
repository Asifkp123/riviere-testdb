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
import '../Services/bottle_loss_excel_service.dart';
import '../Services/shortage_excess_excel_service.dart';

class BottleLossForCashier extends StatelessWidget {
  String fromWhere;
    BottleLossForCashier({super.key,required this.fromWhere});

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
                                }else if(fromWhere=="HC"){
                                  hcDPro.showSalesByCashScreenHCBck();
                                }else if(fromWhere=="FINANCE"){
                                  dashPro.backSale();
                                }else if(fromWhere=="BM"||fromWhere=="GM"){
                                  back(context);
                                }else if(fromWhere=="sale"){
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
                        text: 'Bottle Loss',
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
          fromWhere=="DASHBOARD"||fromWhere=="FINANCE"|| fromWhere=="BM"||fromWhere=="GM" ?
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
                  Image.asset('assets/finantialManager/penalty.png', scale: 4),
                  const SizedBox(width: 8),
                  Text(
                    'Bottle Loss',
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
                  _buildSummaryColumn('${hcProvider.penaltyCount}', 'Count'),
                  _buildSummaryColumn('${hcProvider.penalty} AED', 'Payments'),
                ],
              );
            },
          ):  fromWhere=="FINANCE"||fromWhere=="BM"||fromWhere=="GM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context, hcProvider, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${hcProvider.totalPenaltyCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(hcProvider.totalPenalty)} AED', 'Payments'),
                ],
              );
            },
          ):
          fromWhere=="sale"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context, hcProvider, child) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${hcProvider.totalPenaltyCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(hcProvider.totalPenalty)} AED', 'Payments'),
                ],
              );
            },
          ):
          Consumer<CashierProvider>(
              builder: (context21,cashierPro,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn('${cashierPro.totalPenaltyCount}', 'Count'),
                    _buildSummaryColumn('${amountFormat(cashierPro.totalPenalty)} AED', 'Payments'),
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
                      color: blue51C2,
                    ),
                  )
              ),
              TextSpan(
                  text: ' AED',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: blue51C2,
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
                color: blue51C2,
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
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        _buildTableHeader(),
        fromWhere == "FINANCE" || fromWhere == "BM"||fromWhere=="GM"
            ? Expanded(
          child: Consumer<FinanaceManagerMainProvider>(
              builder: (context34, financePro, child) {
                return financePro.customersByPaymentTypeList.isNotEmpty
                    ? ListView.builder(
                  itemCount: financePro.customersByPaymentTypeList.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) =>
                      _buildPaymentRow(financePro
                          .customersByPaymentTypeList[index], index),
                )
                    : _noDataWidget(height);
              }),
        ):
        fromWhere == "sale"
            ? Expanded(
          child: Consumer<HeadCashierMainProvider>(
              builder: (context34, financePro, child) {
                return financePro.customersByPaymentTypeList.isNotEmpty
                    ? ListView.builder(
                  itemCount: financePro.customersByPaymentTypeList.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) =>
                      _buildPaymentRow(financePro
                          .customersByPaymentTypeList[index], index),
                )
                    : _noDataWidget(height);
              }),
        )
            : Expanded(
          child: Consumer<CashierProvider>(
              builder: (context34, cashierPro, child) {
                return cashierPro.customersByPaymentTypeList.isNotEmpty
                    ? ListView.builder(
                  itemCount: cashierPro.customersByPaymentTypeList.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) =>
                      _buildPaymentRow(cashierPro
                          .customersByPaymentTypeList[index], index),
                )
                    : _noDataWidget(height);
              }),
        ),
      ],
    );
  }

  Widget _noDataWidget(double height) => Container(
    height: height / 2,
    alignment: Alignment.center,
    child: Text_Widget(
      text: "No Data found",
      fontSize: font14,
      fontweight: wt500,
      color: Colors.black,
    ),
  );

  Widget _buildTableHeader() {
    const headers = [
      'SL No.',
      'Customer Name',
      'Route',
      'Mobile Number',
      'Customer Code',
      'Product',
      'Quantity',
      'Price',
      'Amount',
      'Time'
    ];

    final flexMap = {
      'SL No.': 0.6,
      'Customer Name': 2.0,
      'Route': 1.2,
      'Mobile Number': 1.5,
      'Customer Code': 1.2,
      'Product': 2.4, // a bit more room for long names
      'Quantity': 0.8,
      'Price': 1.0,
      'Amount': 1.2,
      'Time': 1.2,
    };

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: headers.map((header) {
          final flex = (flexMap[header]! * 10).round();
          final isLeftAlign = ['Customer Name', 'Product'].contains(header);
          final isRightAlign = ['Price', 'Amount', 'Quantity'].contains(header);

          return Expanded(
            flex: flex,
            child: Align(
              alignment: isLeftAlign
                  ? Alignment.centerLeft
                  : (isRightAlign ? Alignment.centerRight : Alignment.center),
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
    // ✅ Parse product list safely
    List<Map<String, dynamic>> productList = [];
    if (row['products'] != null && row['products'] is List) {
      productList = List<Map<String, dynamic>>.from(row['products']);
    }
print("${row['products']}deeeeeeeeeeeeffffffffffffff");
print("${productList.length}wfffffffffffffffffff");
    if (productList.isEmpty) {
      productList.add({'productName': '-', 'qty': 0, 'price': 0.0});
    }

    final isEvenRow = index.isEven;

    return Container(
      color: isEvenRow ? Colors.grey.shade50 : Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // 👈 Top-aligned layout
        children: [
          // SL No.
          _buildMultiLineCell(
            texts: ['${index + 1}'],
            flex: 0.6,
            center: true,
          ),

          // Customer Name
          _buildMultiLineCell(
            texts: [row['customer name'] ?? ''],
            flex: 2.0,
            left: true,
          ),
          _buildMultiLineCell(
            texts: [row['route'] ?? ''],
            flex: 1.2,
            center: true,
          ),
          // Mobile Number
          _buildMultiLineCell(
            texts: [row['customer phone'] ?? ''],
            flex: 1.5,
            center: true,
          ),

          // Customer Code
          _buildMultiLineCell(
            texts: [(((row['customer code'] ?? row['CUSTOMER_CODE'] ?? '').toString().trim().isNotEmpty) ? (row['customer code'] ?? row['CUSTOMER_CODE']).toString().trim() : '-')],
            flex: 1.2,
            center: true,
          ),

          // Product — multiple lines
          _buildMultiLineCell(
            texts: productList.map<String>((p) => p['productName']?.toString() ?? '-').toList(),
            flex: 2.4,
            left: true,
          ),

          // Quantity — multiple lines, right-aligned
          _buildMultiLineCell(
            texts: productList
                .map<String>((p) => ((p['qty'] ?? 0) is double)
                ? (p['qty'] as double).toStringAsFixed(0)
                : (p['qty'] ?? 0).toString())
                .toList(),
            flex: 0.8,
            right: true,
          ),

          // Price — multiple lines, right-aligned
          _buildMultiLineCell(
            texts: productList
                .map<String>((p) =>
            '${(p['price'] ?? 0).toDouble().toStringAsFixed(2)} AED')
                .toList(),
            flex: 1.0,
            right: true,
          ),

          // Total Amount — single line (on first row)
          _buildMultiLineCell(
            texts: ['${(row['totalAmount'] ?? 0).toDouble().toStringAsFixed(2)} AED'],
            flex: 1.2,
            right: true,
          ),

          // Time — single line (on first row)
          _buildMultiLineCell(
            texts: [row['time']?.toString() ?? ''],
            flex: 1.2,
            center: true,
          ),
        ],
      ),
    );
  }

  /// 🔹 Top-aligned multi-line text cells (handles alignment + padding)
  Widget _buildMultiLineCell({
    required List<String> texts,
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
          children: texts
              .map(
                (text) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 1),
              child: Text(
                text,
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
          list = financePro.customersByPaymentTypeList;
          countInfo = '${financePro.totalPenaltyCount}';
          totalAmountInfo = amountFormat(financePro.totalPenalty);
        } else if (fromWhere == "sale") {
          final hcPro =
              Provider.of<HeadCashierMainProvider>(context, listen: false);
          final cashierPro =
              Provider.of<CashierProvider>(context, listen: false);
          list = hcPro.customersByPaymentTypeList;
          countInfo = '${hcPro.totalPenaltyCount}';
          totalAmountInfo = amountFormat(hcPro.totalPenalty);
          staffName = hcPro.selectedStaffName ?? '';
          staffType = hcPro.isSearchingExecutive
              ? 'Sales Executive'
              : hcPro.isSearchingSalesman
                  ? 'Salesman'
                  : hcPro.isSearchingDriver
                      ? 'Driver'
                      : hcPro.searchText;
          routeName = cashierPro.searchStaffRoute.join(',');
        } else if (fromWhere == "HC") {
          final hcPro =
              Provider.of<HeadCashierMainProvider>(context, listen: false);
          final cashierPro =
              Provider.of<CashierProvider>(context, listen: false);
          list = cashierPro.customersByPaymentTypeList;
          countInfo = '${hcPro.penaltyCount}';
          totalAmountInfo = '${hcPro.penalty}';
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
          list = cashierPro.customersByPaymentTypeList;
          countInfo = '${cashierPro.totalPenaltyCount}';
          totalAmountInfo = amountFormat(cashierPro.totalPenalty);
          staffName = cashierPro.searchStaffName ?? '';
          staffType = cashierPro.searchStaffType;
          routeName = cashierPro.searchStaffRoute.join(',');
        }

        if (list.isEmpty) {
          showToast("No Data found to export");
          return;
        }

        BottleLossExcelService.exportBottleLossExcel(
          bottleLossList: list,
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



class shortageExcess extends StatelessWidget {
  String fromWhere;
  String? dataType;

  shortageExcess({
    super.key,
    required this.fromWhere,
    this.dataType,
  });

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
                        Consumer2<HeadCashierDashboardScreenProvider,DashboardScreenProvider>(
                            builder: (context21, hcDPro,dashPro, child) {
                              return InkWell(
                                onTap: () {
                                  if (fromWhere == "CASHIER") {
                                    back(context);
                                  } else if(fromWhere=="HC"){
                                    back(context);
                                  }else if(fromWhere=="FINANCE"){
                                    dashPro.backSale();
                                  }else if(fromWhere=="BM"||fromWhere=="GM"){
                                    back(context);
                                  }else if(fromWhere=="sale"){
                                    back(context);
                                  }
                                  else {
                                    hcDPro.showBackHeadCashierInfo();
                                  }
                                },
                                child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                              );
                            }
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: _getTitle(),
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
                          constraints.maxWidth > 1000
                              ? Expanded(flex: 1, child: _buildSummarySection())
                              : _buildSummarySection(),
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

  String _getTitle() {
    if (dataType == "Shortage") return "Shortage";
    if (dataType == "Excess") return "Excess";
    return "Shortage/Excess";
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
                    return Text_Widget(
                      text: cashierPro.searchStaffRoute.isNotEmpty
                          ? cashierPro.searchStaffRoute.join(',')
                          : '',
                      fontSize: 14,
                      fontweight: wt600,
                      color: black1111,
                    );
                  }
              )
            ],
          ),
          sizedBoxHT10,
          _buildSalesByCardHeader(),
          sizedBoxHT10,
          fromWhere=="DASHBOARD"||fromWhere=="FINANCE"|| fromWhere=="BM" ||fromWhere=="GM"|| fromWhere=="sale"?
          SizedBox():
          fromWhere == "HC"
              ? Consumer<HeadCashierMainProvider>(
              builder: (context32, cashierPro, child) {
                return _buildSalesmanCard(
                  cashierPro.isSearchingExecutive
                      ? 'Sales Executive'
                      : cashierPro.isSearchingSalesman
                      ? 'Salesman'
                      : cashierPro.isSearchingDriver
                      ? 'Driver'
                      : cashierPro.searchText,
                  cashierPro.selectedStaffName ?? '',
                  Colors.black,
                );
              }
          )
              : Consumer<CashierProvider>(
              builder: (context32, cashierPro, child) {
                return cashierPro.isRouteReportSelected?SizedBox():_buildSalesmanCard(
                  cashierPro.searchStaffType,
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
                  Image.asset('assets/finantialManager/penalty.png', scale: 4),
                  const SizedBox(width: 8),
                  Text(
                    _getTitle(),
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
          fromWhere == "FINANCE"||fromWhere == "BM"||fromWhere=="GM"?
          Consumer<FinanaceManagerMainProvider>(
              builder: (context21, cashierPro, child) {
                int count;
                double totalAmount;
                  count = cashierPro.customersByPaymentTypeList.fold<int>(
                    0,
                        (sum, item) => sum + ((item['quantity'] ?? 0) as int),
                  );

                  totalAmount = cashierPro.customersByPaymentTypeList.fold<double>(
                    0.0,
                        (sum, item) => sum + (((item['price'] ?? 0.0) as num).toDouble() * ((item['quantity'] ?? 0) as int)),
                  );

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn('$count', 'Count'),
                    _buildSummaryColumn('${amountFormat(totalAmount)} AED', 'Amount'),
                  ],
                );
              }
          ):
          Consumer<CashierProvider>(
              builder: (context21, cashierPro, child) {
                int count;
                double totalAmount;

                if (fromWhere == "HC"||fromWhere == "sale") {
                  final hcPro = Provider.of<HeadCashierMainProvider>(context21, listen: false);
                  if (dataType == 'Excess') {
                    count = hcPro.excessCount;
                    totalAmount = hcPro.excessAmount;
                  } else {
                    count = hcPro.shortageCount;
                    totalAmount = hcPro.shortageAmount;
                  }
                } else {
                  count = cashierPro.customersByPaymentTypeList.fold<int>(
                    0,
                        (sum, item) => sum + ((item['quantity'] ?? 0) as int),
                  );

                  totalAmount = cashierPro.customersByPaymentTypeList.fold<double>(
                    0.0,
                        (sum, item) => sum + (((item['price'] ?? 0.0) as num).toDouble() * ((item['quantity'] ?? 0) as int)),
                  );
                }

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn('$count', 'Count'),
                    _buildSummaryColumn('${amountFormat(totalAmount)} AED', 'Amount'),
                  ],
                );
              }
          )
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
                      color: blue51C2,
                    ),
                  )
              ),
              TextSpan(
                  text: ' AED',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: blue51C2,
                    ),
                  )
              ),
            ],
          ),
        )
            : Text(
            value,
            style: GoogleFonts.poppins(
              textStyle: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: blue51C2,
              ),
            )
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
        fromWhere == "FINANCE"||fromWhere == "BM"||fromWhere=="GM"?
        Expanded(
          child: Consumer<FinanaceManagerMainProvider>(
              builder: (context34, cashierPro, child) {
                return cashierPro.customersByPaymentTypeList.isNotEmpty
                    ? ListView.separated(
                  itemCount: cashierPro.customersByPaymentTypeList.length,
                  padding: EdgeInsets.zero,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(
                      cashierPro.customersByPaymentTypeList[index], index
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
              }
          ),
        ):
        fromWhere == "sale"?
        Expanded(
          child: Consumer<HeadCashierMainProvider>(
              builder: (context34, hcPro, child) {

                List<Map<String, dynamic>> flattenedList = [];

                for (var item in hcPro.customersByPaymentTypeList) {
                  String route = item['route'] ?? '';
                  List<dynamic> products = item['products'] ?? [];

                  if (products.isNotEmpty) {
                    for (var product in products) {
                      String productName = (product['productName'] ?? product['product_name'] ?? '').toString();
                      int qty = ((product['qty'] ?? product['quantity'] ?? 0) as num).toInt();
                      double price = ((product['price'] ?? product['PRICE'] ?? 0) as num).toDouble();

                      flattenedList.add({
                        'route': route,
                        'product_name': productName,
                        'quantity': qty,
                        'price': price,
                      });
                    }
                  } else {
                    String productName = (item['product_name'] ?? item['productName'] ?? '').toString();
                    int qty = ((item['quantity'] ?? item['qty'] ?? 0) as num).toInt();
                    double price = ((item['price'] ?? item['PRICE'] ?? 0) as num).toDouble();

                    flattenedList.add({
                      'route': route,
                      'product_name': productName,
                      'quantity': qty,
                      'price': price,
                    });
                  }
                }

                return flattenedList.isNotEmpty
                    ? ListView.separated(
                  itemCount: flattenedList.length,
                  padding: EdgeInsets.zero,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(
                      flattenedList[index], index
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
              }
          ),
        ):
        Expanded(
          child: Consumer<CashierProvider>(
              builder: (context34, cashierPro, child) {
                return cashierPro.customersByPaymentTypeList.isNotEmpty
                    ? ListView.separated(
                  itemCount: cashierPro.customersByPaymentTypeList.length,
                  padding: EdgeInsets.zero,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(
                      cashierPro.customersByPaymentTypeList[index], index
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
              }
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    final headers = ['SL No.', 'Route', 'Product', 'Quantity', 'Amount', 'Total Amount'];

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) {
          final isProductColumn = header == 'Product';
          return Expanded(
            flex: header == 'Product' ? 2 : 1,
            child: Align(
              alignment: isProductColumn ? Alignment.centerLeft : Alignment.center,
              child: Text(
                header,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: black1111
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
    double qty = (row['quantity'] ?? 0).toDouble();
    double amount = (row['price'] ?? 0).toDouble();
    double totalAmount = qty * amount;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      child: Row(
        children: [
          // SL No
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
          // Route
          Expanded(
            flex: 1,
            child: Text(
              row['route'] ?? '',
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
          // Product Name
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                row['product_name'] ?? '',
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
          // Quantity
          Expanded(
            flex: 1,
            child: Text(
              '${row['quantity'] ?? 0}',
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
          // Amount (Price)
          Expanded(
            flex: 1,
            child: Text(
              '${row['price']?.toStringAsFixed(2) ?? '0.00'} AED',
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
            child: Text(
              '${totalAmount.toStringAsFixed(2)} AED',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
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
        final cashierPro =
            Provider.of<CashierProvider>(context, listen: false);

        List<Map<String, dynamic>> list = [];
        String countInfo = '0';
        String totalAmountInfo = '0';
        String staffName = '';
        String staffType = '';
        final String routeName = cashierPro.searchStaffRoute.isNotEmpty
            ? cashierPro.searchStaffRoute.join(',')
            : '';

        if (fromWhere == "FINANCE" ||
            fromWhere == "BM" ||
            fromWhere == "GM") {
          final financePro =
              Provider.of<FinanaceManagerMainProvider>(context, listen: false);
          list = financePro.customersByPaymentTypeList;
          final int count = list.fold<int>(
            0,
            (sum, item) => sum + ((item['quantity'] ?? 0) as num).toInt(),
          );
          final double totalAmount = list.fold<double>(
            0.0,
            (sum, item) =>
                sum +
                (((item['price'] ?? 0.0) as num).toDouble() *
                    ((item['quantity'] ?? 0) as num).toInt()),
          );
          countInfo = '$count';
          totalAmountInfo = totalAmount.toStringAsFixed(2);
        } else if (fromWhere == "sale") {
          final hcPro =
              Provider.of<HeadCashierMainProvider>(context, listen: false);

          for (var item in hcPro.customersByPaymentTypeList) {
            String route = item['route'] ?? '';
            List<dynamic> products = item['products'] ?? [];

            if (products.isNotEmpty) {
              for (var product in products) {
                String productName = (product['productName'] ??
                        product['product_name'] ??
                        '')
                    .toString();
                int qty =
                    ((product['qty'] ?? product['quantity'] ?? 0) as num)
                        .toInt();
                double price =
                    ((product['price'] ?? product['PRICE'] ?? 0) as num)
                        .toDouble();

                list.add({
                  'route': route,
                  'product_name': productName,
                  'quantity': qty,
                  'price': price,
                });
              }
            } else {
              String productName =
                  (item['product_name'] ?? item['productName'] ?? '')
                      .toString();
              int qty =
                  ((item['quantity'] ?? item['qty'] ?? 0) as num).toInt();
              double price =
                  ((item['price'] ?? item['PRICE'] ?? 0) as num).toDouble();

              list.add({
                'route': route,
                'product_name': productName,
                'quantity': qty,
                'price': price,
              });
            }
          }

          if (dataType == 'Excess') {
            countInfo = '${hcPro.excessCount}';
            totalAmountInfo = hcPro.excessAmount.toStringAsFixed(2);
          } else {
            countInfo = '${hcPro.shortageCount}';
            totalAmountInfo = hcPro.shortageAmount.toStringAsFixed(2);
          }
        } else if (fromWhere == "HC") {
          final hcPro =
              Provider.of<HeadCashierMainProvider>(context, listen: false);
          list = cashierPro.customersByPaymentTypeList;
          if (dataType == 'Excess') {
            countInfo = '${hcPro.excessCount}';
            totalAmountInfo = hcPro.excessAmount.toStringAsFixed(2);
          } else {
            countInfo = '${hcPro.shortageCount}';
            totalAmountInfo = hcPro.shortageAmount.toStringAsFixed(2);
          }
          staffName = hcPro.selectedStaffName ?? '';
          staffType = hcPro.isSearchingExecutive
              ? 'Sales Executive'
              : hcPro.isSearchingSalesman
                  ? 'Salesman'
                  : hcPro.isSearchingDriver
                      ? 'Driver'
                      : hcPro.searchText;
        } else {
          list = cashierPro.customersByPaymentTypeList;
          final int count = list.fold<int>(
            0,
            (sum, item) => sum + ((item['quantity'] ?? 0) as num).toInt(),
          );
          final double totalAmount = list.fold<double>(
            0.0,
            (sum, item) =>
                sum +
                (((item['price'] ?? 0.0) as num).toDouble() *
                    ((item['quantity'] ?? 0) as num).toInt()),
          );
          countInfo = '$count';
          totalAmountInfo = totalAmount.toStringAsFixed(2);
          if (fromWhere != "DASHBOARD" && !cashierPro.isRouteReportSelected) {
            staffName = cashierPro.searchStaffName ?? '';
            staffType = cashierPro.searchStaffType;
          }
        }

        if (list.isEmpty) {
          showToast("No Data found to export");
          return;
        }

        ShortageExcessExcelService.exportShortageExcessExcel(
          shortageExcessList: list,
          reportTitle: _getTitle(),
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
