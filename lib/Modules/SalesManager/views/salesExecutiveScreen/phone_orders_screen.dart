import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/phone_orders2_screen.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../controllers/salesExecutiveScreenController.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../Customers/widgets/CustomCustomersTabBar.dart';
import 'customerDetailScreenForSalesExective.dart';

class PhoneOrdersScreen extends StatelessWidget {
  String userName,route,userId,userPhone,userDesignation,from,whereFrom;
   PhoneOrdersScreen({super.key,required this.userDesignation,required this.route,required this.userId,required this.userName,required this.userPhone,
   required this.from,required this.whereFrom});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(
        title: 'Phone Orders',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Consumer2<SalesExecutiveScreenProvider, SalesManagerMainProvider>(
              builder: (context, value, smPRO, child) {
                String selectedCategory = value.selectedPhoneOrderCategory;
                return Column(
                  children: [
                    CustomCustomerTabBar(
                      categories: const ["Pending", "Completed","Rescheduled", 'Cancelled'],
                      selectedCategory: selectedCategory,
                      onCategorySelected: (category) {
                        value.setPhoneOrderCategory(category);

                        smPRO.fetchBasedOnCategory(
                          category: category,
                          from: from,
                          whereFrom: whereFrom,
                          route: route,
                          userId: userId,
                        );
                      },
                      // You can remove this or just keep it simple:
                      onTabIndexChanged: (index) {},
                    ),
                    sizedBoxHT10,
                    const SearchBar_Widget(
                      label: "Search",
                      textColor: grey9B9B,
                    ),
                    sizedBoxHT15,
                    _getContentForSelectedCategory(selectedCategory, context),
                  ],
                );
              },
            )

          ),
        ),
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    return Consumer<SalesManagerMainProvider>(
      builder: (context, salesmanager, _) {
        switch (category) {
          case "Pending":
            return pendingForPhoneOrders(context, userName, route, userId, userPhone, userDesignation, from);
          case "Completed":
            return completedForPhoneOrders(context, userName, route, userId, userPhone, userDesignation, from);
          case "Rescheduled":
            return rescheduleForPhoneOrders(context, userName, route, userId, userPhone, userDesignation, from);
          case "Cancelled":
            return cancelledForPhoneOrders(context, userName, route, userId, userPhone, userDesignation, from);
          default:
            return pendingForPhoneOrders(context, userName, route, userId, userPhone, userDesignation, from);
        }
      },
    );
  }


}

