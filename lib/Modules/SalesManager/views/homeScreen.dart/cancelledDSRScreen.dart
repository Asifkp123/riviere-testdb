import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/widgets/CustomCustomersTabBar.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/salesExecutiveListForAssignCancelDSRScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/customerCardWidget.dart';
import '../../Widgets/custom_autocomplete_search.dart';
import '../../controllers/Route_Controllers.dart';
import '../../controllers/salesExecutiveScreenController.dart';
import '../salesExecutiveScreen/customerDetailScreenForSalesExective.dart';

class Cancelleddsrscreen extends StatelessWidget {
  const Cancelleddsrscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RouteProvider>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Cancelled DSR',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Consumer<SalesExecutiveScreenController>(
              builder: (context, value, child) {
            String selectedCategory = value.selectedPhoneOrderCategory;
            return Column(
              children: [
                CustomCustomerTabBar(
                  categories: const ["Pending", "Assigned", 'Response'],
                  selectedCategory: selectedCategory,
                  onCategorySelected: (category) {
                    value.setPhoneOrderCategory(category);
                  },
                  onTabIndexChanged: (index) {
                    value.selectedPhoneOrderCategoryIndex;
                  },
                ),
                //sizedBoxHT10,
                CustomAutocomplete(
                  title: "",
                  hintText: "Select Route",
                  height: 45,
                  options: ['101', '102', '103', '104', '105', '106'],
                  onSelected: (String selection) {},
                  borderRadius: 14,
                ),
                sizedBoxHT15,
                _getContentForSelectedCategory(selectedCategory, context),
              ],
            );
          }),
        ),
      ),
      bottomNavigationBar: Consumer<SalesExecutiveScreenController>(
        builder: (context, value, child) {
          return value.selectedPhoneOrderCategory == "Pending"
              ? Padding(
                  padding:
                      const EdgeInsets.only(right: 15.0, left: 15, bottom: 15),
                  child: InkWell(
                    onTap: () {
                      value.selectedPhoneOrderCategory == "Pending" &&
                              provider.selectedCustomer == true
                          ? callNext(
                              SalesExecutiveListForAssignCancelDSRScreen(),
                              context)
                          : null;
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: value.selectedPhoneOrderCategory == "Pending" &&
                                provider.selectedCustomer == true
                            ? blue3F9D
                            : Color.fromRGBO(44, 63, 157, 0.5),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      height: 41,
                      width: double.infinity,
                      child: Center(
                        child: Text_Widget(
                          text: "Assign To Sales Executive",
                          fontSize: 14,
                          fontweight: wt600,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  ),
                )
              : SizedBox.shrink();
          // Empty widget if not "Pending"
        },
      ),
    );
  }

  Widget _getContentForSelectedCategory(String category, BuildContext context) {
    switch (category) {
      case "Pending":
        return pendingCancelledDSR(context);
      case "Assigned":
        return assignedCancelledDSR(context);
      case "Response":
        return responseCancelledDSR(context);
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}

Widget pendingCancelledDSR(BuildContext context) {
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
  return Column(
    children: [
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              // child: InkWell(
              //   onTap: () {
              //     callNext(CustomerDetailScreenForSalesExecutive(), context);
              //   },
              //   child:
              // ),
              child: Consumer<RouteProvider>(
                builder: (context, provider, child) {
                  return GestureDetector(
                    onTap: () {
                      provider.setSelectedCustomerIndex(index);
                    },
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                              Column(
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
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: redF0303,
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: provider.selectedCustomerIndex == index
                                      ? greenC346
                                      : Colors.transparent,
                                  border: Border.all(
                                    color:
                                        provider.selectedCustomerIndex == index
                                            ? greenC346
                                            : Colors.grey,
                                    width: 2,
                                  ),
                                ),
                                child: provider.selectedCustomerIndex == index
                                    ? Icon(Icons.check,
                                        color: whiteFFFF, size: 18)
                                    : null, // Show green check when selected
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  children: [
                                    const Padding(
                                      padding:
                                          EdgeInsets.symmetric(vertical: 3),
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
                            customereName: customerName[index],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ));
        },
      ),
    ],
  );
}

Widget assignedCancelledDSR(BuildContext context) {
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
  return Column(
    children: [
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                callNext(CustomerDetailScreenForSalesExecutive(), context);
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
                        Row(
                          children: [
                            Image.asset(
                              scale: 3,
                              'assets/manager (1).png',
                              color: blue8ED0,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: 14,
                              fontweight: wt500,
                              color: blue8ED0,
                            )
                          ],
                        ),
                        RichText(
                          text: TextSpan(
                            text: 'EMP ID',
                            style: DefaultTextStyle.of(context).style.copyWith(
                                fontSize: 10,
                                fontWeight: wt400,
                                color: blue8ED0),
                            children: <TextSpan>[
                              TextSpan(
                                text: '1030',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: blue8ED0,
                                    fontSize: 12),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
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
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: redF0303,
                              ),
                            ),
                          ],
                        ),
                      ],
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
                      customereName: customerName[index],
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

Widget responseCancelledDSR(BuildContext context) {
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
  return Column(
    children: [
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                callNext(CustomerDetailScreenForSalesExecutive(), context);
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
                        Row(
                          children: [
                            Image.asset(
                              scale: 3,
                              'assets/manager (1).png',
                              color: blue8ED0,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: 14,
                              fontweight: wt500,
                              color: blue8ED0,
                            )
                          ],
                        ),
                        RichText(
                          text: TextSpan(
                            text: 'EMP ID',
                            style: DefaultTextStyle.of(context).style.copyWith(
                                fontSize: 10,
                                fontWeight: wt400,
                                color: blue8ED0),
                            children: <TextSpan>[
                              TextSpan(
                                text: '1030',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w400,
                                    color: blue8ED0,
                                    fontSize: 12),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: "Cancelled Reason",
                                fontSize: 9,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text:
                                    "The product failed quality check before dispatch",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: redF0303,
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: "Customer Follow Up Response",
                                fontSize: 9,
                                fontweight: FontWeight.w400,
                                color: grey5454,
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: "On Vacation",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: Colors.orangeAccent,
                              ),
                            ),
                          ],
                        ),
                      ],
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
                      customereName: customerName[index],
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
