import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/allCustomers_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reportSalesReport_Screen.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'customerNotReachable_Screen.dart';
import 'customerRefused_Screen.dart';

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,

      // appBar:
      // Appbar_Widget(
      //   title: 'Customers',
      //   onBackPressed: (){},
      //   height: height/12.7,),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Consumer<MainProvider>(builder: (context, value, child) {
              return Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Container(
                  height: height / 16.86,
                  width: width / 1.06,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconTextButton_Widget(
                          onPressed: () {
                            value.updateCustomersScreenTab('Customers');
                          },
                          image: 'assets/icons/customers_Icon.png',
                          scale: 3,
                          label: 'Customers',
                          iconColor:
                              value.currentCustomersScreenTabItem == 'Customers'
                                  ? whiteFFFF
                                  : blue3F9D,
                          borderRadius: 8,
                          backgroundColor:
                              value.currentCustomersScreenTabItem == 'Customers'
                                  ? blue3F9D
                                  : greyF4F5,
                          labelColor:
                              value.currentCustomersScreenTabItem == 'Customers'
                                  ? whiteFFFF
                                  : blue3F9D,
                          width: width / 3.3,
                          height: height / 28.1,
                        ),
                        sizedBoxWT10,
                        IconTextButton_Widget(
                          onPressed: () {
                            value.updateCustomersScreenTab('Customer Refused');
                          },
                          image: 'assets/icons/refused_Icon.png',
                          scale: 1.8,
                          iconColor: value.currentCustomersScreenTabItem ==
                                  'Customer Refused'
                              ? whiteFFFF
                              : blue3F9D,
                          label: 'Customer Refused',
                          borderRadius: 8,
                          backgroundColor:
                              value.currentCustomersScreenTabItem ==
                                      'Customer Refused'
                                  ? blue3F9D
                                  : greyF4F5,
                          labelColor: value.currentCustomersScreenTabItem ==
                                  'Customer Refused'
                              ? whiteFFFF
                              : blue3F9D,
                          width: width / 2.3,
                          height: height / 28.1,
                        ),
                        sizedBoxWT10,
                        IconTextButton_Widget(
                          onPressed: () {
                            value.updateCustomersScreenTab(
                                'Customer Not Reachable');
                          },
                          image: 'assets/icons/notRefused_Icon.png',
                          iconColor: value.currentCustomersScreenTabItem ==
                                  'Customer Not Reachable'
                              ? whiteFFFF
                              : blue3F9D,
                          label: 'Customer Not Reachable',
                          scale: 1.8,
                          borderRadius: 8,
                          backgroundColor:
                              value.currentCustomersScreenTabItem ==
                                      'Customer Not Reachable'
                                  ? blue3F9D
                                  : greyF4F5,
                          labelColor: value.currentCustomersScreenTabItem ==
                                  'Customer Not Reachable'
                              ? whiteFFFF
                              : blue3F9D,
                          width: width / 1.8,
                          height: height / 28.1,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            Consumer<MainProvider>(builder: (context, value, child) {
              return value.currentCustomersScreenTabItem == 'Customers'
                  ? AllCustomersScreen()
                  : value.currentCustomersScreenTabItem == 'Customer Refused'
                      ? CustomerRefused_Screen()
                      : CustomerNotReacheble_Screen();
            }),
          ],
        ),
      ),
    );
  }
}
