import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchControllers.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Finance Manager(Web)/Controllers/dashboardScreenController.dart';
import '../../../Finance Manager(Web)/Controllers/finance_manager_controllers.dart';
import '../../../Finance Manager(Web)/views/Corporate Customers/widgets/custom_tabs_for_FM.dart';
import '../../../Finance Manager(Web)/views/DashboardScreen/widgets/summerySection.dart';
import '../../../Finance Manager(Web)/views/DashboardScreen/widgets/tableDataForSalesByCard.dart';

class SalesByCardDetailScreenBranch extends StatelessWidget {
  SalesByCardDetailScreenBranch({super.key});



  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(body:
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child:
      Consumer<FinanceManagerController>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Column(
          children: [
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                  color: Colors
                      .transparent, // Changed transparent to Colors.transparent
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: CupertinoColors.inactiveGray.withOpacity(0.34))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      back(context);
                    },
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Color(
                                  0x14000000), // #00000014 in ARGB format
                              blurRadius: 16.0, // Similar to the blur effect
                              spreadRadius: 0.0, // No spread
                              offset:
                              Offset(0, 0), // x and y offset (0px 0px)
                            ),
                          ],
                          shape: BoxShape.circle),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: grey4F4F,
                        size: 16,
                      ),
                    ),
                  ),
                  sizedBoxWT15,
                  Expanded(
                    flex: 3,
                    child: Text_Widget(
                      text: "Sales By Card",
                      fontSize: 13,
                      fontweight: FontWeight.w600,
                      color: black1111,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                width: width,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.30),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [

                    Expanded(
                      flex: 3,
                      child: Consumer<BranchController>(
                          builder: (context,val,child) {
                            return Column(
                              children: [


                                sizedBoxHT20,
                                Padding(
                                  padding: const EdgeInsets.only(left: 15),
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 32,
                                        width: 32,
                                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(7)),
                                        child: Image.asset(
                                          "assets/images/ariffkhanimage.png",
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                      sizedBoxWT8,
                                      Column(
                                        children: [
                                          Text_Widget(
                                            text: "Arif Khan",
                                            fontSize: 14,
                                            fontweight: FontWeight.w500,
                                            color: black1111,
                                          ),
                                          RichText(
                                            text: TextSpan(
                                              children: [
                                                TextSpan(
                                                  text: 'EMP ID ',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontWeight: wt400,
                                                    color: grey5454,
                                                  ),
                                                ),
                                                WidgetSpan(
                                                  child: Text(
                                                    '1030',
                                                    style: TextStyle(
                                                      fontSize: 12,
                                                      fontWeight: wt600,
                                                      color: blue008E,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                      sizedBoxWT10,
                                      FilterButtonCard(
                                        label: "All",
                                        isSelected: val.selectedFilter == "ALL",
                                        onTap: () => val.updateFilter("ALL"),
                                      ),
                                      sizedBoxWT5,
                                      FilterButtonCard(
                                        label: "Ariff Muhammed",
                                        isSelected: val.selectedFilter == "Ariff Muhammed",
                                        onTap: () => val.updateFilter("Ariff Muhammed"),
                                      ),
                                      sizedBoxWT5,
                                      FilterButtonCard(
                                        label: "Zainul Abidin",
                                        isSelected: val.selectedFilter == "Zainul Abidin",
                                        onTap: () => val.updateFilter("Zainul Abidin"),
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxHT15,
                                Expanded(
                                    child: _getContentForSelectedCategory(
                                        selectedCategory, context)),
                              ],
                            );
                          }
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: _buildSummarySection(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    ));
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "All":
        return TableDataForSalesByCard();
      case "Ariff Muhammed":
        return TableDataForSalesByCard();
      case "Aminah Zahra":
        return TableDataForSalesByCard();
      case "Khalid Al-Mansoor":
        return TableDataForSalesByCard();
      case "Fatima Noor":
        return TableDataForSalesByCard();
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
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

Widget _buildSalesByCardHeader() {
  return Container(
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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSummaryColumn('20', 'Count'),
            _buildSummaryColumn('170 AED', 'Payments'),
          ],
        ),
      ],
    ),
  );
}

Widget _buildSummarySection() {
  return Container(
    margin: const EdgeInsets.all(10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 65,),
        _buildSalesByCardHeader(),
        sizedBoxHT10,
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
          decoration: BoxDecoration(
              color: Colors.white, // Background color of the container
              boxShadow: [
                BoxShadow(
                  color: Color(0x1A000000), // Shadow color with 10% opacity
                  offset: Offset(0, 1),    // Horizontal and vertical offset
                  blurRadius: 20,         // Blur radius
                  spreadRadius: 0,        // Spread radius
                ),
              ],
              borderRadius: BorderRadius.circular(13)
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                  "Total Routes",
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: wt600,
                      color: black1111,
                    ),
                  )
              ),
              Text(
                  "500",
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: wt600,
                      color: black1111,
                    ),
                  )
              ),
            ],
          ),
        ),
        sizedBoxHT10,
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
          decoration: BoxDecoration(
              color: Colors.white, // Background color of the container
              boxShadow: [
                BoxShadow(
                  color: Color(0x1A000000), // Shadow color with 10% opacity
                  offset: Offset(0, 1),    // Horizontal and vertical offset
                  blurRadius: 20,         // Blur radius
                  spreadRadius: 0,        // Spread radius
                ),
              ],
              borderRadius: BorderRadius.circular(13)
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                  "Completed",
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: wt600,
                      color: black1111,
                    ),
                  )
              ),
              Text(
                  "450",
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: wt600,
                      color: black1111,
                    ),
                  )
              ),
            ],
          ),
        ),
        sizedBoxHT10,
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 8,horizontal: 10),
          decoration: BoxDecoration(
              color: Colors.white, // Background color of the container
              boxShadow: [
                BoxShadow(
                  color: Color(0x1A000000), // Shadow color with 10% opacity
                  offset: Offset(0, 1),    // Horizontal and vertical offset
                  blurRadius: 20,         // Blur radius
                  spreadRadius: 0,        // Spread radius
                ),
              ],
              borderRadius: BorderRadius.circular(13)
          ),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                  "Pending Routes",
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: wt600,
                      color: redD90000,
                    ),
                  )
              ),
              Text(
                  "50",
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: wt600,
                      color: redD90000,
                    ),
                  )
              ),
            ],
          ),
        )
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




