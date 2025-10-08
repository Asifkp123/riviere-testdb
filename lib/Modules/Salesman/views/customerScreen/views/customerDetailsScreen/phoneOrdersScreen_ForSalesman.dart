
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../controllers/customerDetailScreenController.dart';
import 'customerDetailsScreen_ForSalesman.dart';

class PhoneOrderScreenForSalesman extends StatelessWidget {
  String customerId;
   PhoneOrderScreenForSalesman({super.key,required this.customerId});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Phone Orders',
        onBackPressed: () => finish(context),
        height: height / 12.7,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900), // 🔹 Prevent stretch on web
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 🔹 Date filters
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Consumer<CustomerDetailsProvider>(
                        builder: (context44, customerDetailsPro, child) {
                          return InkWell(
                            onTap: () {
                              selectDateDialogue(
                                context: context,
                                lastDate: DateTime.now(),
                                firstDate: DateTime(2015),
                                initialDate: DateTime.now(),
                                iconColor: blue3F9D,
                                onDateSelected: (DateTime selectedDate) async {
                                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                  DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                  customerDetailsPro.setPhoneOrderFromDate(selectedDate);
                                  customerDetailsPro.fetchPhoneOrdersForCustomer(
                                    customerId,
                                    firstDate,
                                    endDate,
                                  );
                                },
                              );
                            },
                            child: Container(
                              height: height / 17.5,
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: customerDetailsPro.phoneOrderFromDate.isEmpty
                                        ? "From Date"
                                        : customerDetailsPro.phoneOrderFromDate,
                                    fontSize: font13,
                                  ),
                                  const Icon(Icons.calendar_month_outlined, color: violet3F9D),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    sizedBoxWT15,
                    Expanded(
                      flex: 1,
                      child: Consumer<CustomerDetailsProvider>(
                        builder: (context44, customerDetailsPro, child) {
                          return InkWell(
                            onTap: () {
                              selectDateDialogue(
                                context: context,
                                lastDate: DateTime.now(),
                                firstDate: DateTime(2015),
                                initialDate: DateTime.now(),
                                iconColor: blue3F9D,
                                onDateSelected: (DateTime selectedDate) async {
                                  if (customerDetailsPro.phoneOrderFromDateTime != null) {
                                    if (!selectedDate.isBefore(customerDetailsPro.phoneOrderFromDateTime!)) {
                                      DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                      customerDetailsPro.setPhoneOrderToDate(selectedDate);
                                      customerDetailsPro.fetchPhoneOrdersForCustomer(
                                        customerId,
                                        customerDetailsPro.phoneOrderFromDateTime!,
                                        endDate,
                                      );
                                    } else {
                                      showSnackbar(context, "Please select a To Date that is after the From Date");
                                    }
                                  } else {
                                    showSnackbar(context, "Please select from Date");
                                  }
                                },
                              );
                            },
                            child: Container(
                              height: height / 17.5,
                              padding: const EdgeInsets.symmetric(horizontal: 15),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: customerDetailsPro.phoneOrderToDate.isEmpty
                                        ? "To Date"
                                        : customerDetailsPro.phoneOrderToDate,
                                    fontSize: font13,
                                  ),
                                  const Icon(Icons.calendar_month_outlined, color: violet3F9D),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // 🔹 Orders list
                Consumer<CustomerDetailsProvider>(
                  builder: (context57, provider, child) {
                    if (provider.customerPhoneOrdersList.isEmpty) {
                      return SizedBox(
                        height: height / 2,
                        child: const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "No phone orders found!",
                                fontSize: 13,
                                fontweight: FontWeight.w500,
                              ),
                              SizedBox(height: 10),
                            ],
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: provider.customerPhoneOrdersList.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context58, index) {
                        var item = provider.customerPhoneOrdersList[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 15),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // 🔹 Product details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "Five Gallon Bottle (${item.fiveGallonBottle})",
                                      fontSize: font12h,
                                      fontweight: wt400,
                                      color: Colors.black,
                                    ),
                                    if (item.products.values.where((e) => e.productCategory == "Pet Bottles").isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Column(
                                          children: item.products.values
                                              .where((e) => e.productCategory == "Pet Bottles")
                                              .map((e) => Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 2),
                                            child: Text_Widget(
                                              text: '${e.productName}(${e.quantity})',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black,
                                            ),
                                          ))
                                              .toList(),
                                        ),
                                      ),
                                    if (item.products.values.where((e) => e.productCategory == "Accessories").isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Column(
                                          children: item.products.values
                                              .where((e) => e.productCategory == "Accessories")
                                              .map((e) => Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 2),
                                            child: Text_Widget(
                                              text: '${e.productName} - ${e.plans}(${e.quantity})',
                                              fontSize: font12h,
                                              fontweight: wt400,
                                              color: Colors.black,
                                            ),
                                          ))
                                              .toList(),
                                        ),
                                      ),
                                    const SizedBox(height: 15),
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: outputDateFormat1.format(item.addedDate),
                                          fontSize: font14,
                                          fontweight: wt500,
                                          color: grey5454,
                                        ),
                                        sizedBoxWT10,
                                        Text_Widget(
                                          text: outputTimeFormat.format(item.addedDate),
                                          fontSize: font14,
                                          fontweight: wt500,
                                          color: grey5454,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              // 🔹 Price
                              Text_Widget(
                                text: "${item.totalPrice} AED",
                                fontSize: 16,
                                fontweight: wt600,
                                color: blue4E9E,
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
