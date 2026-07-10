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

class SalesScreenForSalesman extends StatefulWidget {
  final String customerId;
  const SalesScreenForSalesman({super.key, required this.customerId});

  @override
  State<SalesScreenForSalesman> createState() => _SalesScreenForSalesmanState();
}

class _SalesScreenForSalesmanState extends State<SalesScreenForSalesman> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final customerDetailsPro = Provider.of<CustomerDetailsProvider>(context, listen: false);
      DateTime day = DateTime.now();
      DateTime firstDate = DateTime(day.year, day.month, day.day);
      DateTime endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
      customerDetailsPro.defaultSalesDate(firstDate, endDate);
      customerDetailsPro.fetchSalesForCustomer(widget.customerId, firstDate, endDate);
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sales',
        onBackPressed: () {
          finish(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 15,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Consumer<CustomerDetailsProvider>(
                        builder: (context44, customerDetailsPro, child) {
                      return Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: () {
                            selectDateDialogue(
                              context: context,
                              lastDate: DateTime.now(),
                              firstDate: DateTime(2015),
                              initialDate: DateTime.now(),
                              iconColor: blue3F9D,
                              onDateSelected: (DateTime selectedDate) async {
                                DateTime firstDate = DateTime(selectedDate.year,
                                    selectedDate.month, selectedDate.day);
                                DateTime endDate = DateTime(
                                    selectedDate.year,
                                    selectedDate.month,
                                    selectedDate.day,
                                    23,
                                    59,
                                    59,
                                    999);
                                customerDetailsPro
                                    .setSalesFromDate(selectedDate);
                                customerDetailsPro.fetchSalesForCustomer(
                                    widget.customerId, firstDate, endDate);
                              },
                            );
                          },
                          child: Container(
                            height: height / 17.5,
                            // width: width/2.2,/
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            // margin: const EdgeInsets.symmetric(horizontal: 15),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                    text:
                                        customerDetailsPro.salesFromDate.isEmpty
                                            ? "From Date"
                                            : customerDetailsPro.salesFromDate,
                                    fontSize: font13),
                                const SizedBox(
                                  width: 7,
                                ),
                                const Icon(
                                  Icons.calendar_month_outlined,
                                  color: violet3F9D,
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                    sizedBoxWT15,
                    Consumer<CustomerDetailsProvider>(
                        builder: (context44, customerDetailsPro, child) {
                      return Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: () {
                            selectDateDialogue(
                              context: context,
                              lastDate: DateTime.now(),
                              firstDate: DateTime(2015),
                              initialDate: DateTime.now(),
                              iconColor: blue3F9D,
                              onDateSelected: (DateTime selectedDate) async {
                                if (customerDetailsPro.salesFromDateTime !=
                                    null) {
                                  if (!selectedDate.isBefore(
                                      customerDetailsPro.salesFromDateTime!)) {
                                    DateTime endDate = DateTime(
                                        selectedDate.year,
                                        selectedDate.month,
                                        selectedDate.day,
                                        23,
                                        59,
                                        59,
                                        999);
                                    customerDetailsPro
                                        .setSalesToDate(selectedDate);
                                    customerDetailsPro.fetchSalesForCustomer(
                                        widget.customerId,
                                        customerDetailsPro.salesFromDateTime,
                                        endDate);
                                  } else {
                                    showSnackbar(context,
                                        "Please select a To Date that is after the From Date");
                                  }
                                } else {
                                  showSnackbar(
                                      context, "Please select from Date");
                                }
                              },
                            );
                          },
                          child: Container(
                            height: height / 17.5,
                            // width: width/2.2,/
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            // margin: const EdgeInsets.symmetric(horizontal: 15),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),

                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                    text: customerDetailsPro.salesToDate.isEmpty
                                        ? "To Date"
                                        : customerDetailsPro.salesToDate,
                                    fontSize: font13),
                                const SizedBox(
                                  width: 7,
                                ),
                                const Icon(
                                  Icons.calendar_month_outlined,
                                  color: violet3F9D,
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Consumer<CustomerDetailsProvider>(
                  builder: (context57, provider, child) {
                print(
                    "customer sales list length=${provider.customerSalesList.length}");
                return provider.customerSalesList.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: ListView.builder(
                            itemCount: provider.customerSalesList.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context58, index) {
                              var item = provider.customerSalesList[index];
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 10,
                                ),
                                margin: const EdgeInsets.only(bottom: 15),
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (item.filledFiveGallonBottle != 0)
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                    text:
                                                        "Water (${item.filledFiveGallonBottle})",
                                                    fontSize: font12h,
                                                    fontweight: wt400,
                                                    color: Colors.black),
                                              ],
                                            ),
                                          if (item.fiveGallonBottle.deposit !=
                                              0)
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                    text:
                                                        "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                                    fontSize: font12h,
                                                    fontweight: wt400,
                                                    color: Colors.black),
                                              ],
                                            ),
                                          if (item.fiveGallonBottle.facility !=
                                              0)
                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 5),
                                              child: Text_Widget(
                                                  text:
                                                      "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black),
                                            ),
                                          item.products.values
                                                  .where((e) =>
                                                      e.productCategory ==
                                                      "Pet Bottles")
                                                  .toList()
                                                  .isNotEmpty
                                              ? Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 5),
                                                  child: ListView.builder(
                                                      itemCount: item
                                                          .products.values
                                                          .where((e) =>
                                                              e.productCategory ==
                                                              "Pet Bottles")
                                                          .toList()
                                                          .length,
                                                      physics:
                                                          const NeverScrollableScrollPhysics(),
                                                      shrinkWrap: true,
                                                      itemBuilder: (BuildContext
                                                              context5,
                                                          int index) {
                                                        var productItem = item
                                                            .products.values
                                                            .where((e) =>
                                                                e.productCategory ==
                                                                "Pet Bottles")
                                                            .toList()[index];
                                                        return Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                                  vertical: 2),
                                                          child: Text_Widget(
                                                              text:
                                                                  '${productItem.productName}(${productItem.quantity})',
                                                              fontSize: font12h,
                                                              fontweight: wt400,
                                                              color:
                                                                  Colors.black),
                                                        );
                                                      }),
                                                )
                                              : const SizedBox.shrink(),
                                          item.products.values
                                                  .where((e) =>
                                                      e.productCategory ==
                                                      "Accessories")
                                                  .toList()
                                                  .isNotEmpty
                                              ? ListView.builder(
                                                  itemCount: item
                                                      .products.values
                                                      .where((e) =>
                                                          e.productCategory ==
                                                          "Accessories")
                                                      .toList()
                                                      .length,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  shrinkWrap: true,
                                                  itemBuilder:
                                                      (BuildContext context5,
                                                          int index) {
                                                    var accessoriesItem = item
                                                        .products.values
                                                        .where((e) =>
                                                            e.productCategory ==
                                                            "Accessories")
                                                        .toList()[index];
                                                    return Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                              top: 5),
                                                      child: Text_Widget(
                                                          text:
                                                              '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',
                                                          fontSize: font12h,
                                                          fontweight: wt400,
                                                          color: Colors.black),
                                                    );
                                                  })
                                              : const SizedBox.shrink(),
                                          if (item.focBottles != 0)
                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 5),
                                              child: Text_Widget(
                                                  text:
                                                      "FOC Bottles (${item.focBottles})",
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black),
                                            ),
                                          if (item.couponData.isNotEmpty)
                                            Padding(
                                              padding:
                                                  const EdgeInsets.only(top: 5),
                                              child: ListView.builder(
                                                  itemCount:
                                                      item.couponData.length,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  shrinkWrap: true,
                                                  itemBuilder: (BuildContext
                                                          contextCoupon,
                                                      int index) {
                                                    var couponItem =
                                                        item.couponData[index];
                                                    return Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 2),
                                                      child: Text_Widget(
                                                          text:
                                                              '${couponItem.name}(${couponItem.quantity})',
                                                          fontSize: font12h,
                                                          fontweight: wt400,
                                                          color: Colors.black),
                                                    );
                                                  }),
                                            ),
                                          // Expanded content
                                          const SizedBox(
                                            height: 10,
                                          ),
                                          Row(
                                            children: [
                                              Text_Widget(
                                                text: outputDateFormat1
                                                    .format(item.addedDate),
                                                fontSize: font14,
                                                fontweight: wt500,
                                                color: grey5454,
                                              ),
                                              sizedBoxWT10,
                                              Text_Widget(
                                                text: outputTimeFormat
                                                    .format(item.addedDate),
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
                                      text: "${item.totalSalesAmount} AED",
                                      fontSize: 16,
                                      fontweight: wt600,
                                      color: blue4E9E,
                                    )
                                  ],
                                ),
                              );
                            }),
                      )
                    : Container(
                        height: height / 2,
                        alignment: Alignment.center,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text_Widget(
                              text: "No Sales Found!",
                              fontSize: 13,
                              fontweight: FontWeight.w500,
                            ),
                            sizedBoxHT5,
                            // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                            sizedBoxHT15,
                          ],
                        ),
                      );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