Widget pendingForPhoneOrders(BuildContext context,String userName,String route,String userId,String userPhone,String userDesignation,String from) {
  var width = MediaQuery.of(context).size.width;
  return Column(
    children: [
      Consumer<SalesManagerMainProvider>(
          builder: (context34,salesmanPro,child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(
                text: 'Phone Orders',
                fontSize: font14,
                fontweight: wt500,
              ),
              from=='Salesmanager'?
              InkWell(
                onTap: () {
                  salesmanPro.searchControllerSalesMan.clear();
                  callNext(PhoneOrders2Screen(addedByName: userName,
                    addedById: userId,
                    addedByPhone: userPhone,
                    userRouteNumber: route, fromWhere: 'SALESMANAGER', userDesignation: userDesignation,), context);

                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                      color: blue3F9D, borderRadius: BorderRadius.circular(30)),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.add_circle_outline_outlined,
                        color: whiteFFFF,
                        size: 16,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: 'Create Phone Orders',
                        fontSize: 14,
                        fontweight: wt500,
                        color: whiteFFFF,
                      )
                    ],
                  ),
                ),
              ):SizedBox.shrink(),
            ],
          );
        }
      ),
      sizedBoxHT15,
      Consumer<SalesManagerMainProvider>(
          builder: (context, value, child) {
            if (value.isLoadingPhoneOrder) {
              return const Center(child:Padding(
                padding: EdgeInsets.only(top: 80),
                child: CircularProgressIndicator(color: blue0DED,),
              ));
            }
            return value.filterSaleManagerPhoneOrdersList.isNotEmpty?
           ListView.builder(
            shrinkWrap: true,
            itemCount: value.filterSaleManagerPhoneOrdersList.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              var item=value.filterSaleManagerPhoneOrdersList[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () {
                    print("tapped");
                    final enquiryData = EnquiryModel.convertToEnquiry(item);
                    callNext(CustomerDetailScreenForSalesExecutive(customerData: enquiryData,
                     ), context);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              //  constraints: BoxConstraints(maxWidth: width/1.8,),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    CupertinoIcons.person,
                                    color: blue3F9D,
                                    size: 13,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 3, bottom: 3, left: 5),
                                    child: Text_Widget(
                                      text: item.customerCategory,
                                      fontSize: font11,
                                      color: blue3F9D,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // Spacer(),
                            // Container(
                            //   padding: EdgeInsets.symmetric(horizontal: 7),
                            //   height: 30,
                            //   decoration: BoxDecoration(
                            //       color: blueF3FF,
                            //       borderRadius: BorderRadius.circular(13)),
                            //   child: Row(
                            //     children: [
                            //       Image.asset("assets/icons/updateTimeIcon.png"),
                            //       sizedBoxWT5,
                            //       Center(
                            //         child: Text_Widget(
                            //           text: "12.30",
                            //           fontSize: 10,
                            //           fontweight: FontWeight.w400,
                            //         ),
                            //       )
                            //     ],
                            //   ),
                            // )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 4,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: item.buildingName,
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                    Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    height: 60,
                                    width: width / 5.5,
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(10),
                                        topRight: Radius.circular(10),
                                      ),
                                      color: blue8ED0,
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text_Widget(
                                          text:item.roomNumber.isNotEmpty?
                                          'Room':'Floor',
                                          fontSize: font14,
                                          color: whiteFFFF,
                                          fontweight: wt500,
                                        ),
                                        Text_Widget(
                                          text: item.roomNumber.isNotEmpty?item.roomNumber.toString():item.floor.toString(),
                                          fontSize: 20,
                                          fontweight: wt700,
                                          color: whiteFFFF,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Positioned(
                                    top: -2,
                                    left: 20,
                                    right: 20,
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                          bottomLeft: Radius.circular(2),
                                          bottomRight: Radius.circular(2)),
                                      child: Container(
                                        height: 4,
                                        width: 15,
                                        decoration: const BoxDecoration(
                                          color: whiteFFFF,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              Stack(
                                children: [
                                  Container(
                                    height: 28,
                                    width: width / 5.5,
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(10),
                                        bottomRight: Radius.circular(10),
                                      ),
                                      color: blue8ED0,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/icons/water_bottle.png",
                                          scale: 3.5,
                                        ),
                                        sizedBoxWT5,
                                        Text_Widget(
                                          text: item.fiveGallonBottle.toString(),
                                          fontSize: font16,
                                          color: whiteFFFF,
                                          fontweight: wt600,
                                        ),
                                      ],
                                    ),
                                  ),
                                  Positioned(
                                    bottom: -2,
                                    left: 15,
                                    right: 15,
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.only(
                                          topLeft: Radius.circular(2),
                                          topRight: Radius.circular(2)),
                                      child: Container(
                                        height: 4,
                                        width: 20,
                                        decoration: const BoxDecoration(
                                          color: whiteFFFF,
                                        ),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(
                            width: 14,
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Container(
                                  // width: width / 1.44,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: const Color.fromARGB(125, 244, 244, 245),
                                  ),
                                  padding:
                                  const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: item.customerName,
                                          color: black0000,
                                          fontweight: wt500,
                                          fontSize: font13),
                                      sizedBoxHT5,
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text: item.customerPhone,
                                                fontSize: font13,
                                                color: grey5A5A,
                                              ),
                                              item.customerStatus=="SALE"
                                                  ? Text_Widget(
                                                // text: 'dummy',
                                                text: item.customerId,
                                                fontSize: font13,
                                                color: grey5A5A,
                                              )
                                                  : const SizedBox(),
                                            ],
                                          ),

                                          Text_Widget(
                                            text:"${item.customerPrice.toStringAsFixed(1)} AED" ,
                                            fontSize: 13.5,
                                            fontweight: wt600,
                                            color: blue3F9D,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 13,
                                ),
                                FittedBox(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          color: const Color.fromARGB(125, 244, 244, 245),
                                        ),
                                        child: Row(

                                          children: [
                                            const Icon(
                                              Icons.corporate_fare_outlined,
                                              color: black0000,
                                              size: 14,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: item.buildingNumber,
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ),

                                      item.floor.isNotEmpty?
                                      Container(
                                        margin: const EdgeInsets.only(left: 10),
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          color: const Color.fromARGB(125, 244, 244, 245),
                                        ),
                                        child: Row(
                                          children: [
                                            Image.asset(
                                              "assets/icons/stacks.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: item.floor.toString(),
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ):const SizedBox.shrink(),
                                      const SizedBox(width: 10,),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 4, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          color: const Color.fromARGB(125, 244, 244, 245),
                                        ),
                                        child: Row(
                                          children: [
                                            Text_Widget(
                                              text: 'Route',
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: item.route,
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ):
            const Padding(
              padding: EdgeInsets.only(top: 80),
              child: Center(
                child: Text("No phone orders found"),
              ),
            );
        }
      )
    ],
  );
}

Widget completedForPhoneOrders(BuildContext context,String userName,String route,String userId,
    String  userPhone,String userDesignation,String from) {
  var width = MediaQuery.of(context).size.width;
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(
            text: 'Phone Orders',
            fontSize: font14,
            fontweight: wt500,
          ),
          from=='Salesmanager'?
          InkWell(
            onTap: () {
              callNext(PhoneOrders2Screen(addedByName: userName,
                addedById: userId,
                addedByPhone: userPhone,
                userRouteNumber: route, fromWhere: 'SALESMANAGER', userDesignation: userDesignation,), context);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                  color: blue3F9D, borderRadius: BorderRadius.circular(30)),
              child: Row(
                children: [
                  const Icon(
                    Icons.add_circle_outline_outlined,
                    color: whiteFFFF,
                    size: 16,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Create Phone Orders',
                    fontSize: 14,
                    fontweight: wt500,
                    color: whiteFFFF,
                  )
                ],
              ),
            ),
          ):SizedBox.shrink(),
        ],
      ),
      sizedBoxHT15,
      Consumer<SalesManagerMainProvider>(
          builder: (context, value, child) {
            if (value.isLoadingPhoneOrder) {
              return const Center(child:Padding(
                padding: EdgeInsets.only(top: 80),
                child: CircularProgressIndicator(color: blue0DED,),
              ));
            }
          return
            value.filterSaleManagerPhoneOrdersList.isNotEmpty?
            ListView.builder(
            shrinkWrap: true,
            itemCount: value.filterSaleManagerPhoneOrdersList.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              var item=value.filterSaleManagerPhoneOrdersList[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () {
                    final enquiryData = EnquiryModel.convertToEnquiry(item);
                    callNext(CustomerDetailScreenForSalesExecutive(customerData: enquiryData,), context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 3),
                                    child: Icon(
                                      CupertinoIcons.person,
                                      color: blue3F9D,
                                      size: 13,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 3, bottom: 3, left: 5),
                                    child: Text_Widget(
                                      text: item.customerCategory,
                                      fontSize: font11,
                                      color: blue3F9D,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 7),
                              height: 30,
                              decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(13)),
                              child: Row(
                                children: [
                                  Image.asset("assets/icons/updateTimeIcon.png"),
                                  sizedBoxWT5,
                                  const Center(
                                    child: Text_Widget(
                                      text: "Delivered Time 12.30",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                    ),
                                  )
                                ],
                              ),
                            ) // height: height/100,)
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 4,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text:item.buildingName,
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                        height: 60,
                                        width: width / 5.5,
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(10),
                                            topRight: Radius.circular(10),
                                          ),
                                          color: blue8ED0,
                                        ),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text_Widget(
                                              text:item.roomNumber.isNotEmpty?
                                              'Room':'Floor',
                                              fontSize: font14,
                                              color: whiteFFFF,
                                              fontweight: wt500,
                                            ),
                                            Text_Widget(
                                              text: item.roomNumber.isNotEmpty?item.roomNumber.toString():item.floor.toString(),
                                              fontSize: 20,
                                              fontweight: wt700,
                                              color: whiteFFFF,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: -2,
                                        left: 20,
                                        right: 20,
                                        child: ClipRRect(
                                          borderRadius: const BorderRadius.only(
                                              bottomLeft: Radius.circular(2),
                                              bottomRight: Radius.circular(2)),
                                          child: Container(
                                            height: 4,
                                            width: 15,
                                            decoration: const BoxDecoration(
                                              color: whiteFFFF,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Stack(
                                    children: [
                                      Container(
                                        height: 28,
                                        width: width / 5.5,
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(10),
                                            bottomRight: Radius.circular(10),
                                          ),
                                          color: blue8ED0,
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/icons/water_bottle.png",
                                              scale: 3.5,
                                            ),
                                            sizedBoxWT5,
                                            Text_Widget(
                                              text: item.fiveGallonBottle.toString(),
                                              fontSize: font16,
                                              color: whiteFFFF,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        bottom: -2,
                                        left: 15,
                                        right: 15,
                                        child: ClipRRect(
                                          borderRadius: const BorderRadius.only(
                                              topLeft: Radius.circular(2),
                                              topRight: Radius.circular(2)),
                                          child: Container(
                                            height: 4,
                                            width: 20,
                                            decoration: const BoxDecoration(
                                              color: whiteFFFF,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(
                                width: 14,
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      // width: width / 1.44,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color.fromARGB(125, 244, 244, 245),
                                      ),
                                      padding:
                                      const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                              text: item.customerName,
                                              color: black0000,
                                              fontweight: wt500,
                                              fontSize: font13),
                                          sizedBoxHT5,
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text_Widget(
                                                    text: item.customerPhone,
                                                    fontSize: font13,
                                                    color: grey5A5A,
                                                  ),
                                                  item.customerStatus=="SALE"
                                                      ? Text_Widget(
                                                    // text: 'dummy',
                                                    text: item.customerId,
                                                    fontSize: font13,
                                                    color: grey5A5A,
                                                  )
                                                      : const SizedBox(),
                                                ],
                                              ),

                                              Text_Widget(
                                                text:"${item.customerPrice.toStringAsFixed(1)} AED" ,
                                                fontSize: 13.5,
                                                fontweight: wt600,
                                                color: blue3F9D,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 13,
                                    ),
                                    FittedBox(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 8),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(12),
                                              color: const Color.fromARGB(125, 244, 244, 245),
                                            ),
                                            child: Row(

                                              children: [
                                                const Icon(
                                                  Icons.corporate_fare_outlined,
                                                  color: black0000,
                                                  size: 14,
                                                ),
                                                const SizedBox(
                                                  width: 2,
                                                ),
                                                Text_Widget(
                                                  text: item.buildingNumber,
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                              ],
                                            ),
                                          ),

                                          item.floor.isNotEmpty?
                                          Container(
                                            margin: const EdgeInsets.only(left: 10),
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 8),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(12),
                                              color: const Color.fromARGB(125, 244, 244, 245),
                                            ),
                                            child: Row(
                                              children: [
                                                Image.asset(
                                                  "assets/icons/stacks.png",
                                                  scale: 4,
                                                ),
                                                const SizedBox(
                                                  width: 2,
                                                ),
                                                Text_Widget(
                                                  text: item.floor.toString(),
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                              ],
                                            ),
                                          ):const SizedBox.shrink(),
                                          const SizedBox(width: 10,),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4, horizontal: 8),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(12),
                                              color: const Color.fromARGB(125, 244, 244, 245),
                                            ),
                                            child: Row(
                                              children: [
                                                Text_Widget(
                                                  text: 'Route',
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                                const SizedBox(
                                                  width: 2,
                                                ),
                                                Text_Widget(
                                                  text: item.route,
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ):
            const Padding(
              padding: EdgeInsets.only(top: 80),
              child: Center(
                child: Text("No phone orders found"),
              ),
            );
        }
      )
    ],
  );
}

Widget rescheduleForPhoneOrders(BuildContext context,String userName,String route,String userId,
    String  userPhone,String userDesignation,String from) {
  var width = MediaQuery.of(context).size.width;
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(
            text: 'Phone Orders',
            fontSize: font14,
            fontweight: wt500,
          ),
          from=='Salesmanager'?
          InkWell(
            onTap: () {
              callNext(PhoneOrders2Screen(addedByName: userName,
                addedById: userId,
                addedByPhone: userPhone,
                userRouteNumber: route, fromWhere: 'SALESMANAGER', userDesignation: userDesignation,), context);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                  color: blue3F9D, borderRadius: BorderRadius.circular(30)),
              child: Row(
                children: [
                  const Icon(
                    Icons.add_circle_outline_outlined,
                    color: whiteFFFF,
                    size: 16,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Create Phone Orders',
                    fontSize: 14,
                    fontweight: wt500,
                    color: whiteFFFF,
                  )
                ],
              ),
            ),
          ):SizedBox.shrink(),
        ],
      ),
      sizedBoxHT15,
      Consumer<SalesManagerMainProvider>(
          builder: (context, value, child) {
            if (value.isLoadingPhoneOrder) {
              return const Center(child:Padding(
                padding: EdgeInsets.only(top: 80),
                child: CircularProgressIndicator(color: blue0DED,),
              ));
            }
            return
              value.filterSaleManagerPhoneOrdersList.isNotEmpty?
              ListView.builder(
                shrinkWrap: true,
                itemCount: value.filterSaleManagerPhoneOrdersList.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  var item=value.filterSaleManagerPhoneOrdersList[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      onTap: () {
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  decoration: BoxDecoration(
                                    color: blueF3FF,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.symmetric(vertical: 3),
                                        child: Icon(
                                          CupertinoIcons.person,
                                          color: blue3F9D,
                                          size: 13,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            top: 3, bottom: 3, left: 5),
                                        child: Text_Widget(
                                          text: item.customerCategory,
                                          fontSize: font11,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Container(
                                  padding: EdgeInsets.symmetric(horizontal: 7),
                                  height: 30,
                                  decoration: BoxDecoration(
                                      color: blueF3FF,
                                      borderRadius: BorderRadius.circular(13)),
                                  child: Row(
                                    children: [
                                      Image.asset("assets/icons/updateTimeIcon.png"),
                                      sizedBoxWT5,
                                      const Center(
                                        child: Text_Widget(
                                          text: "Delivered Time 12.30",
                                          fontSize: 10,
                                          fontweight: FontWeight.w400,
                                        ),
                                      )
                                    ],
                                  ),
                                ) // height: height/100,)
                              ],
                            ),
                            sizedBoxHT5,
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/corporate_fare.png",
                                  scale: 4,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text:item.buildingName,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                  color: black1111,
                                ),
                              ],
                            ),
                            sizedBoxHT5,
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    children: [
                                      Stack(
                                        children: [
                                          Container(
                                            height: 60,
                                            width: width / 5.5,
                                            decoration: const BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(10),
                                                topRight: Radius.circular(10),
                                              ),
                                              color: blue8ED0,
                                            ),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Text_Widget(
                                                  text:item.roomNumber.isNotEmpty?
                                                  'Room':'Floor',
                                                  fontSize: font14,
                                                  color: whiteFFFF,
                                                  fontweight: wt500,
                                                ),
                                                Text_Widget(
                                                  text: item.roomNumber.isNotEmpty?item.roomNumber.toString():item.floor.toString(),
                                                  fontSize: 20,
                                                  fontweight: wt700,
                                                  color: whiteFFFF,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Positioned(
                                            top: -2,
                                            left: 20,
                                            right: 20,
                                            child: ClipRRect(
                                              borderRadius: const BorderRadius.only(
                                                  bottomLeft: Radius.circular(2),
                                                  bottomRight: Radius.circular(2)),
                                              child: Container(
                                                height: 4,
                                                width: 15,
                                                decoration: const BoxDecoration(
                                                  color: whiteFFFF,
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Stack(
                                        children: [
                                          Container(
                                            height: 28,
                                            width: width / 5.5,
                                            decoration: const BoxDecoration(
                                              borderRadius: BorderRadius.only(
                                                bottomLeft: Radius.circular(10),
                                                bottomRight: Radius.circular(10),
                                              ),
                                              color: blue8ED0,
                                            ),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  "assets/icons/water_bottle.png",
                                                  scale: 3.5,
                                                ),
                                                sizedBoxWT5,
                                                Text_Widget(
                                                  text: item.fiveGallonBottle.toString(),
                                                  fontSize: font16,
                                                  color: whiteFFFF,
                                                  fontweight: wt600,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Positioned(
                                            bottom: -2,
                                            left: 15,
                                            right: 15,
                                            child: ClipRRect(
                                              borderRadius: const BorderRadius.only(
                                                  topLeft: Radius.circular(2),
                                                  topRight: Radius.circular(2)),
                                              child: Container(
                                                height: 4,
                                                width: 20,
                                                decoration: const BoxDecoration(
                                                  color: whiteFFFF,
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(
                                    width: 14,
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Container(
                                          // width: width / 1.44,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(12),
                                            color: const Color.fromARGB(125, 244, 244, 245),
                                          ),
                                          padding:
                                          const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                  text: item.customerName,
                                                  color: black0000,
                                                  fontweight: wt500,
                                                  fontSize: font13),
                                              sizedBoxHT5,
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text_Widget(
                                                        text: item.customerPhone,
                                                        fontSize: font13,
                                                        color: grey5A5A,
                                                      ),
                                                      item.customerStatus=="SALE"
                                                          ? Text_Widget(
                                                        // text: 'dummy',
                                                        text: item.customerId,
                                                        fontSize: font13,
                                                        color: grey5A5A,
                                                      )
                                                          : const SizedBox(),
                                                    ],
                                                  ),

                                                  Text_Widget(
                                                    text:"${item.customerPrice.toStringAsFixed(1)} AED" ,
                                                    fontSize: 13.5,
                                                    fontweight: wt600,
                                                    color: blue3F9D,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 13,
                                        ),
                                        FittedBox(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                  color: const Color.fromARGB(125, 244, 244, 245),
                                                ),
                                                child: Row(

                                                  children: [
                                                    const Icon(
                                                      Icons.corporate_fare_outlined,
                                                      color: black0000,
                                                      size: 14,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: item.buildingNumber,
                                                      fontSize: font14,
                                                      fontweight: wt500,
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              item.floor.isNotEmpty?
                                              Container(
                                                margin: const EdgeInsets.only(left: 10),
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 5, horizontal: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                  color: const Color.fromARGB(125, 244, 244, 245),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Image.asset(
                                                      "assets/icons/stacks.png",
                                                      scale: 4,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: item.floor.toString(),
                                                      fontSize: font14,
                                                      fontweight: wt500,
                                                    ),
                                                  ],
                                                ),
                                              ):const SizedBox.shrink(),
                                              const SizedBox(width: 10,),
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                    vertical: 4, horizontal: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                  color: const Color.fromARGB(125, 244, 244, 245),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Text_Widget(
                                                      text: 'Route',
                                                      fontSize: font14,
                                                      fontweight: wt500,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: item.route,
                                                      fontSize: font14,
                                                      fontweight: wt500,
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ):
              const Padding(
                padding: EdgeInsets.only(top: 80),
                child: Center(
                  child: Text("No phone orders found"),
                ),
              );
          }
      )
    ],
  );
}

Widget cancelledForPhoneOrders(BuildContext context,String userName,String route,String userId,String  userPhone,String userDesignation,String from) {
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
  var width = MediaQuery.of(context).size.width;
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(
            text: 'Phone Orders',
            fontSize: font14,
            fontweight: wt500,
          ),
          from=='Salesmanager'?
          InkWell(
            onTap: () {
              callNext(PhoneOrders2Screen(addedByName: userName,
                addedById: userId,
                addedByPhone: userPhone,
                userRouteNumber: route, fromWhere: 'SALESMANAGER', userDesignation: userDesignation,), context);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                  color: blue3F9D, borderRadius: BorderRadius.circular(30)),
              child: Row(
                children: [
                  const Icon(
                    Icons.add_circle_outline_outlined,
                    color: whiteFFFF,
                    size: 16,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Create Phone Orders',
                    fontSize: 14,
                    fontweight: wt500,
                    color: whiteFFFF,
                  )
                ],
              ),
            ),
          ):SizedBox.shrink(),
        ],
      ),
      sizedBoxHT15,
      Consumer<SalesManagerMainProvider>(
          builder: (context, value, child) {
            if (value.isLoadingPhoneOrder) {
              return const Center(child:Padding(
                padding: EdgeInsets.only(top: 80),
                child: CircularProgressIndicator(color: blue0DED,),
              ));
            }
            return
              value.filterSaleManagerPhoneOrdersList.isNotEmpty?
              ListView.builder(
              shrinkWrap: true,
              itemCount: value.filterSaleManagerPhoneOrdersList.length,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                var item=value.filterSaleManagerPhoneOrdersList[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () {
                    final enquiryData = EnquiryModel.convertToEnquiry(item);
                    callNext(CustomerDetailScreenForSalesExecutive(customerData: enquiryData,), context);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text_Widget(
                            text: "Cancelled Reason",
                            fontSize: 9,
                            fontweight: FontWeight.w400,
                            color: grey5454,
                          ),
                        ),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text_Widget(
                            text:
                                "The product failed quality check before dispatch",
                            fontSize: 9,
                            fontweight: FontWeight.w400,
                            color: redF0303,
                          ),
                        ),
                        sizedBoxHT5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              //  constraints: BoxConstraints(maxWidth: width/1.8,),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 3),
                                    child: Icon(
                                      CupertinoIcons.person,
                                      color: blue3F9D,
                                      size: 13,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        top: 3, bottom: 3, left: 5),
                                    child: Text_Widget(
                                      text: 'Residency Customer',
                                      fontSize: font11,
                                      color: blue3F9D,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 4,
                            ),
                            sizedBoxWT5,
                            const Text_Widget(
                              text: "Demo Building Name",
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: black1111,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Padding(
                          padding: const EdgeInsets.only(top: 10.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Stack(
                                    children: [
                                      Container(
                                        height: 60,
                                        width: width / 5.5,
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(10),
                                            topRight: Radius.circular(10),
                                          ),
                                          color: blue8ED0,
                                        ),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text_Widget(
                                              text:item.roomNumber.isNotEmpty?
                                              'Room':'Floor',
                                              fontSize: font14,
                                              color: whiteFFFF,
                                              fontweight: wt500,
                                            ),
                                            Text_Widget(
                                              text: item.roomNumber.isNotEmpty?item.roomNumber.toString():item.floor.toString(),
                                              fontSize: 20,
                                              fontweight: wt700,
                                              color: whiteFFFF,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        top: -2,
                                        left: 20,
                                        right: 20,
                                        child: ClipRRect(
                                          borderRadius: const BorderRadius.only(
                                              bottomLeft: Radius.circular(2),
                                              bottomRight: Radius.circular(2)),
                                          child: Container(
                                            height: 4,
                                            width: 15,
                                            decoration: const BoxDecoration(
                                              color: whiteFFFF,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Stack(
                                    children: [
                                      Container(
                                        height: 28,
                                        width: width / 5.5,
                                        decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(10),
                                            bottomRight: Radius.circular(10),
                                          ),
                                          color: blue8ED0,
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/icons/water_bottle.png",
                                              scale: 3.5,
                                            ),
                                            sizedBoxWT5,
                                            Text_Widget(
                                              text: item.fiveGallonBottle.toString(),
                                              fontSize: font16,
                                              color: whiteFFFF,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      ),
                                      Positioned(
                                        bottom: -2,
                                        left: 15,
                                        right: 15,
                                        child: ClipRRect(
                                          borderRadius: const BorderRadius.only(
                                              topLeft: Radius.circular(2),
                                              topRight: Radius.circular(2)),
                                          child: Container(
                                            height: 4,
                                            width: 20,
                                            decoration: const BoxDecoration(
                                              color: whiteFFFF,
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(
                                width: 14,
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      // width: width / 1.44,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color.fromARGB(125, 244, 244, 245),
                                      ),
                                      padding:
                                      const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                              text: item.customerName,
                                              color: black0000,
                                              fontweight: wt500,
                                              fontSize: font13),
                                          sizedBoxHT5,
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.end,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text_Widget(
                                                    text: item.customerPhone,
                                                    fontSize: font13,
                                                    color: grey5A5A,
                                                  ),
                                                  item.customerStatus=="SALE"
                                                      ? Text_Widget(
                                                    // text: 'dummy',
                                                    text: item.customerId,
                                                    fontSize: font13,
                                                    color: grey5A5A,
                                                  )
                                                      : const SizedBox(),
                                                ],
                                              ),

                                              Text_Widget(
                                                text:"${item.customerPrice.toStringAsFixed(1)} AED" ,
                                                fontSize: 13.5,
                                                fontweight: wt600,
                                                color: blue3F9D,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 13,
                                    ),
                                    FittedBox(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 8),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(12),
                                              color: const Color.fromARGB(125, 244, 244, 245),
                                            ),
                                            child: Row(

                                              children: [
                                                const Icon(
                                                  Icons.corporate_fare_outlined,
                                                  color: black0000,
                                                  size: 14,
                                                ),
                                                const SizedBox(
                                                  width: 2,
                                                ),
                                                Text_Widget(
                                                  text: item.buildingNumber,
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                              ],
                                            ),
                                          ),

                                          item.floor.isNotEmpty?
                                          Container(
                                            margin: const EdgeInsets.only(left: 10),
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 8),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(12),
                                              color: const Color.fromARGB(125, 244, 244, 245),
                                            ),
                                            child: Row(
                                              children: [
                                                Image.asset(
                                                  "assets/icons/stacks.png",
                                                  scale: 4,
                                                ),
                                                const SizedBox(
                                                  width: 2,
                                                ),
                                                Text_Widget(
                                                  text: item.floor.toString(),
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                              ],
                                            ),
                                          ):const SizedBox.shrink(),
                                          const SizedBox(width: 10,),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4, horizontal: 8),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(12),
                                              color: const Color.fromARGB(125, 244, 244, 245),
                                            ),
                                            child: Row(
                                              children: [
                                                Text_Widget(
                                                  text: 'Route',
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                                const SizedBox(
                                                  width: 2,
                                                ),
                                                Text_Widget(
                                                  text: item.route,
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ):  const Padding(
                padding: EdgeInsets.only(top: 80),
                child: Center(
                  child: Text("No phone orders found"),
                ),
              );
        }
      )
    ],
  );
}
