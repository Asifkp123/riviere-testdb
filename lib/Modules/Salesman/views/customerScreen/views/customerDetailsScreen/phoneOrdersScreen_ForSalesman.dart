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
  PhoneOrderScreenForSalesman({super.key, required this.customerId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Responsive breakpoints
    bool isWeb = width > 600;
    bool isTablet = width > 600 && width <= 1024;
    bool isDesktop = width > 1024;

    // Responsive constraints
    double maxContentWidth = isDesktop ? 1200 : (isTablet ? 800 : width);
    double horizontalPadding = isWeb ? 24 : 15;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Phone Orders',
        onBackPressed: () {
          finish(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              constraints: BoxConstraints(maxWidth: maxContentWidth),
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                    child: isWeb
                        ? Row(
                      children: [
                        Expanded(
                          child: _buildDateSelector(
                            context: context,
                            height: height,
                            isFromDate: true,
                            customerId: customerId,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: _buildDateSelector(
                            context: context,
                            height: height,
                            isFromDate: false,
                            customerId: customerId,
                          ),
                        ),
                      ],
                    )
                        : Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: _buildDateSelector(
                            context: context,
                            height: height,
                            isFromDate: true,
                            customerId: customerId,
                          ),
                        ),
                        sizedBoxWT15,
                        Expanded(
                          flex: 1,
                          child: _buildDateSelector(
                            context: context,
                            height: height,
                            isFromDate: false,
                            customerId: customerId,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  Consumer<CustomerDetailsProvider>(
                    builder: (context57, provider, child) {
                      return provider.customerPhoneOrdersList.isNotEmpty
                          ? Padding(
                        padding: EdgeInsets.symmetric(horizontal: horizontalPadding - 3),
                        child: isWeb
                            ? GridView.builder(
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: isDesktop ? 2 : 1,
                            childAspectRatio: isDesktop ? 3.5 : 3,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 15,
                          ),
                          itemCount: provider.customerPhoneOrdersList.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context58, index) {
                            var item = provider.customerPhoneOrdersList[index];
                            return _buildOrderCard(item, isWeb);
                          },
                        )
                            : ListView.builder(
                          itemCount: provider.customerPhoneOrdersList.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context58, index) {
                            var item = provider.customerPhoneOrdersList[index];
                            return _buildOrderCard(item, isWeb);
                          },
                        ),
                      )
                          : Container(
                        height: height / 2,
                        alignment: Alignment.center,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text_Widget(
                              text: "No phoneorders found!",
                              fontSize: 13,
                              fontweight: FontWeight.w500,
                            ),
                            sizedBoxHT5,
                            sizedBoxHT15,
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDateSelector({
    required BuildContext context,
    required double height,
    required bool isFromDate,
    required String customerId,
  }) {
    return Consumer<CustomerDetailsProvider>(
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
                if (isFromDate) {
                  DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                  DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                  customerDetailsPro.setPhoneOrderFromDate(selectedDate);
                  customerDetailsPro.fetchPhoneOrdersForCustomer(customerId, firstDate, endDate);
                } else {
                  if (customerDetailsPro.phoneOrderFromDateTime != null) {
                    if (!selectedDate.isBefore(customerDetailsPro.phoneOrderFromDateTime!)) {
                      DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                      customerDetailsPro.setPhoneOrderToDate(selectedDate);
                      customerDetailsPro.fetchPhoneOrdersForCustomer(
                          customerId, customerDetailsPro.phoneOrderFromDateTime!, endDate);
                    } else {
                      showSnackbar(context, "Please select a To Date that is after the From Date");
                    }
                  } else {
                    showSnackbar(context, "Please select from Date");
                  }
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
                Flexible(
                  child: Text_Widget(
                    text: isFromDate
                        ? (customerDetailsPro.phoneOrderFromDate.isEmpty
                        ? "From Date"
                        : customerDetailsPro.phoneOrderFromDate)
                        : (customerDetailsPro.phoneOrderToDate.isEmpty
                        ? "To Date"
                        : customerDetailsPro.phoneOrderToDate),
                    fontSize: font13,
                  ),
                ),
                const SizedBox(width: 7),
                const Icon(Icons.calendar_month_outlined, color: violet3F9D),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOrderCard(dynamic item, bool isWeb) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),
      margin: isWeb ? EdgeInsets.zero : const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(7),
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: Text_Widget(
                    text: "Five Gallon Bottle (${item.fiveGallonBottle})",
                    fontSize: font12h,
                    fontweight: wt400,
                    color: Colors.black,
                  ),
                ),
                item.products.values.where((e) => e.productCategory == "Pet Bottles").toList().isNotEmpty
                    ? Padding(
                  padding: const EdgeInsets.only(top: 5),
                  child: ListView.builder(
                    itemCount: item.products.values
                        .where((e) => e.productCategory == "Pet Bottles")
                        .toList()
                        .length,
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context5, int index) {
                      var productItem = item.products.values
                          .where((e) => e.productCategory == "Pet Bottles")
                          .toList()[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text_Widget(
                          text: '${productItem.productName}(${productItem.quantityController})',
                          fontSize: font12h,
                          fontweight: wt400,
                          color: Colors.black,
                        ),
                      );
                    },
                  ),
                )
                    : const SizedBox.shrink(),
                item.products.values.where((e) => e.productCategory == "Accessories").toList().isNotEmpty
                    ? ListView.builder(
                  itemCount: item.products.values
                      .where((e) => e.productCategory == "Accessories")
                      .toList()
                      .length,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context5, int index) {
                    var accessoriesItem = item.products.values
                        .where((e) => e.productCategory == "Accessories")
                        .toList()[index];
                    return Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text_Widget(
                        text: '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantityController})',
                        fontSize: font12h,
                        fontweight: wt400,
                        color: Colors.black,
                      ),
                    );
                  },
                )
                    : const SizedBox.shrink(),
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
                )
              ],
            ),
          ),
          Text_Widget(
            text: "${item.totalPrice} AED",
            fontSize: 16,
            fontweight: wt600,
            color: blue4E9E,
          )
        ],
      ),
    );
  }
}