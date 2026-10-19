import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/allCustomers_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reportSalesReport_Screen.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Driver/views/specialOrderRequest.dart';
import '../SalesManager/Widgets/showBottomSheet/showBottomSheetSalesManager.dart';
import 'customerNotReachable_Screen.dart';
import 'customerRefused_Screen.dart';


class CustomersScreen extends StatelessWidget {
  String userId,userName,userPhone,region,regionId;
   CustomersScreen({super.key,required this.userId,required this.userName,required this.userPhone,required this.region,required this.regionId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var isWeb=width>600;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification scrollInfo) {
          if (scrollInfo.metrics.pixels >=
              scrollInfo.metrics.maxScrollExtent - 250) {
            final saleExPro =
                Provider.of<SalesExecutiveProvider>(context, listen: false);
            if (saleExPro.hasMoreCustomerSearchResults &&
                !saleExPro.isLoadingMoreCustomers &&
                !saleExPro.isLoadingCustomers) {
              saleExPro.loadMoreSearchCustomers();
            }
          }
          return false;
        },
        child: SingleChildScrollView(
          child: Column(
          children: [
            Consumer3<MainProvider,SalesExecutiveProvider,SalesExecutiveHomeScreenProvider>(
                builder: (context48, value,salesExPro,salesExHomePro,child) {
              return Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Container(
                  height:isWeb?70: height / 16.86,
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
                            salesExPro.clearCustomerSearch();
                            value.updateCustomersScreenTab('Customers');
                          },
                          image: 'assets/icons/customers_Icon.png',
                          scale: 3.3,
                          fontSize: isWeb?14:12,
                          label: 'All Customers',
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
                          height: isWeb?50:height / 28.1,
                        ),
                        sizedBoxWT10,
                        IconTextButton_Widget(
                          onPressed: () {
                            salesExPro.clearCustomerSearch();
                            value.updateCustomersScreenTab('My Referrals');
                            DateTime day = DateTime.now();
                            DateTime firstDate = DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                            salesExPro.clearCalenderVariables();
                            salesExPro.fetchCustomers(firstDate,endDate,"Referral",userId,salesExPro.homeSelectedRoute,regionId);
                          },
                          image: 'assets/refferal.png',
                          scale: 3.3,
                          fontSize: isWeb?14:12,
                          iconColor: value.currentCustomersScreenTabItem ==
                                  'My Referrals'
                              ? whiteFFFF
                              : blue3F9D,
                          label: value.currentCustomersScreenTabItem == 'My Referrals'?
                          'My Referrals (${salesExPro.filterCustomersList.length.toString()})':'My Referrals',
                          borderRadius: 8,
                          backgroundColor:
                              value.currentCustomersScreenTabItem ==
                                      'My Referrals'
                                  ? blue3F9D
                                  : greyF4F5,
                          labelColor: value.currentCustomersScreenTabItem ==
                                  'My Referrals'
                              ? whiteFFFF
                              : blue3F9D,
                          width: width / 2.3,
                          height: isWeb?50:height / 28.1,
                        ),
                        sizedBoxWT10,
                        IconTextButton_Widget(
                          onPressed: () {
                            print("222222");
                            salesExPro.clearCustomerSearch();
                            value.updateCustomersScreenTab('Inactive');
                            DateTime day = DateTime.now();
                            DateTime firstDate = DateTime(day.year, day.month, day.day);
                            DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                            salesExPro.fetchCustomers(firstDate,endDate,"Inactive",userId,salesExPro.homeSelectedRoute,regionId);

                            salesExPro.clearCalenderVariables();
                          },
                          image: 'assets/icons/inactive.png',
                          fontSize: isWeb?14:12,
                          iconColor:
                              value.currentCustomersScreenTabItem == 'Inactive'
                                  ? whiteFFFF
                                  : blue3F9D,
                          label: 'Inactive',
                          scale: 3.3,
                          borderRadius: 8,
                          backgroundColor:
                              value.currentCustomersScreenTabItem == 'Inactive'
                                  ? blue3F9D
                                  : greyF4F5,
                          labelColor:
                              value.currentCustomersScreenTabItem == 'Inactive'
                                  ? whiteFFFF
                                  : blue3F9D,
                          width: width / 2.5,
                          height: isWeb?50:height / 28.1,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            Consumer<MainProvider>(
                builder: (context15, value, child) {
              return
                value.currentCustomersScreenTabItem == 'Customers'
                  ? AllCustomersScreen(userId:userId, userName:userName,userPhone: userPhone,region: region,regionId:regionId,fromWhere: '',)
                  : value.currentCustomersScreenTabItem == 'My Referrals'
                  ? CustomerReferral_Screen(userId: userId,userName:userName,userPhone: userPhone,region: region,regionId:regionId,fromWhere: '',)
                  : CustomerInactive_Screen(userId: userId,region: region,regionId:regionId);
            }),
          ],
        ),
      )),
    );
  }
}
