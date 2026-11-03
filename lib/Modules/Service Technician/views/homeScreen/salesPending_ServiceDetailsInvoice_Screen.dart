import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/models/serviceRequestSalesman.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/salesServiced_ServiceDetails_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';

class SalesPendingServiceDetailsInvoiceScreen extends StatelessWidget {
  final String userName;
  final String userId;
  final String userPhone;
  final String userRouteNumber;
  final String userRegionId;
  final String userRegion;
  final String userDesignation;
  final String userPhoto;
  final ServiceRequestSalesMan? request;

  const SalesPendingServiceDetailsInvoiceScreen({
    super.key,
    required this.userName,
    required this.userId,
    required this.userRouteNumber,
    required this.userRegion,
    required this.userPhone,
    required this.userDesignation,
    required this.userRegionId,
    required this.userPhoto,
    this.request,
  });

  @override
  Widget build(BuildContext context) {
    final approvedSpares = request?.sparePartsList.where((item) {
      if (item is Map) {
        final status = (item['SPARE_STATUS'] ?? '').toString().toLowerCase();
        return status == 'approved' || status == 'used';
      }
      return false;
    }).toList() ?? [];

    final double sparesTotal = approvedSpares.fold<double>(0.0, (sum, item) {
      final price = (item['PRICE'] as num?)?.toDouble() ?? 0.0;
      final qty = (item['REQUESTED_QUANTITY'] as num?)?.toInt() ?? 1;
      return sum + (price * qty);
    });

    final double baseServiceAmount =
        double.tryParse(request?.serviceAmount ?? '0') ?? 0.0;
    final double totalAmount = sparesTotal + baseServiceAmount;

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: "Service  Details",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              child: Column(
                children: [
                  Container(
                    width: width,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage("assets/images/serviceInvoiceBg.png"),
                          fit: BoxFit.cover),
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(16),
                          topLeft: Radius.circular(16)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text_Widget(
                          text: "Service Invoice",
                          fontSize: 18,
                          fontweight: FontWeight.w700,
                          color: whiteFFFF,
                        ),
                        Text_Widget(
                          text: (request?.products != null &&
                                  request!.products!.isNotEmpty)
                              ? request!.products!.values.first.productName
                              : "Product",
                          fontSize: 10,
                          fontweight: FontWeight.w500,
                          color: whiteFFFF,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 17),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(16),
                          bottomRight: Radius.circular(16)),
                      color: whiteFFFF,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (approvedSpares.isNotEmpty) ...[
                          ...approvedSpares.map((item) {
                            final pName = item['PRODUCT_NAME'] ?? 'Spare Part';
                            final pQty = item['REQUESTED_QUANTITY'] ?? 1;
                            final pPrice =
                                (item['PRICE'] as num?)?.toDouble() ?? 0.0;
                            final totalPartPrice = pPrice * (pQty as num);
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "$pName (x$pQty)",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  Text_Widget(
                                    text:
                                        "${totalPartPrice.toStringAsFixed(2)} AED",
                                    fontSize: 13,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                ],
                              ),
                            );
                          }),
                        ],
                        if (baseServiceAmount > 0 || approvedSpares.isEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                const Text_Widget(
                                  text: "Service Charge",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                                Text_Widget(
                                  text:
                                      "${baseServiceAmount.toStringAsFixed(2)} AED",
                                  fontSize: 13,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                              ],
                            ),
                          ),
                        const Divider(
                          height: 0.9,
                          color: greyE8E8,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text_Widget(
                              text: "Total Amount",
                              fontSize: 16,
                              fontweight: FontWeight.w600,
                              color: blue2C3F,
                            ),
                            Text_Widget(
                              text: "${totalAmount.toStringAsFixed(2)} AED",
                              fontSize: 16,
                              fontweight: FontWeight.w600,
                              color: blue2C3F,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT16,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: width / 2.4,
                        child: SecondaryButton_Widget(
                          text: "Download",
                          onPressed: () {},
                        ),
                      ),
                      SizedBox(
                        width: width / 2.4,
                        child: PrimaryButton_Widget(
                          text: "Share",
                          onPressed: () {},
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            PrimaryButton_Widget(
                text: "Continue",
                onPressed: () {
                  callNextReplacement(
                      ServiceTechnicianHomeScreen(
                          selectedServiceCategory: 'Serviced',
                          userId: userId,
                          userName: userName,
                          userPhone: userPhone,
                          userRouteNumber: userRouteNumber,
                          userRegionId: userRegionId,
                          userRegion: userRegion,
                          userDesignation: userDesignation,
                          userPhoto: userPhoto),
                      context);
                })
          ],
        ),
      ),
    );
  }
}
