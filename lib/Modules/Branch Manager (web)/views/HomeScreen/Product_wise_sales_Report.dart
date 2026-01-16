import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../Salesman/views/salesReportScreen.dart/views/product_wise_sale_screen.dart';
import '../../Branch Controller/dashboardScreenProviderforBM.dart';

class ProductWiseSalesReport extends StatelessWidget {
  String regionId;
  String regionName;
  String from;
  String routeId;
  String routeNumber;
  ProductWiseSalesReport(
      {super.key,
      required this.regionId,
      required this.regionName,
      required this.from,
      required this.routeId,
      required this.routeNumber});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DashboardScreenProviderForBM>(
        builder: (context, valuePr, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Product wise sales Report ",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            from == "admin" ? back(context) : valuePr.backProduct();
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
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
                                  from == "route"
                                      ? smMainPro
                                          .fetchProductSalesReportForBMRoute(
                                              regionId: regionId,
                                              startDate: firstDate,
                                              endDate: endDate,
                                              regionName: regionName,
                                              routeNumber: routeNumber)
                                      : smMainPro.fetchProductSalesReportForSm(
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
                                : SizedBox.shrink(),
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
                                : SizedBox.shrink(),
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
                                            productImage:
                                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                            count: items.count,
                                            total: items.productTotal,
                                          ),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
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
                                : SizedBox.shrink(),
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
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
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
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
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
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
                          ],
                        )
                      : Center(child: CircularProgressIndicator());
                }),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class ProductWiseSalesReportGM extends StatelessWidget {
  String regionId;
  String regionName;
  String from;
  String routeId;
  String routeNumber;
  ProductWiseSalesReportGM(
      {super.key,
      required this.regionId,
      required this.regionName,
      required this.from,
      required this.routeId,
      required this.routeNumber});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DashboardScreenProviderForBM>(
        builder: (context, valuePr, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Product wise sales Report ",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            back(context);
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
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
                                  from == "route"
                                      ? smMainPro
                                          .fetchProductSalesReportForBMRoute(
                                              regionId: regionId,
                                              startDate: firstDate,
                                              endDate: endDate,
                                              regionName: regionName,
                                              routeNumber: routeNumber)
                                      : smMainPro.fetchProductSalesReportForSm(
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
                                : SizedBox.shrink(),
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
                                : SizedBox.shrink(),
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
                                            productImage:
                                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                            count: items.count,
                                            total: items.productTotal,
                                          ),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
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
                                : SizedBox.shrink(),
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
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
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
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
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
                                              productImage:
                                                  "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                              count: items.count,
                                              total: items.productTotal),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
                          ],
                        )
                      : Center(child: CircularProgressIndicator());
                }),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class ProductWiseSalesReportGMHome extends StatelessWidget {
  ProductWiseSalesReportGMHome({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DashboardScreenProviderForBM>(
        builder: (context, valuePr, child) {
      return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Product wise sales Report ",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            back(context);
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer<SalesManagerMainProvider>(
                  builder: (context, bmSalesProvider, child) {
                    return Container(
                      height: 50,
                      margin: EdgeInsets.only(bottom: 15),
                      width: double.infinity,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: Wrap(
                          spacing: 10.0,
                          runSpacing: 8.0,
                          alignment: WrapAlignment.start,
                          children: bmSalesProvider.regions.map((region) {
                            final isSelected = bmSalesProvider
                                    .selectedRegionNameForGMProduct ==
                                region["name"];

                            return InkWell(
                              onTap: () {
                                bmSalesProvider.selectRegionForGMProduct(
                                  region["name"]!,
                                  region["id"]!,
                                );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: isSelected ? blue3F9D : whiteFFFF,
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: isSelected
                                            ? blue3F9D
                                            : grey5454.withOpacity(0.3),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Text(
                                      region["name"]!,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color:
                                            isSelected ? whiteFFFF : grey5454,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8),
                                    child: Image.asset(
                                      "assets/images/location.png",
                                      color: isSelected ? blue3F9D : black1111,
                                      height: 14,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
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
                                  smMainPro.fetchProductSalesReportForGMhome(
                                    startDate: firstDate,
                                    endDate: endDate,
                                  );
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
                                      smMainPro
                                          .fetchProductSalesReportForGMhome(
                                        startDate:
                                            smMainPro.salesReportFromDateTime!,
                                        endDate: endDate,
                                      );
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
                                : SizedBox.shrink(),
                            sizedBoxHT10,
                            Consumer<SalesManagerMainProvider>(
                                builder: (context23, salesReportPro, child) {
                              return ProductStatusCardGmHome(
                                text: "5 Gallon Bottle",
                                productImage: 'assets/bottle_Img.png',
                                count: salesReportPro.fiveGallonBottleCountForSm
                                    .toInt(),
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
                                : SizedBox.shrink(),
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
                                          child: ProductStatusCardGmHome(
                                            text: items.productName,
                                            productImage:
                                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                            count: items.count,
                                            // total: items.productTotal,
                                          ),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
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
                                : SizedBox.shrink(),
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
                                          child: ProductStatusCardGmHome(
                                            text: items.productName,
                                            productImage:
                                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                            count: items.count,
                                            // total: items.productTotal
                                          ),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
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
                                          child: ProductStatusCardGmHome(
                                            text: items.productName,
                                            productImage:
                                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                            count: items.count,
                                            // total: items.productTotal
                                          ),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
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
                                          child: ProductStatusCardGmHome(
                                            text: items.productName,
                                            productImage:
                                                "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${items.imageUrl}",
                                            count: items.count,
                                            // total: items.productTotal
                                          ),
                                        );
                                      },
                                    );
                                  })
                                : SizedBox.shrink(),
                          ],
                        )
                      : Center(child: CircularProgressIndicator());
                }),
              ],
            ),
          ),
        ),
      );
    });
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
                        : Image.network(productImage),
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
            flex: 1,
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

class ProductStatusCardGmHome extends StatelessWidget {
  const ProductStatusCardGmHome({
    super.key,
    required this.text,
    required this.productImage,
    required this.count,
  });
  final String text;
  final String productImage;
  final int count;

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
                        : Image.network(productImage),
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
          // Expanded(
          //   flex: 1,
          //   child: Align(
          //     alignment: Alignment.centerRight,
          //     child: Text_Widget(
          //       text: '${amountFormat(total)}AED',
          //       color: black0000,
          //       fontSize: 13,
          //       fontweight: FontWeight.w600,
          //     ),
          //   ),
          // ),
          const SizedBox(
            width: 4,
          )
        ],
      ),
    );
  }
}