class FilterButtonCard extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  FilterButtonCard({required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? blue2C3F : whiteFFFF,
          border: Border.all(color: isSelected?Colors.transparent:grey9B9B),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            color: isSelected ? Colors.white : grey5454,
          ),
        ),
      ),
    );
  }
}


class TableDataForSalesByCard extends StatelessWidget {
  const TableDataForSalesByCard({
    super.key,
  });

  static List<Map<String, String>> _getPaymentHistory() {
    return [
      {
        "Product": "Five Gallon",
        "Count": "200",
        "4 AED": "50",
        "5 AED": "50",
        "6.5 AED": "100",
        "Total Amount": "1100 AED"
      },
      {
        "Product": "Mini Water Dispenser",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "250 AED"
      },
      {
        "Product": "Hot & Cool Dispenser",
        "Count": "20",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "800 AED"
      },
      {
        "Product": "Manual Pump",
        "Count": "20",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "100 AED"
      },
      {
        "Product": "Bottle Rak",
        "Count": "20",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "200 AED"
      },
      {
        "Product": "220 ml",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "100 AED"
      },
      {
        "Product": "330 ml",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "100 AED"
      },
      {
        "Product": "500 ml",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "100 AED"
      },
      {
        "Product": "1.5 L",
        "Count": "10",
        "4 AED": "",
        "5 AED": "",
        "6.5 AED": "",
        "Total Amount": "100 AED"
      },
      {
        "Product": "Coupon Book AED 375",
        "Count": "2",
        "4 AED": "",
        "5 AED": "50",
        "6.5 AED": "",
        "Total Amount": "750 AED"
      },
      {
        "Product": "Coupon Book AED 320",
        "Count": "2",
        "4 AED": "",
        "5 AED": "50",
        "6.5 AED": "",
        "Total Amount": "640 AED"
      },
      {
        "Product": "Coupon Book AED 160",
        "Count": "4",
        "4 AED": "",
        "5 AED": "50",
        "6.5 AED": "",
        "Total Amount": "640 AED"
      },
      {
        "Product": "Coupon Book AED 65",
        "Count": "5",
        "4 AED": "",
        "5 AED": "50",
        "6.5 AED": "",
        "Total Amount": "325 AED"
      },
      {
        "Product": "Total",
        "Count": "320",
        "4 AED": "200 AED",
        "5 AED": "250 AED",
        "6.5 AED": "650 AED",
        "Total Amount": "4215 AED"
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: _buildMainTableSection(),
    );
  }

  Widget _buildMainTableSection() {
    final paymentHistory = _getPaymentHistory();

    return Container(
      margin: const EdgeInsets.all(8),
      decoration: _buildBoxDecoration(),
      child: Column(
        children: [
          _buildTableHeader(),
          Expanded(
            child: ListView.separated(
              // padding: const EdgeInsets.all(8),
              itemCount: paymentHistory.length,
              separatorBuilder: (_, __) => const Divider(
                color: Color(0xFFE6E6E6),
                height: 1,
                thickness: 1,
              ),
              itemBuilder: (context, index) {
                return _buildPaymentRow(paymentHistory[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    const headers = [
      'Product',
      'Count',
      '4 AED',
      '5 AED',
      '6.5 AED',
      'Total Amount'
    ];
    return Container(
      color: const Color(0xFFF3F8FF),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers
            .map((header) => Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Text(
              header,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ))
            .toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, String> payment) {
    final isTotal = payment["Product"] == "Total";

    return Container(
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: payment.entries
            .map((entry) => Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 10.0),
            child: Text(
              entry.value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ))
            .toList(),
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
                  color: Colors.green,
                ),
              ),
              TextSpan(
                text: ' AED',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600],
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
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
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
          offset: const Offset(0, 16),
          blurRadius: 16,
          spreadRadius: -2,
        ),
      ],
    );
  }
// Widget _buildSalesByCardHeader() {
//   return Container(
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(13),
//       image: const DecorationImage(
//         image: AssetImage('assets/images/Component 22.png'),
//         fit: BoxFit.cover,
//       ),
//       boxShadow: [
//         BoxShadow(
//           color: Colors.black.withOpacity(0.2),
//           offset: const Offset(0, 16),
//           blurRadius: 16,
//           spreadRadius: -2,
//         ),
//       ],
//     ),
//     padding: const EdgeInsets.all(12),
//     child: Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Align(
//           alignment: Alignment.centerLeft,
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//             decoration: BoxDecoration(
//               color: const Color(0xFFEBEBEB),
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Image.asset(
//                   iconImg,
//                   scale: 2.5,
//                   color: themeColor,
//                 ),
//                 const SizedBox(width: 8),
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         const SizedBox(height: 15),
//         Row(
//           children: [
//             Column(
//               children: [
//                 Text('$count',
//                     style: TextStyle(
//                         fontSize: 24, color: themeColor, fontWeight: wt600)),
//                 Text('Count',
//                     style: TextStyle(
//                         fontSize: 12, color: grey5454, fontWeight: wt500)),
//               ],
//             ),
//             Spacer(),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     Text('$amount',
//                         style: TextStyle(
//                             fontSize: 24,
//                             color: themeColor,
//                             fontWeight: wt600)),
//                     Text(' AED',
//                         style: TextStyle(
//                             fontSize: 17,
//                             color: grey5454,
//                             fontWeight: wt600)),
//                   ],
//                 ),
//                 Text('Amount',
//                     style: TextStyle(
//                         fontSize: 12, color: grey5454, fontWeight: wt500)),
//               ],
//             ),
//           ],
//         ),
//       ],
//     ),
//   );
// }
}
