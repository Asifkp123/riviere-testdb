
// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/modalClass/MissingAndExcessModel.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';

class ProductWiseSalesReportScreenForSalesManager extends StatelessWidget { 
 final String regionId;
  final String regionName;
  const ProductWiseSalesReportScreenForSalesManager(
      {super.key, required this.regionId, required this.regionName});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var isWeb=width>600;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Product wise sales Report ",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // route and sales executive selection
                Consumer<SalesManagerMainProvider>(
                    builder: (context32, salesManagerPro, child) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Consumer<SalesManagerMainProvider>(
                          builder: (context32, salesManagerPro, child) {
                            List<RouteOrExecutiveModel> routeList =
                                salesManagerPro.combinedRouteAndStaffList
                                    .where((e) =>
                                        e.type == "route" &&
                                        e.displayName != "All")
                                    .toList();

                            return Expanded(
                              flex: 1,
                              child: Container(
                                width: width,
                                height: isWeb?50:40,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Autocomplete<RouteOrExecutiveModel>(
                                  key: ValueKey(
                                      'route_${salesManagerPro.selectedNewEnquiryRouteForProductWiseSalesReport}|${salesManagerPro.selectedNewEnquiryExecutiveIdForProductWiseSalesReport}'),
                                  optionsBuilder:
                                      (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text.isEmpty) {
                                      return routeList;
                                    }

                                    return routeList.where((item) => item
                                        .displayName
                                        .toLowerCase()
                                        .contains(textEditingValue.text
                                            .toLowerCase()));
                                  },
                                  displayStringForOption: (option) =>
                                      option.displayName,
                                  fieldViewBuilder: (context, controller,
                                      focusNode, onFieldSubmitted) {
                                    if (salesManagerPro
                                            .selectedNewEnquiryRouteForProductWiseSalesReport
                                            .isEmpty &&
                                        controller.text.isNotEmpty) {
                                      controller.text = '';
                                    } else if (salesManagerPro
                                            .selectedNewEnquiryRouteForProductWiseSalesReport
                                            .isNotEmpty &&
                                        controller.text !=
                                            salesManagerPro
                                                .selectedNewEnquiryRouteForProductWiseSalesReport) {
                                      controller.text = salesManagerPro
                                          .selectedNewEnquiryRouteForProductWiseSalesReport;
                                    }

                                    return TextField(
                                      controller: controller,
                                      focusNode: focusNode,
                                      onChanged: (text) {
                                        if (text.isEmpty) {
                                          salesManagerPro
                                              .filterEnquiriesByRouteForProductWiseSalesReport(
                                                  null);
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Route",
                                        border: InputBorder.none,
                                        suffixIcon: salesManagerPro
                                                .selectedNewEnquiryRouteForProductWiseSalesReport
                                                .isNotEmpty
                                            ? InkWell(
                                                onTap: () {
                                                  controller.clear();
                                                  salesManagerPro
                                                      .filterEnquiriesByRouteForProductWiseSalesReport(
                                                          null);
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                },
                                                child: const Icon(Icons.clear),
                                              )
                                            : const Icon(
                                                Icons.keyboard_arrow_down),
                                      ),
                                    );
                                  },
                                  optionsViewBuilder:
                                      (context, onSelected, options) {
                                    return Material(
                                      elevation: 4,
                                      child: Container(
                                        constraints: const BoxConstraints(
                                            maxHeight: 200),
                                        child: ListView.builder(
                                          itemCount: options.length,
                                          itemBuilder: (context, index) {
                                            final suggestion =
                                                options.elementAt(index);

                                            return ListTile(
                                              title:
                                                  Text(suggestion.displayName),
                                              onTap: () =>
                                                  onSelected(suggestion),
                                            );
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                  onSelected:
                                      (RouteOrExecutiveModel suggestion) {
                                    salesManagerPro
                                        .filterEnquiriesByRouteForProductWiseSalesReport(
                                            suggestion);
                                    FocusScope.of(context).unfocus();
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Consumer<SalesManagerMainProvider>(
                          builder: (context32, salesManagerPro, child) {
                            List<RouteOrExecutiveModel> executiveList =
                                salesManagerPro.combinedRouteAndStaffList
                                    .where((e) =>
                                        e.type == "executive" &&
                                        e.displayName != "All")
                                    .toList();

                            return Expanded(
                              flex: 1,
                              child: Container(
                                height:isWeb?50: 40,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.white),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Autocomplete<RouteOrExecutiveModel>(
                                  key: ValueKey(
                                      'executive_${salesManagerPro.selectedNewEnquiryExecutiveIdForProductWiseSalesReport}|${salesManagerPro.selectedNewEnquiryRouteForProductWiseSalesReport}'),
                                  optionsBuilder:
                                      (TextEditingValue textEditingValue) {
                                    if (textEditingValue.text.isEmpty) {
                                      return executiveList;
                                    }

                                    return executiveList.where((item) => item
                                        .displayName
                                        .toLowerCase()
                                        .contains(textEditingValue.text
                                            .toLowerCase()));
                                  },
                                  displayStringForOption: (option) =>
                                      option.displayName,
                                  fieldViewBuilder: (context, controller,
                                      focusNode, onFieldSubmitted) {
                                    if (salesManagerPro
                                            .selectedNewEnquiryExecutiveIdForProductWiseSalesReport
                                            .isEmpty &&
                                        controller.text.isNotEmpty) {
                                      controller.text = '';
                                    } else if (salesManagerPro
                                            .selectedNewEnquiryExecutiveIdForProductWiseSalesReport
                                            .isNotEmpty &&
                                        controller.text !=
                                            salesManagerPro
                                                .selectedNewEnquiryFilterNameForProductWiseSalesReport) {
                                      controller.text = salesManagerPro
                                          .selectedNewEnquiryFilterNameForProductWiseSalesReport;
                                    }

                                    return TextField(
                                      controller: controller,
                                      focusNode: focusNode,
                                      onChanged: (text) {
                                        if (text.isEmpty) {
                                          salesManagerPro
                                              .filterEnquiriesByExecutiveForProductWiseSalesReport(
                                                  null);
                                        }
                                      },
                                      decoration: InputDecoration(
                                        hintText: "Sales Executive",
                                        border: InputBorder.none,
                                        suffixIcon: salesManagerPro
                                                .selectedNewEnquiryExecutiveIdForProductWiseSalesReport
                                                .isNotEmpty
                                            ? InkWell(
                                                onTap: () {
                                                  controller.clear();
                                                  salesManagerPro
                                                      .filterEnquiriesByExecutiveForProductWiseSalesReport(
                                                          null);
                                                  FocusScope.of(context)
                                                      .unfocus();
                                                },
                                                child: const Icon(Icons.clear),
                                              )
                                            : const Icon(
                                                Icons.keyboard_arrow_down),
                                      ),
                                    );
                                  },
                                  optionsViewBuilder:
                                      (context, onSelected, options) {
                                    return Material(
                                      elevation: 4,
                                      child: Container(
                                        constraints: const BoxConstraints(
                                            maxHeight: 200),
                                        child: ListView.builder(
                                          itemCount: options.length,
                                          itemBuilder: (context, index) {
                                            final suggestion =
                                                options.elementAt(index);

                                            return ListTile(
                                              title:
                                                  Text(suggestion.displayName),
                                              onTap: () =>
                                                  onSelected(suggestion),
                                            );
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                  onSelected:
                                      (RouteOrExecutiveModel suggestion) {
                                    salesManagerPro
                                        .filterEnquiriesByExecutiveForProductWiseSalesReport(
                                            suggestion);
                                    FocusScope.of(context).unfocus();
                                  },
                                ),
                              ),
                            );
                          },
                        )
                      ],
                    ),
                  );
                }),
                sizedBoxHT10,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      Consumer<SalesManagerMainProvider>(
                          builder: (context44, smMainPro, child) {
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
                                  DateTime firstDate = DateTime(
                                      selectedDate.year,
                                      selectedDate.month,
                                      selectedDate.day);
                                  DateTime endDate = DateTime(
                                      selectedDate.year,
                                      selectedDate.month,
                                      selectedDate.day,
                                      23,
                                      59,
                                      59,
                                      999);
                                  smMainPro
                                      .setSalesReportFromDate(selectedDate);
                                  smMainPro.fetchProductSalesReportForSm(
                                      regionId: regionId,
                                      startDate: firstDate,
                                      endDate: endDate,
                                      regionName: regionName);
                                },
                              );
                            },
                            child: Container(
                              height: height / 17.5,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: smMainPro
                                              .salesReportFromDate.isNotEmpty
                                          ? smMainPro.salesReportFromDate
                                          : "From Date",
                                      fontSize: isWeb?font15:font13),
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
                      Consumer<SalesManagerMainProvider>(
                          builder: (context44, smMainPro, child) {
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
                                  if (smMainPro.salesReportFromDateTime !=
                                      null) {
                                    if (!selectedDate.isBefore(
                                        smMainPro.salesReportFromDateTime!)) {
                                      DateTime endDate = DateTime(
                                          selectedDate.year,
                                          selectedDate.month,
                                          selectedDate.day,
                                          23,
                                          59,
                                          59,
                                          999);
                                      smMainPro
                                          .setSalesReportToDate(selectedDate);
                                      smMainPro.fetchProductSalesReportForSm(
                                          regionId: regionId,
                                          startDate: smMainPro
                                              .salesReportFromDateTime!,
                                          endDate: endDate,
                                          regionName: regionName);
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
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              // margin: const EdgeInsets.symmetric(horizontal: 15),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),

                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text:
                                          smMainPro.salesReportToDate.isNotEmpty
                                              ? smMainPro.salesReportToDate
                                              : "To Date",
                                      fontSize: isWeb?font15:font13),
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
                  height: 24,
                ),
                Consumer<SalesManagerMainProvider>(
                    builder: (context57, salesReportPro, child) {
                  return !salesReportPro.productReportIsLoadingForSm
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            sizedBoxHT10,
                            salesReportPro.fiveGallonBottleCountForSm > 0
                                ? Padding(
                                    padding: const EdgeInsets.only(left: 10),
                                    child: Text_Widget(
                                      text: 'Five Gallon Bottle',
                                      fontSize: font13,
                                      fontweight: wt600,
                                      color: black1111,
                                    ))
                                : const SizedBox.shrink(),
                            sizedBoxHT10,
                            Consumer<SalesManagerMainProvider>(
                                builder: (context23, salesReportPro, child) {
                              return ProductStatusCard(
                                text: "5 Gallon Bottle",
                                productImage: 'assets/bottle_Img.png',
                                count: salesReportPro.fiveGallonBottleCountForSm
                                    .toInt(),
                                total: salesReportPro.totalPriceAmount,
                                // salesReportPro.fiveGallonBottleCountForSm*salesReportPro.fiveGallonPriceForSm,
                              );
                            }),
                            salesReportPro
                                    .productReportPetBottlesForSm.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, top: 10),
                                    child: Text(
                                      "Pet Bottles",
                                      style: TextStyle(
                                          fontWeight: wt600,
                                          fontSize: font13,
                                          color: black1111),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            sizedBoxHT5,
                            salesReportPro
                                    .productReportPetBottlesForSm.isNotEmpty
                                ? Consumer<SalesManagerMainProvider>(builder:
                                    (context23, salesReportPro, child) {
                                    return ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: salesReportPro
                                          .productReportPetBottlesForSm.length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context56, index) {
                                        var items = salesReportPro
                                                .productReportPetBottlesForSm[
                                            index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5.0),
                                          child: ProductStatusCard(
                                            text: items.productName,
                                            productImage: items.imageUrl,
                                            count: items.count,
                                            total: items.productTotal,
                                          ),
                                        );
                                      },
                                    );
                                  })
                                : const SizedBox.shrink(),
                            salesReportPro
                                    .productReportAccessoriesForSm.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, top: 10),
                                    child: Text(
                                      "Accessories",
                                      style: TextStyle(
                                          fontWeight: wt600,
                                          fontSize: font13,
                                          color: black1111),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            const SizedBox(height: 5),
                            salesReportPro
                                    .productReportAccessoriesForSm.isNotEmpty
                                ? Consumer<SalesManagerMainProvider>(builder:
                                    (context23, salesReportPro, child) {
                                    return ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: salesReportPro
                                          .productReportAccessoriesForSm.length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context81, index) {
                                        var items = salesReportPro
                                                .productReportAccessoriesForSm[
                                            index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5.0),
                                          child: ProductStatusCard(
                                              text: items.productName,
                                              productImage: items.imageUrl,
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : const SizedBox.shrink(),
                            const SizedBox(height: 5),
                            salesReportPro.others.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, top: 10),
                                    child: Text(
                                      "Others",
                                      style: TextStyle(
                                          fontWeight: wt600,
                                          fontSize: font13,
                                          color: black1111),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            salesReportPro.others.isNotEmpty
                                ? Consumer<SalesManagerMainProvider>(builder:
                                    (context23, salesReportPro, child) {
                                    return ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: salesReportPro.others.length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context81, index) {
                                        var items =
                                            salesReportPro.others[index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5.0),
                                          child: ProductStatusCard(
                                              text: items.productName,
                                              productImage: items.imageUrl,
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : const SizedBox.shrink(),
                            const SizedBox(height: 5),
                            salesReportPro.productReportCoupons.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, top: 10),
                                    child: Text(
                                      "Coupons",
                                      style: TextStyle(
                                          fontWeight: wt600,
                                          fontSize: font13,
                                          color: black1111),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            salesReportPro.productReportCoupons.isNotEmpty
                                ? Consumer<SalesManagerMainProvider>(builder:
                                    (context23, salesReportPro, child) {
                                    return ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: salesReportPro
                                          .productReportCoupons.length,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context81, index) {
                                        var items = salesReportPro
                                            .productReportCoupons[index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 5.0),
                                          child: ProductStatusCard(
                                              text: items.productName,
                                              productImage: items.imageUrl,
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : const SizedBox.shrink(),
                          ],
                        )
                      : Center(
                          child: Image.asset(
                          'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                          scale: 4.5,
                        ));
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProductStatusCard extends StatelessWidget {
  const ProductStatusCard({
    super.key,
    required this.text,
    required this.productImage,
    required this.count,
    required this.total,
  });
  final String text;
  final String productImage;
  final int count;
  final double total;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Container(
                  height: 37,
                  width: 37,
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Center(
                    child: text == "5 Gallon Bottle"
                        ? Image.asset(productImage)
                        : Image.network(productImage,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[200],
                          child: const Icon(
                            Icons.broken_image_outlined,
                            color: Colors.grey,
                            size: 32,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text_Widget(
                    text: text,
                    color: black0000,
                    fontSize: 13,
                    fontweight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Text_Widget(
                text: count.toString(),
                color: black0000,
                fontSize: 13,
                fontweight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text_Widget(
                text: '${amountFormat(total)}AED',
                color: black0000,
                fontSize: 13,
                fontweight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(
            width: 4,
          )
        ],
      ),
    );
  }
}
