import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/abuDhabi_details_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Controllers/HeadCashierMainProvider.dart';
import '../../../Controllers/head_cashier_controllers.dart';

class CorporateCustomersScreen extends StatelessWidget {
  CorporateCustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final mainPro = Provider.of<HeadCashierMainProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierProvider>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Container(
          height: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 4,
                spreadRadius: -1,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: const Offset(0, 16),
                blurRadius: 16,
                spreadRadius: -2,
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Corporate Customers',
                    fontSize: 16,
                    fontweight: wt500,
                  ),
                  InkWell(
                    onTap: () {
                      provider.showCorporateRequests();
                      DateTime day = DateTime.now();
                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));

                      mainPro.fetchCorporateCustomersDateWiseRequests(firstDate, endDate);
                    },
                    child: Container(
                      padding:

                          EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                          border: Border.all(color: blue3F9D, width: 1),
                          borderRadius: BorderRadius.circular(30)),
                      child: Row(
                        children: [
                          Image.asset(
                              'assets/finantialManager/corporaterequests.png',
                              scale: 4),
                          sizedBoxWT10,
                          Text_Widget(
                            text: 'Corporate Requests',
                            fontSize: 14,
                            fontweight: wt500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
              Expanded(child: corporateCutomerList(context))
            ],
          ),
        );
      }),
    );
  }

}



class CorporateCustomersScreenBm extends StatelessWidget {
  CorporateCustomersScreenBm({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    final mainPro = Provider.of<HeadCashierMainProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Consumer<HeadCashierProvider>(builder: (context, value, child) {
        String selectedCategory = value.selectedTab;
        return Container(
          height: double.infinity,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: whiteFFFF,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(0, 4),
                blurRadius: 4,
                spreadRadius: -1,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                offset: const Offset(0, 16),
                blurRadius: 16,
                spreadRadius: -2,
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Corporate Customers',
                    fontSize: 16,
                    fontweight: wt500,
                  ),
                  // InkWell(
                  //   onTap: () {
                  //     provider.showCorporateRequests();
                  //     DateTime day = DateTime.now();
                  //     DateTime firstDate = DateTime(day.year, day.month, day.day);
                  //     DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                  //
                  //     mainPro.fetchCorporateCustomersDateWiseRequests(firstDate, endDate);
                  //   },
                  //   child: Container(
                  //     padding:
                  //
                  //         EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  //     decoration: BoxDecoration(
                  //         border: Border.all(color: blue3F9D, width: 1),
                  //         borderRadius: BorderRadius.circular(30)),
                  //     child: Row(
                  //       children: [
                  //         Image.asset(
                  //             'assets/finantialManager/corporaterequests.png',
                  //             scale: 4),
                  //         sizedBoxWT10,
                  //         Text_Widget(
                  //           text: 'Corporate Requests',
                  //           fontSize: 14,
                  //           fontweight: wt500,
                  //           color: blue3F9D,
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // )
                ],
              ),
              Expanded(child: corporateCutomerListBm(context))
            ],
          ),
        );
      }),
    );
  }

}
