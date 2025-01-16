import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class CorporateCustomersForCashier extends StatelessWidget {
  const CorporateCustomersForCashier({super.key});

  static List<Map<String, String>> _getPaymentHistory() {
    return [
      {"Customers": "Zayd ibn Khalid", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},
      {"Customers": "Amina bint Rafiq", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},
      {"Customers": "Omar ibn Tariq", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},
      {"Customers": "Fatima al-Sadiq", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},
      {"Customers": "Hassan ibn Jamil", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},
      {"Customers": "Layla bint Zahir", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},
      {"Customers": "Ali ibn Rashid", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347", "Time": "12.40 PM"},
      {"Customers": "Samira bint Noor", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},
      {"Customers": "Yusuf ibn Malik", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},
      {"Customers": "Nadia bint Asim", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},
      {"Customers": "Khalid ibn Zain", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},
      {"Customers": "Sara bint Idris", "Bottle": "8","Prize":"4 AED", "Customer ID": "ID987456","Mobile number":"055 748 3347",  "Time": "12.40 PM"},


    ];
  }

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
                      InkWell(
                        onTap: () {
                          back(context);
                        },
                        child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Corporate Customers',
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
                                Expanded(child: _buildMainTableSection())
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
              Text_Widget(text: 'Route 115', fontSize: 14,fontweight: wt600,color: black1111,)
            ],
          ),
          sizedBoxHT10,
          _buildSalesByCardHeader(),
          sizedBoxHT10,
          _buildSalesmanCard('Salesman 1', 'Sanil Abid', Colors.black),
          sizedBoxHT10,
          _buildSalesmanCard('Salesman 2', 'Muhammed Noushad', Colors.black),
          sizedBoxHT10,
          _buildSalesmanCard('Driver', 'Muhammed Ameen', Colors.black),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSummaryColumn('69', 'Count'),
              _buildSummaryColumn('280 AED', 'Bottle Quantity'),
            ],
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
                      color: blue8ED0,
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
                color: blue8ED0,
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

  Widget _buildMainTableSection() {
    final paymentHistory = _getPaymentHistory();

    return Column(
      children: [
        _buildTableHeader(),
        Expanded(
          child: ListView.builder(
            itemCount: paymentHistory.length * 2,
            itemBuilder: (context, index) {
              if (index.isOdd) {

                return const Divider(
                  color: greyDADA,
                  height: 1,
                  thickness: 1,
                );
              }
              final rowIndex = index ~/ 2;
              return _buildPaymentRow(paymentHistory[rowIndex]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    const headers = ['Customers', 'Bottle', 'Prize', 'Customer ID', 'Mobile number', 'Time'];

    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: headers.map((header) {
          return Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Text(
                  header,
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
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

  Widget _buildPaymentRow(Map<String, String> payment) {
    final isTotal = payment["Customers"] == "Total";
    final keys = ['Customers', 'Bottle', 'Prize', 'Customer ID', 'Mobile number', 'Time'];

    return Container(
      color: isTotal ? const Color(0xFFF0F0F0) : Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: keys.map((key) {
          final isProductColumn = key == 'Customers';
          return Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: isProductColumn
                    ? const EdgeInsets.only(left: 12)
                    : const EdgeInsets.only(left: 12),
                child: Text(
                  payment[key] ?? '',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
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

}
