import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';


class TotalReceivedAmountScreen extends StatelessWidget {
  const TotalReceivedAmountScreen({super.key});

  static const List<Map<String, String>> _paymentHistory = [
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
  ];

  static const List<String> _headers = ['Routs', 'Settled Amount'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  Expanded(child: _buildMainTableSection()),
                ],
              ),
            ),

          ],
        ),
      ),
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
      color: Colors.blue.shade50,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: _headers
            .map(
              (header) => Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child:
              Text_Widget(text: header, fontSize: font16,fontweight:wt600,textAlign: TextAlign.start,)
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
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(text:
                          payment[key] ?? '',
                          fontSize: font14,
                            fontweight: wt500,
                        ),
                        Text_Widget(text:
                          "Region",
                            fontSize: font12,
                            color: Colors.grey,

                        ),
                      ],
                    ),
                  ),
                ]
                    : [
                  Text_Widget(text:
                  payment[key] ?? '',
                    fontSize: font14,
                    fontweight: wt500,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          offset: const Offset(0, 2),
          blurRadius: 8,
        ),
      ],
    );
  }
}

