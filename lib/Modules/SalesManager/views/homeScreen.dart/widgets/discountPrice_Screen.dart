import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/widgets/petBottleDiscountPriceList.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../controllers/salesmanager_Home_Screen_Controller.dart';
import 'discountPriceList.dart';

class DiscountPriceScreen extends StatelessWidget {
  final String regionId;
  const DiscountPriceScreen({super.key, required this.regionId});

  @override
  Widget build(BuildContext context) {
    log("Region ID: $regionId");
    var width = MediaQuery.of(context).size.width;
    var isWeb=width>600;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'Discount Price',
        fontWeight: wt600,
        fontSize: 16,
        actions: [
          Consumer<SalesManagerHomeScreenProvider>(
              builder: (context57, pro, child) {
            return GestureDetector(
                onTap: () {
                  pro.toggleDiscountPriceOverViewVisible();
                  if (pro.discountPriceOverViewVisible) {
                    pro.fetchDiscountPriceOverView();
                  }
                },
                child: const Icon(Icons.summarize_outlined));
          }),
          const SizedBox(
            width: 8,
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            sizedBoxHT10,
            //discount price overview
            Consumer<SalesManagerHomeScreenProvider>(
              builder: (context, pro, child) {
                if (!pro.discountPriceOverViewVisible) return const SizedBox();
                final pending = pro.discountPriceOverViewList
                    .where((s) => s == 'PENDING')
                    .length;
                final approved = pro.discountPriceOverViewList
                    .where((s) => s == 'APPROVED')
                    .length;
                final rejected = pro.discountPriceOverViewList
                    .where((s) => s == 'REJECTED')
                    .length;
                return Container(
                  margin:
                      const EdgeInsets.only(bottom: 10, left: 10, right: 10),
                  height: 65,
                  width: width,
                  decoration: BoxDecoration(
                    border: Border.all(color: whiteE6E6),
                    borderRadius: BorderRadius.circular(10.91),
                    color: blue3F9D,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Center(
                                child: Text('Pending',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ),
                            VerticalDivider(
                                color: Colors.white,
                                thickness: 1,
                                endIndent: 5,
                                indent: 5),
                            Expanded(
                              child: Center(
                                child: Text('Approved',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ),
                            VerticalDivider(
                                color: Colors.white,
                                thickness: 1,
                                endIndent: 5,
                                indent: 5),
                            Expanded(
                              child: Center(
                                child: Text('Rejected',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Center(
                                child: Text('$pending',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w300)),
                              ),
                            ),
                            const VerticalDivider(
                              color: Colors.white,
                              thickness: 1,
                              endIndent: 5,
                              indent: 5,
                            ),
                            Expanded(
                              child: Center(
                                child: Text('$approved',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w300)),
                              ),
                            ),
                            const VerticalDivider(
                              color: Colors.white,
                              thickness: 1,
                              endIndent: 5,
                              indent: 5,
                            ),
                            Expanded(
                              child: Center(
                                child: Text('$rejected',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w300)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            sizedBoxHT10,

            Consumer<SalesManagerHomeScreenProvider>(
              builder: (context, salesManagerPro, child) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          if (salesManagerPro.pbFromDateTime != null) {
                            salesManagerPro.setDpFromDate(salesManagerPro.pbFromDateTime!);
                          }
                          if (salesManagerPro.pbToDateTime != null) {
                            salesManagerPro.setDpTODate(salesManagerPro.pbToDateTime!);
                          }
                          
                          salesManagerPro
                              .setSelectedDiscountPriceType('WATER_PRICE');
                          salesManagerPro.fetchDiscountPriceOverView();
                          
                          DateTime now = DateTime.now();
                          DateTime fromDate = salesManagerPro.dpFromDateTime ?? DateTime(now.year, now.month, now.day, 0, 0, 0);
                          DateTime toDate = salesManagerPro.dpToDateTime ?? DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                          
                          if (salesManagerPro.dpFromDateTime == null) {
                            salesManagerPro.setDpFromDate(fromDate);
                          }
                          if (salesManagerPro.dpToDateTime == null) {
                            salesManagerPro.setDpTODate(toDate);
                          }
                          
                          String status = salesManagerPro.discountPriceStatus;
                          String mappedStatus = "PENDING";
                          if (status == "Approved") {
                            mappedStatus = "APPROVED";
                          } else if (status == "Reject" || status == "REJECTED") {
                            mappedStatus = "REJECTED";
                          }
                          
                          DateTime calculatedEndDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999);
                          salesManagerPro.fetchDiscountPrice(
                              mappedStatus, fromDate, calculatedEndDate);
                        },
                        child: Container(
                          width: width / 2.5,
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 20),
                          decoration: BoxDecoration(
                            color: salesManagerPro.selectedDiscountPriceType ==
                                    'WATER_PRICE'
                                ? blue3F9D
                                : whiteFFFF,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: blue3F9D),
                          ),
                          child: Center(
                            child: Text(
                              'Water Price',
                              style: TextStyle(
                                fontSize: isWeb?font16:font15,
                                color:
                                    salesManagerPro.selectedDiscountPriceType ==
                                            'WATER_PRICE'
                                        ? whiteFFFF
                                        : blue3F9D,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      InkWell(
                        onTap: () {
                          if (salesManagerPro.dpFromDateTime != null) {
                            salesManagerPro.setPbFromDate(salesManagerPro.dpFromDateTime!);
                          }
                          if (salesManagerPro.dpToDateTime != null) {
                            salesManagerPro.setPbTODate(salesManagerPro.dpToDateTime!);
                          }
                          
                          salesManagerPro
                              .setSelectedDiscountPriceType('PET_BOTTLE');
                          salesManagerPro.fetchDiscountPriceOverView();
                          
                          DateTime now = DateTime.now();
                          DateTime fromDate = salesManagerPro.pbFromDateTime ?? DateTime(now.year, now.month, now.day, 0, 0, 0);
                          DateTime toDate = salesManagerPro.pbToDateTime ?? DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                          
                          if (salesManagerPro.pbFromDateTime == null) {
                            salesManagerPro.setPbFromDate(fromDate);
                          }
                          if (salesManagerPro.pbToDateTime == null) {
                            salesManagerPro.setPbTODate(toDate);
                          }
                          
                          String status = salesManagerPro.petBottleDiscountStatus;
                          if (status.isEmpty) {
                            status = "Pending";
                            salesManagerPro.updatePetBottleDiscountStatus("Pending");
                          }
                          
                          String mappedStatus = "PENDING";
                          if (status == "Approved") {
                            mappedStatus = "APPROVED";
                          } else if (status == "Reject" || status == "REJECTED") {
                            mappedStatus = "REJECTED";
                          }
                          
                          DateTime calculatedEndDate = DateTime(toDate.year, toDate.month, toDate.day, 23, 59, 59, 999);
                          salesManagerPro.fetchPetBottleDiscountApprovals(
                              mappedStatus, fromDate, calculatedEndDate);
                        },
                        child: Container(
                          width: width / 2.5,
                          padding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 20),
                          decoration: BoxDecoration(
                            color: salesManagerPro.selectedDiscountPriceType ==
                                    'PET_BOTTLE'
                                ? blue3F9D
                                : whiteFFFF,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: blue3F9D),
                          ),
                          child: Center(
                            child: Text(
                              'Pet Bottle',
                              style: TextStyle(
                                fontSize: isWeb?font16:font15,
                                color:
                                    salesManagerPro.selectedDiscountPriceType ==
                                            'PET_BOTTLE'
                                        ? whiteFFFF
                                        : blue3F9D,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            sizedBoxHT10,
            Consumer<SalesManagerHomeScreenProvider>(
                builder: (context, salesManagerPro, _) {
              return Expanded(
                  child: getDiscountPricePerType(
                      salesManagerPro.selectedDiscountPriceType));
            }),
          ],
        ),
      ),
    );
  }
}

Widget getDiscountPricePerType(String discountType) {
  switch (discountType) {
    case 'WATER_PRICE':
      return const DiscountPriceWidget();

    case 'PET_BOTTLE':
      return const PetBottleDiscountPriceWidget();
    default:
      return const DiscountPriceWidget();
  }
}

class CustomTabBarForSm extends StatelessWidget {
  final List<String> categories;
  final List<int> counts;
  final String selectedCategory;
  final Function(String) onCategorySelected;
  final Function(int) onToggleIndexChanged;
  final Color? selectedContainerColor;

  const CustomTabBarForSm({
    super.key,
    required this.categories,
    required this.counts,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.onToggleIndexChanged,
    this.selectedContainerColor,
  });

  @override
  Widget build(BuildContext context) {
    final blueColor = selectedContainerColor ?? blue4E9E;
    const whiteColor = Color(0xFFFFFFFF);
    final greyBg = const Color(0xFFE6E6E6).withOpacity(0.67);
    const greyText = Color(0xFF545454);
    final countBgSelected = whiteColor.withOpacity(0.27);
    final countBgUnselected = greyBg.withOpacity(0.5);
    const countTextSelected = whiteColor;
    const countTextUnselected = greyText;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          // border: Border.all(color: const Color(0xFFE6E6E6), width: 0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(categories.length, (index) {
            final String category = categories[index];
            final int count = counts.length > index ? counts[index] : 0;
            final bool isSelected = category == selectedCategory;
            var width = MediaQuery.of(context).size.width;
            var isWeb=width>600;
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  onCategorySelected(category);
                  onToggleIndexChanged(index);
                },
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Container(
                    // Fixed padding to prevent height increase
                    padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal:
                            8), // Reduced vertical padding for consistency
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: isSelected ? blueColor : greyBg,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            category,
                            style: TextStyle(
                              color: isSelected ? whiteColor : greyText,
                              fontSize: isWeb?16:14,
                              fontWeight: FontWeight.w400,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (count > 0) ...[
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? countBgSelected
                                  : countBgUnselected,
                              shape: BoxShape.circle, // Round container
                              // border: Border.all(
                              //   color: isSelected ? whiteColor : greyText,
                              //   width: 0.5,
                              // ),
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 20,
                              minHeight: 20,
                            ),
                            child: Text(
                              count.toString(),
                              style: TextStyle(
                                color: isSelected
                                    ? countTextSelected
                                    : countTextUnselected,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
