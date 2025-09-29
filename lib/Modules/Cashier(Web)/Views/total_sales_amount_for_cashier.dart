import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Cashier(Web)/Controllers/casher_controller.dart';
import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';
import '../../Head Cashier/Controllers/HeadCashierMainProvider.dart';
import '../../Head Cashier/Controllers/headCashierDashboardScreenController.dart';


// class TotalSalesAmountForCashier extends StatelessWidget {
//   String fromWhere;
//    TotalSalesAmountForCashier({super.key,required this.fromWhere});
//   @override
//   Widget build(BuildContext context) {
//     return LayoutBuilder(
//       builder: (context,BoxConstraints constraints) {
//         return Scaffold(
//           backgroundColor: whiteFFFF,
//           body: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//             child: Column(
//                   children: [
//                     Row(
//                       children: [
//                         Consumer<HeadCashierDashboardScreenProvider>(
//                             builder: (context21,hcDPro,child) {
//                               return InkWell(
//                                 onTap: () {
//                                   if(fromWhere=="CASHIER"){
//                                     back(context);
//                                   } else if(fromWhere=="HC"){
//                                     hcDPro.showBackHeadCashierInfo();
//                                   }else{
//                                     hcDPro.backToPreviousScreen();
//                                   }
//
//                                 },
//                                 child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
//                               );
//                             }
//                         ),
//                         sizedBoxWT10,
//                         Text_Widget(
//                           text: 'Total Sales Amount',
//                           fontSize: 16,
//                           fontweight: wt600,
//                           color: black1111,
//                         ),
//                       ],
//                     ),
//                    sizedBoxHT10,
//
//                     Expanded(
//                       child: Row(
//                         children: [
//
//                           constraints.maxWidth>1000? Expanded(
//                             flex: 1,
//                             child: _buildSummarySection(),
//                           ):_buildSummarySection(),
//
//                           sizedBoxWT10,
//
//                           Expanded(
//                             flex: 3,
//                             child: Container(
//                               padding: const EdgeInsets.all(8),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 boxShadow: [
//                                   BoxShadow(
//                                     offset: const Offset(0, 4),
//                                     blurRadius: 10,
//                                     spreadRadius: -2,
//                                     color: Colors.black.withOpacity(0.1),
//                                   ),
//                                 ],
//                               ),
//                               child: Column(
//                                 children: [
//                                   Expanded(child: _buildMainTableSection(context))
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 )
//
//           ),
//         );
//       }
//     );
//   }
//
//
//   Widget _buildSummarySection() {
//     return Container(
//       width: 230,
//       margin: const EdgeInsets.all(10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                width: 30,
//                 height: 30,
//                 padding: const EdgeInsets.all(6),
//                 decoration: const BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: blue8ED0,
//                 ),
//                 child: Image.asset(
//                   'assets/images/cashierRoute.png',
//                 ),
//               ),
//               sizedBoxWT5,
//               Consumer<CashierProvider>(
//                   builder: (context32,cashierPro,child) {
//                   return Text_Widget(text: cashierPro.searchStaffRoute.isNotEmpty?cashierPro.searchStaffRoute.join(','):'',
//                     fontSize: 14,fontweight: wt600,color: black1111,);
//                 }
//               )
//             ],
//           ),
//           sizedBoxHT10,
//           _buildSalesByCardHeader(),
//           sizedBoxHT10,
//           Consumer<CashierProvider>(
//               builder: (context32,cashierPro,child) {
//               return _buildSalesmanCard(cashierPro.searchStaffType, cashierPro.searchStaffName, Colors.black);
//             }
//           ),
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
//
//
//   Widget _buildSalesmanCard(String title, String value, Color valueColor) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
//       decoration: _buildBoxDecoration(),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: GoogleFonts.poppins(
//                  textStyle: TextStyle(
//                    fontSize: 12,
//                    fontWeight: wt500,
//                    color: grey5454,
//                  ),
//             )
//           ),
//           sizedBoxHT3,
//           Text(
//             value,
//             style: GoogleFonts.poppins(
//               textStyle: TextStyle(
//                 fontSize: 14,
//                 fontWeight: wt500,
//                 color: valueColor,
//               ),
//             )
//           ),
//         ],
//       ),
//     );
//   }
//
//
//   Widget _buildSalesByCardHeader() {
//     return Container(
//       width: double.infinity,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(13),
//         image: const DecorationImage(
//           image: AssetImage('assets/images/Component 22.png'),
//           fit: BoxFit.cover,
//         ),
//         boxShadow: const [
//           BoxShadow(
//             color: Color(0x1A000000),
//             offset: Offset(0, 1),
//             blurRadius: 20,
//             spreadRadius: 0,
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.only(top: 12,bottom: 12,left: 14,right: 14),
//       child: Column(
//         children: [
//           Consumer<CashierProvider>(
//             builder: (context32,cashierPro,child) {
//               return Text_Widget(
//                 text: "${amountFormat(cashierPro.totalSalesAmount)} AED",
//                 fontSize: 32,
//                 fontweight: wt800,
//                 color: blue3F9D,
//               );
//             }
//           ),
//           const SizedBox(height: 8),
//           Text_Widget(
//             text: "Total Sales Amount",
//             fontSize: 12,
//             fontweight: wt500,
//             color: grey5454,
//           ),
//         ],
//       ),
//     );
//   }
//
//   BoxDecoration _buildBoxDecoration() {
//     return BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(13),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.2),
//           offset: const Offset(0, 4),
//           blurRadius: 10,
//           spreadRadius: -2,
//         ),
//       ],
//     );
//   }
//
//   Widget _buildMainTableSection(BuildContext context) {
//     return Column(
//       children: [
//         _buildTableHeader(),
//         Expanded(
//           child: Consumer<CashierProvider>(
//             builder: (context34,cashierPro,child) {
//               return ListView.separated(
//                 itemCount: cashierPro.totalSalesProductsHistory.length,
//                 separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
//                 itemBuilder: (context, index) => _buildPaymentRow(cashierPro.totalSalesProductsHistory[index]),
//               );
//             }
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildTableHeader() {
//     const headers = ['Product', 'Count', 'Total Amount'];
//     return Container(
//       color: blueF3FF,
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       child: Row(
//         children: headers.map((header) {
//           final isProductColumn = header == 'Product';
//           return Expanded(
//             flex: isProductColumn ? 2 : 1,
//             child: Align(
//               alignment: isProductColumn ? Alignment.centerLeft : Alignment.center,
//               child: Padding(
//                 padding: isProductColumn ? const EdgeInsets.only(left: 12) : EdgeInsets.zero,
//                 child: Text(
//                   header,
//                   textAlign: TextAlign.center,
//                   style: GoogleFonts.poppins(
//                     textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: black1111),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
//
//   Widget _buildPaymentRow(Map<String, dynamic> row) {
//     final isTotal = row["name"] == "Total";
//     return Container(
//       color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
//         child: Row(
//           children: [
//             Expanded(
//               flex: 2,
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(row['name'] ?? '', style:GoogleFonts.poppins(
//                   textStyle:  TextStyle(
//                     fontSize: 14,
//                     fontWeight:isTotal ?wt600: wt500,
//                     color:  Colors.black,
//                   ),
//                 )),
//               ),
//             ),
//             Expanded(
//               flex: 1,
//               child: Align(
//                 alignment: Alignment.center,
//                 child: Text('${row['count']}',  style:GoogleFonts.poppins(
//                   textStyle:  TextStyle(
//                     fontSize: 14,
//                     fontWeight:isTotal ?wt600: wt500,
//                     color:  Colors.black,
//                   ),),
//               ),
//             ),
//             ),
//             Expanded(
//               flex: 1,
//               child: Align(
//                 alignment: Alignment.center,
//                 child: Text('${row['totalAmount'].toStringAsFixed(2)} AED',
//                     textAlign: TextAlign.right,
//                   style:GoogleFonts.poppins(
//                     textStyle:  TextStyle(
//                       fontSize: 14,
//                       fontWeight:isTotal ?wt600: wt500,
//                       color:  Colors.black,
//                     ),),
//               ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//
// }


class TotalSalesAmountForCashier extends StatelessWidget {
  String fromWhere;

  TotalSalesAmountForCashier({super.key,required this.fromWhere});
  @override
  Widget build(BuildContext context) {
    print("frome where "+fromWhere);
    return LayoutBuilder(
        builder: (context,BoxConstraints constraints) {
          return Scaffold(
            backgroundColor: whiteFFFF,
            body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Consumer<HeadCashierDashboardScreenProvider>(
                            builder: (context21,hcDPro,child) {
                              return InkWell(
                                onTap: () {
                                  if(fromWhere=="CASHIER"){
                                    back(context);
                                  } else if(fromWhere=="HC"){
                                    hcDPro.showBackHeadCashierInfo();
                                  }else if(fromWhere=="DASHBOARD"){
                                    hcDPro.backInfoScreen();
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
                          text: 'Total Sales Amount',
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
          // Consumer<CashierProvider>(
          //     builder: (context32,cashierPro,child) {
          //       return _buildSalesmanCard(cashierPro.searchStaffType, cashierPro.searchStaffName, Colors.black);
          //     }
          // ),
          sizedBoxHT10,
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
              print("total amount"+hcProvider.totalSalesAmount.toString());
              return Text_Widget(
                text: "${hcProvider.totalSalesAmount} AED",
                fontSize: 32,
                fontweight: wt800,
                color: blue3F9D,
              );
            },
          ) : fromWhere == "HC"
              ? Consumer<HeadCashierMainProvider>(
            builder: (context, hcProvider, child) {
              print("total dffamount"+hcProvider.totalSaleAmount.toString());
              return Text_Widget(
                text: "${hcProvider.totalSaleAmount} AED",
                fontSize: 32,
                fontweight: wt800,
                color: blue3F9D,
              );
            },
          )
              : Consumer<CashierProvider>(
            builder: (context32, cashierPro, child) {
              print("total amountttttttttt"+cashierPro.totalSalesAmount.toString());
              return Text_Widget(
                text: "${amountFormat(cashierPro.totalSalesAmount)} AED",
                fontSize: 32,
                fontweight: wt800,
                color: blue3F9D,
              );
            },
          ),
          const SizedBox(height: 8),
          Text_Widget(
            text: "Total Sales Amount",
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
    return Column(
      children: [
        _buildTableHeader(),
        Expanded(
          child: Consumer<CashierProvider>(
              builder: (context34,cashierPro,child) {
                return ListView.separated(
                  itemCount: cashierPro.totalSalesProductsHistory.length,
                  separatorBuilder: (_, __) => const Divider(color: greyDADA, height: 1),
                  itemBuilder: (context, index) => _buildPaymentRow(cashierPro.totalSalesProductsHistory[index], index),
                );
              }
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    const headers = ['Sl No', 'Product', 'Count', 'Total Amount'];
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) {
          final isProductColumn = header == 'Product';
          final isSlNoColumn = header == 'Sl No';
          return Expanded(
            flex: isProductColumn ? 2 : 1,
            child: Align(
              alignment: isProductColumn ? Alignment.centerLeft : Alignment.center,
              child: Padding(
                padding: isProductColumn ? const EdgeInsets.only(left: 12) : EdgeInsets.zero,
                child: Text(
                  header,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: black1111),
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
    final isTotal = row["name"] == "Total";
    return Container(
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.center,
                child: Text(isTotal ? '' : '${index + 1}', style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: isTotal ? wt600 : wt500,
                    color: Colors.black,
                  ),
                )),
              ),
            ),
            Expanded(
              flex: 2,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(row['name'] ?? '', style:GoogleFonts.poppins(
                  textStyle:  TextStyle(
                    fontSize: 14,
                    fontWeight:isTotal ?wt600: wt500,
                    color:  Colors.black,
                  ),
                )),
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.center,
                child: Text('${row['count']}',  style:GoogleFonts.poppins(
                  textStyle:  TextStyle(
                    fontSize: 14,
                    fontWeight:isTotal ?wt600: wt500,
                    color:  Colors.black,
                  ),),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Align(
                alignment: Alignment.center,
                child: Text('${row['totalAmount'].toStringAsFixed(2)} AED',
                  textAlign: TextAlign.right,
                  style:GoogleFonts.poppins(
                    textStyle:  TextStyle(
                      fontSize: 14,
                      fontWeight:isTotal ?wt600: wt500,
                      color:  Colors.black,
                    ),),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


}
