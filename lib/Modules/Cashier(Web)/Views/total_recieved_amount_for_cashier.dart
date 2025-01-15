import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Constants/my_functions.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class TotalReceivedAmountForCashier extends StatelessWidget {
  const TotalReceivedAmountForCashier({super.key});

  static const List<Map<String, String>> _paymentHistory = [
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
  ];

  static const List<String> _headers = ['Routs', 'Settled Amount'];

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
                          text: 'Total Received Amount',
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
                                  Expanded(child: _buildMainTableSection(),

                                  ),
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
          Text_Widget(
            text: "10,460 AED",
            fontSize: 32,
            fontweight: wt800,
            color: green3F9D2C,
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

  Widget _buildMainTableSection() {
    return Column(
      children: [
        _buildTableHeader(),
        Expanded(
          child: ListView.separated(
            itemCount: _paymentHistory.length,
            separatorBuilder: (_, index) => const Divider(
              color: Colors.grey,
              height: 1,
            ),
            itemBuilder: (context, index) {

              if (index == _paymentHistory.length - 1) {
                return Column(
                  children: [
                    _buildPaymentRow(_paymentHistory[index]),
                    const Divider(
                      color: Colors.grey,
                      height: 1,
                    ),
                  ],
                );
              }
              return _buildPaymentRow(_paymentHistory[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader() {
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: _headers
            .map(
              (header) => Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                header,
                textAlign: TextAlign.start,
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: wt500,
                    color: Colors.black,
                  ),
                )
              ),
            ),
          ),
        )
            .toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, String> payment) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Row(
        children: _headers.map((key) {
          final isRoutsColumn = key == 'Routs';
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: isRoutsColumn
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.start,
                children: isRoutsColumn
                    ? [
                  const Icon(Icons.timeline, size: 18),
                 sizedBoxWT8,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          payment[key] ?? '',
                          style: GoogleFonts.poppins(
                            textStyle:  TextStyle(
                              fontSize: 14,
                              fontWeight: wt500,
                              color: black1111,
                            ),
                          )
                        ),
                        Text(
                          "Region",
                          style: GoogleFonts.poppins(
                            textStyle:  TextStyle(
                              fontSize: 12,
                              fontWeight: wt500,
                              color: grey5454,
                            ),
                          )
                        ),
                      ],
                    ),
                  ),
                ]
                    : [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: payment[key]?.split(' ')[0] ?? '',
                          style:GoogleFonts.poppins(
                            textStyle:  TextStyle(
                              fontSize: 16,
                              fontWeight: wt600,
                              color: black1111,
                            ),
                          )
                        ),
                        TextSpan(
                          text: ' ${payment[key]?.split(' ')[1] ?? ''}',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                              fontSize: 8,
                              fontWeight: wt600,
                              color: black1111,
                            ),
                          )
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

}
