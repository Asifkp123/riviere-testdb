import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/controllers/driver_controller_for_salesmanager.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Driver/views/homeScreen.dart/views/customerDetailsScreenForDriver.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../Customers/widgets/CustomCustomersTabBar.dart';
import '../../salesExecutiveScreen/phone_orders2_screen.dart';
// import '../../salesExecutiveScreen/customerDetailScreenForSalesExective.dart';
// import '../../salesExecutiveScreen/phone_orders2_screen.dart';

class DriverPhoneOrder extends StatelessWidget {
  String userName,route,userId,userPhone,userDesignation;
   DriverPhoneOrder({super.key,required this.userDesignation,required this.userPhone,required this.userId,required this.route,required this.userName});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Phone Orders',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Consumer<DriverProviderForSalesManager>(
              builder: (context, value, child) {
            String selectedCategory = value.selectedPhoneOrderCategory;
            return Column(
              children: [
                CustomCustomerTabBar(
                  categories: const ["Pending", "Completed", 'Cancelled'],
                  selectedCategory: selectedCategory,
                  onCategorySelected: (category) {
                    value.setPhoneOrderCategory(category);
                  },
                  onTabIndexChanged: (index) {
                    value.selectedPhoneOrderCategoryIndex;
                  },
                ),
                sizedBoxHT20,
                const SearchBar_Widget(
                  label: "Search",
                  textColor: grey9B9B,
                ),
                sizedBoxHT15,
                _getContentForSelectedCategory(selectedCategory, context),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {

    switch (category) {
      case "Pending":
        print("dddddd");

        return pendingForPhoneOrders(context,userName,route,userId,userPhone,userDesignation);
      case "Completed":
        return completedForPhoneOrders(context,userName,route,userId,userPhone,userDesignation);
      case "Cancelled":
        return cancelledForPhoneOrders(context,userName,route,userId,userPhone,userDesignation);
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}

Widget pendingForPhoneOrders(BuildContext context,String userName,String route,String userId,String userPhone,String userDesignation) {
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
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
          InkWell(
            onTap: () {
              callNext(PhoneOrders2Screen( addedByName: userName,
                addedById: userId,
                addedByPhone: userPhone,
                userRouteNumber: route, fromWhere: 'DRIVER', userDesignation: userDesignation,), context);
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
          ),
        ],
      ),
      sizedBoxHT15,
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                callNext(CustomerDetailsScreenForDriver(), context);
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
                                  text: 'Residence Customer',
                                  fontSize: font11,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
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
                              Center(
                                child: Text_Widget(
                                  text: "12.30",
                                  fontSize: 10,
                                  fontweight: FontWeight.w400,
                                ),
                              )
                            ],
                          ),
                        )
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
                  CustomerCardWidget(
                      showContactButtons: true,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      )
    ],
  );
}

Widget completedForPhoneOrders(BuildContext context,String userName,String route,String userId,String userPhone,String userDesignation) {
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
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
          InkWell(
            onTap: () {
              callNext(PhoneOrders2Screen( addedByName: userName,
                addedById: userId,
                addedByPhone: userPhone,
                userRouteNumber: route, fromWhere: 'DRIVER', userDesignation: userDesignation,), context);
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
          ),
        ],
      ),
      sizedBoxHT15,
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                callNext(CustomerDetailsScreenForDriver(), context);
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
                              Center(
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
                          text: "Demo Building Name",
                          fontSize: 14,
                          fontweight: FontWeight.w500,
                          color: black1111,
                        ),
                      ],
                    ),
                    sizedBoxHT5,
                    CustomerCardWidget(
                      showContactButtons: true,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      )
    ],
  );
}

Widget cancelledForPhoneOrders(BuildContext context,String userName,String route,String userId,String userPhone,String userDesignation) {
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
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
          InkWell(
            onTap: () {
              callNext(PhoneOrders2Screen(addedByName: userName,
                addedById: userId,
                addedByPhone: userPhone,
                userRouteNumber: route, fromWhere: 'DRIVER', userDesignation: userDesignation,), context);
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
          ),
        ],
      ),
      sizedBoxHT15,
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                callNext(CustomerDetailsScreenForDriver(), context);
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
                    CustomerCardWidget(
                      showContactButtons: true,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      )
    ],
  );
}
