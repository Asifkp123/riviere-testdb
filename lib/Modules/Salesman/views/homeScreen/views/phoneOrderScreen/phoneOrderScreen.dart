import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/createPhoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/cancelledOrdersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/customTabBar.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrdersList.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/advancedCreatePhoneOrderScreen.dart';
import '../../widgets/service_request_orderlist.dart';

class PhoneOrderScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRouteNumber;
  String fromWhere;
  String userDesignation;
   PhoneOrderScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.userRouteNumber,required this.fromWhere,required this.userDesignation,});

  @override
  Widget build(BuildContext context) {
    print(fromWhere+' FKR FKRF NR ');
    BranchManagerSalesProvider bmSalesProvider = Provider.of<BranchManagerSalesProvider>(
        context, listen: false);
    return Scaffold(
      backgroundColor: whiteF7F7,
      floatingActionButton:
          Visibility(visible: fromWhere!='BRANCH_MANAGER',
            child: Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
              builder: (context25,salesmanPro,salesHomePro,child) {
                return salesHomePro.currentTabPhoneOrder == "Pending"?
                fromWhere=="SALES_EXECUTIVE"?const SizedBox.shrink():
                  FloatingActionButton(
                    onPressed: () {
                      salesmanPro.clearPhoneOrderControllers();
                      callNext(CreatePhoneOrderScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userRouteNumber: userRouteNumber,
                        fromWhere: fromWhere, userDesignation: userDesignation,), context);
                      // back(context);
                    },
                    backgroundColor: blue3F9D,
                    shape: const CircleBorder(),
                    child: const Icon(
                      Icons.add,
                      color: whiteFFFF,
                    ),
                  ):const SizedBox.shrink();
              }
            ),
          ),
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "Phone Orders",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer2<SalesmenHomescreenProvider,SalesManProvider>(
                builder: (context58,salesHomePro,salesmanPro,child) {
                  return CustomTabBarPhoneOrder(
                    showServiceTab: true,
                    onCategorySelected: (category) async {
                      if(fromWhere!='BRANCH_MANAGER'){
                        final prefs = await SharedPreferences.getInstance();
                        String? region =   prefs.getString('region');
                        String? regionId = prefs.getString('regionId');
                        String? jobRole = prefs.getString('job_role');
                        // String? routeName = (prefs.getStringList('route') ?? []).first;
                        String? routeName = prefs.getString('route');
                        String? routeId =  (prefs.getStringList('routeId') ?? []).first;
                        print("kfidfnuvniuen : ${category.toUpperCase()}");
                        salesHomePro.selectCategoryPhoneOrder(category);
                        DateTime now = DateTime.now();
                        DateTime firstDate = DateTime(now.year, now.month, now.day);
                        DateTime endDate =
                        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                        salesmanPro.updatePhoneOrderDate(now);
                        salesmanPro.fetchPhoneOrdersForSalesMan(regionId!,jobRole!,routeName!,category.toUpperCase(),firstDate,endDate);
                      }else{

                        final prefs = await SharedPreferences.getInstance();
                        String? regionId = prefs.getString('regionId');

                        print("kfidfnuvniuen : ${category.toUpperCase()}");
                        salesHomePro.selectCategoryPhoneOrder(category);
                        DateTime now = DateTime.now();
                        DateTime firstDate = DateTime(now.year, now.month, now.day);
                        DateTime endDate =
                        firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                        salesmanPro.updatePhoneOrderDate(now);
                        salesmanPro.fetchPhoneOrdersForSalesMan(regionId!,
                            bmSalesProvider.salesmanDetails.staffJobRole,
                            bmSalesProvider.salesmanDetails.routeNumber.first,category.toUpperCase(),firstDate,endDate);
                      }



                    });
                }
              ),
              sizedBoxHT10,
              Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
                builder: (context23,salesmanPro,salesHomePro,child) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: SearchBar_Widget(
                          label: "Search",
                          onChanged: (text){
                            salesmanPro.searchPhoneOrdersList(text);
                          },
                        ),
                      ),
                      // if(salesHomePro.currentTabPhoneOrder=="Cancelled")
                        Expanded( flex: 2,
                          child: InkWell(
                            onTap: ()  {
                              salesmanPro.selectDateDialogue(
                                context: context,
                                lastDate:DateTime.now(),
                                firstDate: DateTime(2015),
                                initialDate:DateTime.now() ,
                                iconColor: blue3F9D,
                                onDateSelected: (DateTime selectedDate) async {
                                  if(fromWhere!='BRANCH_MANAGER'){
                                    final prefs = await SharedPreferences.getInstance();
                                    String section = prefs.getString('section')??"";
                                    String regionId =  prefs.getString('regionId')??"";
                                    String routeId = prefs.getStringList('routeId')?.first ?? '';
                                    String? jobRole = prefs.getString('job_role');
                                    String? routeNumber = prefs.getString('route');
                                    DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                    salesmanPro.updatePhoneOrderDate(selectedDate);
                                    await salesmanPro.fetchPhoneOrdersForSalesMan(regionId,jobRole!,routeNumber??"",salesHomePro.currentTabPhoneOrder.toUpperCase() ,firstDate,endDate);
                                  }else{
                                    final prefs = await SharedPreferences.getInstance();
                                    String regionId =  prefs.getString('regionId')??"";

                                    DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                    salesmanPro.updatePhoneOrderDate(selectedDate);
                                    await salesmanPro.fetchPhoneOrdersForSalesMan(regionId,bmSalesProvider.salesmanDetails.staffJobRole,
                                        bmSalesProvider.salesmanDetails.routeNumber.first,salesHomePro.currentTabPhoneOrder.toUpperCase() ,firstDate,endDate);
                                  }

                                },
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.only(left: 13),
                              padding: const EdgeInsets.symmetric(vertical: 13,),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text_Widget(text: salesmanPro.phoneOrderDate,fontSize: 14,
                                  ),
                                  const SizedBox(width: 8),
                                  const Icon(
                                    Icons.calendar_month,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                }
              ),
              sizedBoxHT10,
              Consumer<SalesmenHomescreenProvider>(
                  builder: (context58,salesHomePro,child) {
                  return getContentForSelectedCategory(salesHomePro.currentTabPhoneOrder,);
                }
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Pending":
        return PendingOrdersList(addedByPhone:addedByPhone,addedById: addedById,addedByName: addedByName, userDesignation: userDesignation,
          fromWhere: fromWhere,);
      // case "Service Requests":
      //   return IssueListScreen();
      case "Cancelled":
        return CancelledOrdersList(addedByPhone:addedByPhone,addedById: addedById,addedByName: addedByName,fromWhere: fromWhere);
      case "Completed":
        return CompletedOrdersList(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,fromWhere: fromWhere);
      default:
        return RescheduledOrdersList(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, userDesignation: userDesignation,fromWhere: fromWhere);
    }
  }
}
