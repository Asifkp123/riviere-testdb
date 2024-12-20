import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontWeights.dart';

class PaymentHistoryForHeadCashier extends StatelessWidget {
  const PaymentHistoryForHeadCashier({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentHistory = [
      {"date": "12/05/2024", "method": "Bank", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Bank", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Bank", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Bank", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Check", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Check", "amount": "1500.0 AED"},
      {"date": "12/05/2024", "method": "Check", "amount": "1500.0 AED"},
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              _buildUserHeader(context),
              sizedBoxHT10,
              _buildTableHeader(),
              sizedBoxHT10,
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: paymentHistory.length + 1,
                  separatorBuilder: (context, index) => const Divider(
                    color: Color(0xFFE6E6E6),
                    thickness: 1,
                  ),
                  itemBuilder: (context, index) {
                    if (index == paymentHistory.length) {
                      return const SizedBox.shrink();
                    }
                    final payment = paymentHistory[index];
                    return _buildPaymentItem(payment);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserHeader(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenController>(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 4,
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 8),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 24,
                color: Color(0xff1C1B1F),
              ),
              onPressed: () {
                provider.backToPreviousCustomerScreen();
              }),
          sizedBoxWT10,
          Image.asset(
            'assets/images/user 2.png',
            scale: 1.5,
          ),
          sizedBoxWT15,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Muhammed Al Waris P',
                  style: TextStyle(
                      fontSize: 14, fontWeight: wt500, color: black1111),
                ),
                sizedBoxHT3,
                Text(
                  '+0548392361',
                  style: TextStyle(
                      fontSize: 14, color: black1111, fontWeight: wt400),
                ),
                sizedBoxHT5,
                Container(
                  padding: const EdgeInsets.only(
                      top: 1, bottom: 1, left: 10, right: 10),
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(20)),
                  child: Text_Widget(
                    text: 'Corporate',
                    fontSize: 12,
                    fontweight: wt500,
                    color: blue3F9D,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text_Widget(
              text: 'Date',
              fontSize: 16,
              fontweight: wt500,
              color: black1111,
            ),
          ),
          Expanded(
            child: Text_Widget(
              text: 'Method',
              fontSize: 16,
              fontweight: wt500,
              color: black1111,
            ),
          ),
          Expanded(
            child: Text_Widget(
              text: 'Amount',
              fontSize: 16,
              fontweight: wt500,
              color: black1111,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentItem(Map<String, String> payment) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text_Widget(
            text: payment["date"]!,
            fontSize: 12,
            fontweight: wt500,
            color: black1111,
          ),
        ),
        Expanded(
          child: Text_Widget(
            text: payment["method"]!,
            fontSize: 12,
            fontweight: wt500,
            color: black1111,
          ),
        ),
        Expanded(
          child: Text_Widget(
            text: payment["amount"]!,
            fontSize: 12,
            fontweight: wt500,
            color: black1111,
          ),
        ),
      ],
    );
  }
}
