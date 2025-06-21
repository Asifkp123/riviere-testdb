import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../../../../../Constants/myColors.dart';
import '../../../Controllers/headCashierDashboardScreenController.dart';

class SummerySectionForHeadCashier extends StatelessWidget {
  const SummerySectionForHeadCashier(
      {super.key,
      required this.title,
      required this.themeColor,
      required this.count,
      required this.amount,
      required this.iconImg});
  final String title;
  final Color themeColor;
  final String count;
  final String amount;
  final String iconImg;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: Consumer<HeadCashierDashboardScreenProvider>(
        builder: (context1,value1,child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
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
                        padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEBEBEB),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              iconImg,
                              scale: 2.5,
                              color: themeColor,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              title,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Column(
                          children: [
                            Text('$count',
                                style: TextStyle(
                                    fontSize: 24,
                                    color: themeColor,
                                    fontWeight: wt600)),
                            Text('Count',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: grey5454,
                                    fontWeight: wt500)),
                          ],
                        ),
                        Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text('$amount',
                                    style: TextStyle(
                                        fontSize: 24,
                                        color: themeColor,
                                        fontWeight: wt600)),
                                Text(' AED',
                                    style: TextStyle(
                                        fontSize: 17,
                                        color: grey5454,
                                        fontWeight: wt600)),
                              ],
                            ),
                            Text('Amount',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: grey5454,
                                    fontWeight: wt500)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _buildTotalRoutesCard('Total Routes', value1.totalRouteCount.toString(), Colors.black),
              const SizedBox(height: 10),
              _buildTotalRoutesCard('Completed', value1.completedSettlementCount.toString(), Colors.black),
              const SizedBox(height: 10),
              _buildTotalRoutesCard('Pending Routes', value1.pendingSettlementCount.toString(), Colors.red),
            ],
          );
        }
      ),
    );
  }

  Widget _buildTotalRoutesCard(String title, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
      decoration: _buildBoxDecoration(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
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
          offset: const Offset(0, 16),
          blurRadius: 16,
          spreadRadius: -2,
        ),
      ],
    );
  }
}
