import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../../../Sales Executive/models/salesReportModelForSe.dart';
import '../../../Controllers/dashboardScreenController.dart';
import '../../../Controllers/financeManagerMainProvider.dart';



class CouponBookSaleDetailScreen extends StatelessWidget {
  String fromWhere;
  CouponBookSaleDetailScreen({super.key,required this.fromWhere});


  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardScreenProvider>(
        builder: (context33,dashPro,child) {
          return LayoutBuilder(
              builder: (context,BoxConstraints constraints) {
                print("fromeeeeeeeeee"+fromWhere);
                return Scaffold(
                  backgroundColor: whiteFFFF,
                  body: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      child:Column(
                        children: [

                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  if(fromWhere=="CASHIER"){
                                    back(context);
                                  }else if(fromWhere=="HC"){
                                    back(context);
                                  }else if(fromWhere=="FINANCE"){
                                    dashPro.backSale();
                                  }else if(fromWhere=="BM"){
                                    back(context);
                                  }
                                  else{
                                    // hcDPro.backToPreviousScreen();
                                  }

                                },
                                child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: 'Sale by Coupon',
                                fontSize: 16,
                                fontweight: wt600,
                                color: black1111,
                              ),
                            ],
                          ),
                          sizedBoxHT20,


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
                  builder: (context32,cashierPro,child) {
                    return Text_Widget(text: cashierPro.searchStaffRoute.isNotEmpty?cashierPro.searchStaffRoute.join(','):'',
                      fontSize: 14,fontweight: wt600,color: black1111,);
                  }
              )
            ],
          ),
          sizedBoxHT10,
          _buildSalesByCardHeader(),
          sizedBoxHT10,
          fromWhere=="DASHBOARD"||fromWhere=="FINANCE"|| fromWhere=="BM" ?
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
                  Image.asset('assets/finantialManager/couponbooksale.png', scale: 4),
                  sizedBoxWT8,
                  Text(
                    'Coupon Book Sale',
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
          const SizedBox(height: 15),
          fromWhere == "HC"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context21, cashierPro, child) {
              print("count......."+cashierPro.totalSalesCouponCount.toString());
              print("amount......."+cashierPro.totalSalesCouponAmount.toString());
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${cashierPro.totalSalesCouponCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(cashierPro.totalSalesCouponAmount)} AED', 'Payments'),
                ],
              );
            },
          ):  fromWhere == "FINANCE"||fromWhere == "BM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context21, cashierPro, child) {
              print("count......."+cashierPro.totalSalesCouponCount.toString());
              print("amount......."+cashierPro.totalCouponBookSaleAmount.toString());
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSummaryColumn('${cashierPro.totalCouponBookSaleCount}', 'Count'),
                  _buildSummaryColumn('${amountFormat(cashierPro.totalCouponBookSaleAmount)} AED', 'Payments'),
                ],
              );
            },
          ):
          Consumer<CashierProvider>(
              builder: (context21,cashierPro,child) {
                print("count cash......."+cashierPro.totalSalesCouponCount.toString());
                print("amount cash......."+cashierPro.totalSalesCouponAmount.toString());
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSummaryColumn('${cashierPro.totalSalesCouponCount}', 'Count'),
                    _buildSummaryColumn('${amountFormat(cashierPro.totalSalesCouponAmount)} AED', 'Payments'),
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
                      color: violet13A2,
                    ),
                  )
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
                color: violet13A2,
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
    var height=MediaQuery.of(context).size.height;
    return Column(
      children: [
        _buildTableHeader(),
        fromWhere=="FINANCE" ||fromWhere=="BM"?
        Expanded(
          child:Consumer<FinanaceManagerMainProvider>(
              builder: (context34,cashierPro,child) {
                return  cashierPro.couponReportList.isNotEmpty? ListView.separated(
                  itemCount: cashierPro.couponReportList.length,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(cashierPro.couponReportList[index],index),
                ):
                Container(
                  height: height/2,
                  alignment:Alignment.center,
                  child:  Text_Widget(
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
          child:Consumer<CashierProvider>(
              builder: (context34,cashierPro,child) {
                return  cashierPro.couponReportList.isNotEmpty? ListView.separated(
                  itemCount: cashierPro.couponReportList.length,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(cashierPro.couponReportList[index],index),
                ):
                Container(
                  height: height/2,
                  alignment:Alignment.center,
                  child:  Text_Widget(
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
    const headers = ['SL No.','Customer Name', 'Mobile number', 'Coupon Name',"Amount","Time"];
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

  Widget _buildPaymentRow(SalesReportModelForSe row, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text('${index + 1}',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black))),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(row.customerName,
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: wt500,
                          color: Colors.black))),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(row.phone,
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: wt500,
                          color: Colors.black))),
            ),
          ),
          // Expanded(
          //   flex: 1,
          //   child: Align(
          //     alignment: Alignment.center,
          //     child: Text(row.customerId,
          //         style: GoogleFonts.poppins(
          //             textStyle: TextStyle(
          //                 fontSize: 14,
          //                 fontWeight: wt500,
          //                 color: Colors.black))),
          //   ),
          // ),

          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(
                  row.couponData.isNotEmpty
                      ? row.couponData.values
                      .map((e) => e['NAME'] ?? '')
                      .where((name) => name.isNotEmpty)
                      .join(", ")
                      : '-',
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: wt500,
                          color: Colors.black))),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text('${row.couponAmount.toStringAsFixed(2)} AED',
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: wt500,
                          color: Colors.black))),
            ),
          ),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.center,
              child: Text(outputTimeFormat.format(row.saleDate),
                  textAlign: TextAlign.right,
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          fontSize: 14,
                          fontWeight: wt500,
                          color: Colors.black))),
            ),
          ),
        ],
      ),
    );
  }
}



