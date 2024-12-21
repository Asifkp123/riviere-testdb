import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

class AmountCard extends StatelessWidget {
  final String title;
  final String amount;

  AmountCard({required this.title, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.1),
            spreadRadius: 3,
            blurRadius: 3,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title,
              style:
                  TextStyle(fontSize: 18, color: grey5454, fontWeight: wt400)),
          Text(amount,
              style: TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w600, color: black0000)),
        ],
      ),
    );
  }
}

// Stats Grid Widget




// Stat Card Widget

