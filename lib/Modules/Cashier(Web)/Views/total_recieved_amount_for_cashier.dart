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

class TotalReceivedAmountForCashier extends StatelessWidget {
  String fromWhere;
  final bool isHeadCashier;
   TotalReceivedAmountForCashier({super.key,required this.fromWhere,this.isHeadCashier = false,});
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
                            print("frome............"+fromWhere);
                            return InkWell(
                              onTap: () {
                                if(fromWhere=="CASHIER"){
                                  back(context);
                                }else if(fromWhere=="DASHBOARD"){
                                  print("print...........");
                                  hcDPro.backToPreviousScreen();
                                  }else if(fromWhere=="HC"){
                                  hcDPro.showBackHeadCashierInfoRc();
                                }else if(fromWhere=="FINANCE"){
                                  dashPro.backSale();
                                }else if(fromWhere=="BM") {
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
                        sizedBoxWT10,
                        Text_Widget(
                          text: 'Total Received Amount',
                          fontSize: 16,
                          fontweight: wt600,
                          color: black1111,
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
          Consumer<CashierProvider>(
              builder: (context32,cashierPro,child) {
                print("object "+ cashierPro.searchStaffName,);
                return isHeadCashier
                    ? const SizedBox.shrink() // Show empty SizedBox when headCashier is true
                    :  _buildSalesmanCard(cashierPro.searchStaffType, cashierPro.searchStaffName, Colors.black);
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
            style:GoogleFonts.poppins(
              textStyle:  TextStyle(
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
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 1),
            blurRadius: 20,
            spreadRadius: 0,
          ),
        ],
      ),
      padding: const EdgeInsets.only(top: 12,bottom: 12,left: 14,right: 14),
      child: Column(
        children: [
          fromWhere == "DASHBOARD"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context, hcProvider, child) {
              return Text_Widget(
                text: "${amountFormat(
                    (hcProvider.totalSalesByCashAmount + hcProvider.totalSalesByCardAmount+ hcProvider.shortageAmount) - hcProvider.depositReturnedAmount.abs()
                )} AED",
                fontSize: 32,
                fontweight: wt800,
                color: greenCB00,
              );
            },
          ): fromWhere == "FINANCE" ||fromWhere == "BM"
              ? Consumer<FinanaceManagerMainProvider>(
            builder: (context, hcProvider, child) {
              return Text_Widget(
                text: "${amountFormat(
                    (hcProvider.totalSalesByCashAmount + hcProvider.totalSalesByCardAmount+ hcProvider.shortageAmount) - hcProvider.depositReturnedAmount.abs()
                )} AED",
                fontSize: 32,
                fontweight: wt800,
                color: greenCB00,
              );
            },
          ): fromWhere == "HC"?
          Consumer<HeadCashierMainProvider>(
            builder: (context32,cashier,child) {
              return Text_Widget(
                text: "${amountFormat(
                    cashier.cashReceived ?? 0.0
                )} AED",
                fontSize: 32,
                fontweight: wt800,
                color: greenCB00,
              );
            }
          ):
          Consumer<CashierProvider>(
              builder: (context32,cashier,child) {
                return Text_Widget(
                  text: "${amountFormat(
                      (cashier.totalSalesByCashAmount + cashier.totalSalesByCardAmount+ cashier.shortageAmount) - cashier.depositReturnedAmount.abs()
                  )} AED",
                  fontSize: 32,
                  fontweight: wt800,
                  color: greenCB00,
                );
              }
          ),
          sizedBoxHT8,
          Text_Widget(
            text: "Total Received Amount",
            fontSize: 12,
            fontweight: wt500,
            color: grey5454,
          ),
        ],
      ),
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
        fromWhere == "FINANCE"||fromWhere=="BM"?
        Expanded(
          child: Consumer<FinanaceManagerMainProvider>(
              builder: (context34,cashierPro,child) {
                return cashierPro.customersByCashReceivedList.isNotEmpty?
                ListView.separated(
                  itemCount: cashierPro.customersByCashReceivedList.length,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(cashierPro.customersByCashReceivedList[index],index),
                ):Container(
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
          child: Consumer<CashierProvider>(
              builder: (context34,cashierPro,child) {
                return cashierPro.customersByCashReceivedList.isNotEmpty?
                  ListView.separated(
                  itemCount: cashierPro.customersByCashReceivedList.length,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(cashierPro.customersByCashReceivedList[index],index),
                ):Container(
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
    const headers = ['SL No.','Customer Name', 'Mobile number', 'Customer Id','Product','Price','Qty',"Cash","Card","Total","Time"];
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
  Widget _buildPaymentRow(Map<String, dynamic> row, int index) {
    // ✅ Convert product list safely
    List<Map<String, dynamic>> productList = [];
    if (row['products'] != null && row['products'] is List) {
      productList = List<Map<String, dynamic>>.from(row['products']);
    }

    // If no products exist, still show one empty row
    if (productList.isEmpty) {
      productList.add({'productName': '', 'price': 0, 'qty': 0});
    }

    return Column(
      children: List.generate(productList.length, (i) {
        final product = productList[i];

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.black12)),
          ),
          child: Row(
            children: [
              // SL No. (only on first row)
              Expanded(
                flex: 1,
                child: Text(
                  i == 0 ? '${index + 1}' : '',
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

              // Customer Name (only on first row)
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    i == 0 ? (row['customer name'] ?? '') : '',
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

              // Mobile number (only on first row)
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    i == 0 ? (row['customer phone'] ?? '') : '',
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

              // Customer ID (only on first row)
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    i == 0 ? (row['customer id'] ?? '') : '',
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

              // Product Name
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    product['productName'] ?? '',
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),

              // Price
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    (product['price'] ?? 0).toStringAsFixed(2),
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),

              // Qty
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    (product['qty'] ?? 0).toString(),
                    style: GoogleFonts.poppins(
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),

              // Cash (only on first row)
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    i == 0 ? '${(row['by cash'] ?? 0).toStringAsFixed(2)} AED' : '',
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

              // Card (only on first row)
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    i == 0 ? '${(row['by card'] ?? 0).toStringAsFixed(2)} AED' : '',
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

              // Total (only on first row)
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    i == 0 ? '${(row['totalAmount'] ?? 0).toStringAsFixed(2)} AED' : '',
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

              // Time (only on first row)
              Expanded(
                flex: 1,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    i == 0 ? outputTimeFormat.format(row['time']) : '',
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
              ),
            ],
          ),
        );
      }),
    );
  }
}
