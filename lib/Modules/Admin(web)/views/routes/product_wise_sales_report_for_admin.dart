import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/HomeScreen/Product_wise_sales_Report.dart'
    show ProductStatusCard;
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../Widgets/textWidget/texts_Widget.dart';

class ProductWiseSalesReportForAdmin extends StatefulWidget {
  final String? routeRegionId;
  final String routeRegionName;
  final String routeNumber;
  final String from;

  const ProductWiseSalesReportForAdmin({
    super.key,
    required this.routeRegionId,
    required this.routeRegionName,
    required this.routeNumber,
    required this.from,
  });

  @override
  State<ProductWiseSalesReportForAdmin> createState() =>
      _ProductWiseSalesReportForAdminState();
}

class _ProductWiseSalesReportForAdminState
    extends State<ProductWiseSalesReportForAdmin> {
  String fromDateText = "";
  String toDateText = "";
  DateTime? fromDateTime;
  DateTime? toDateTime;

  @override
  void initState() {
    super.initState();
    // Today's data load on open
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final now = DateTime.now();
      final firstDate = DateTime(now.year, now.month, now.day);
      final endDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
      setState(() {
        fromDateText = DateFormat('dd/MM/yyyy').format(firstDate);
        toDateText = DateFormat('dd/MM/yyyy').format(endDate);
        fromDateTime = firstDate;
        toDateTime = endDate;
      });
      Provider.of<AdminProvider>(context, listen: false)
          .fetchProductSalesReportForAdmin(
        regionId: widget.routeRegionId ?? '',
        regionName: widget.routeRegionName,
        startDate: firstDate,
        endDate: endDate,
        routeName: widget.routeNumber,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Product wise sales Report",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () => back(context),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Date pickers
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    // From Date
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate: fromDateTime ?? DateTime.now(),
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              final firstDate = DateTime(selectedDate.year,
                                  selectedDate.month, selectedDate.day);
                              final endDate = toDateTime ??
                                  DateTime(
                                      selectedDate.year,
                                      selectedDate.month,
                                      selectedDate.day,
                                      23,
                                      59,
                                      59,
                                      999);
                              setState(() {
                                fromDateTime = firstDate;
                                fromDateText = DateFormat('dd/MM/yyyy')
                                    .format(selectedDate);
                              });
                              if (toDateTime != null) {
                                await Provider.of<AdminProvider>(context,
                                        listen: false)
                                    .fetchProductSalesReportForAdmin(
                                  regionId: widget.routeRegionId ?? '',
                                  regionName: widget.routeRegionName,
                                  startDate: firstDate,
                                  endDate: endDate,
                                  routeName: widget.routeNumber,
                                );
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
                                text: fromDateText.isNotEmpty
                                    ? fromDateText
                                    : "From Date",
                                fontSize: font13,
                              ),
                              const Icon(Icons.calendar_month_outlined,
                                  color: violet3F9D),
                            ],
                          ),
                        ),
                      ),
                    ),
                    sizedBoxWT15,
                    // To Date
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate: toDateTime ?? DateTime.now(),
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              if (fromDateTime != null) {
                                if (!selectedDate.isBefore(fromDateTime!)) {
                                  final endDate = DateTime(
                                      selectedDate.year,
                                      selectedDate.month,
                                      selectedDate.day,
                                      23,
                                      59,
                                      59,
                                      999);
                                  setState(() {
                                    toDateTime = endDate;
                                    toDateText = DateFormat('dd/MM/yyyy')
                                        .format(selectedDate);
                                  });
                                  await Provider.of<AdminProvider>(context,
                                          listen: false)
                                      .fetchProductSalesReportForAdmin(
                                    regionId: widget.routeRegionId ?? '',
                                    regionName: widget.routeRegionName,
                                    startDate: fromDateTime!,
                                    endDate: endDate,
                                    routeName: widget.routeNumber,
                                  );
                                } else {
                                  showSnackbar(context,
                                      "Please select a To Date after From Date");
                                }
                              } else {
                                showSnackbar(
                                    context, "Please select From Date first");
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
                                text: toDateText.isNotEmpty
                                    ? toDateText
                                    : "To Date",
                                fontSize: font13,
                              ),
                              const Icon(Icons.calendar_month_outlined,
                                  color: violet3F9D),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Data
              Consumer<AdminProvider>(
                builder: (context, adminPro, child) {
                  return !adminPro.productReportIsLoadingForAdmin
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            sizedBoxHT10,

                            // Five Gallon
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Text_Widget(
                                text: 'Five Gallon Bottle',
                                fontSize: font13,
                                fontweight: wt600,
                                color: black1111,
                              ),
                            ),
                            sizedBoxHT10,
                            ProductStatusCard(
                              text: "5 Gallon Bottle",
                              productImage: 'assets/bottle_Img.png',
                              count: adminPro.fiveGallonBottleCountForAdmin
                                  .toInt(),
                              total: adminPro.fiveGallonBottleCountForAdmin *
                                  adminPro.fiveGallonPriceForAdmin,
                            ),

                            // Pet Bottles
                            adminPro.productReportPetBottlesForAdmin.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, top: 10),
                                    child: Text("Pet Bottles",
                                        style: TextStyle(
                                            fontWeight: wt600,
                                            fontSize: font13,
                                            color: black1111)),
                                  )
                                : const SizedBox.shrink(),
                            sizedBoxHT5,
                            ListView.builder(
                              shrinkWrap: true,
                              itemCount: adminPro
                                  .productReportPetBottlesForAdmin.length,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                var item = adminPro
                                    .productReportPetBottlesForAdmin[index];
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 5.0),
                                  child: ProductStatusCard(
                                    text: item.productName,
                                    productImage:
                                        item.imageUrl.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', ''),
                                    count: item.count,
                                    total: item.productTotal,
                                  ),
                                );
                              },
                            ),

                            // Accessories
                            adminPro.productReportAccessoriesForAdmin.isNotEmpty
                                ? Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, top: 10),
                                    child: Text("Accessories",
                                        style: TextStyle(
                                            fontWeight: wt600,
                                            fontSize: font13,
                                            color: black1111)),
                                  )
                                : const SizedBox.shrink(),
                            const SizedBox(height: 5),
                            ListView.builder(
                              shrinkWrap: true,
                              itemCount: adminPro
                                  .productReportAccessoriesForAdmin.length,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                var item = adminPro
                                    .productReportAccessoriesForAdmin[index];
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 5.0),
                                  child: ProductStatusCard(
                                    text: item.productName,
                                    productImage:
                                        item.imageUrl.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', ''),
                                    count: item.count,
                                    total: item.productTotal,
                                  ),
                                );
                              },
                            ),
                          ],
                        )
                      : const Center(child: CircularProgressIndicator());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
