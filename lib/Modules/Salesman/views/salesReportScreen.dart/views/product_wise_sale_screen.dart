import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/homeScreen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/calendarTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:flutter/foundation.dart'; // for kIsWeb

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../controllers/saleReportScreenController.dart';

class ProductWiseSaleScreen extends StatelessWidget {
  final String userId, routeId;
  ProductWiseSaleScreen({super.key, required this.userId, required this.routeId});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var isMobile = width < 600;
    var horizontalPadding = isMobile ? 15.0 : 40.0;
    var contentMaxWidth = isMobile ? double.infinity : 1000.0; // Limit max width on wide screens

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Product wise sales",
        onBackPressed: () => Navigator.pop(context),
      ),
      body: SafeArea(
        child: Center(
          child: Container(
            width: contentMaxWidth,
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 15),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Consumer2<SaleReportScreenProvider, SalesManProvider>(
                        builder: (context, salesReportPro, salesManPro, child) {
                          return Visibility(visible: !salesReportPro.productReportIsLoading,
                            child: InkWell(
                              onTap: () {
                                salesManPro.selectDateDialogue(
                                  context: context,
                                  lastDate: DateTime.now(),
                                  firstDate: DateTime(2015),
                                  initialDate: DateTime.now(),
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) async {
                                    DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                    DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                                    salesReportPro.fetchProductCounts(userId: userId, startDate: firstDate, endDate: endDate, routeId: routeId);
                                  },
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        salesManPro.dateController.text.isEmpty
                                            ? DateFormat('E, dd MMM').format(DateTime.now())
                                            : salesManPro.dateController.text,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const Icon(
                                      Icons.calendar_month,
                                      color: grey5454,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      Consumer<SaleReportScreenProvider>(
                        builder: (context, salesReportPro, child) {
                          if (salesReportPro.productReportIsLoading) {
                            return Center(child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5));
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 10),
                              Padding(
                                padding: const EdgeInsets.only(left: 10),
                                child: Text_Widget(
                                  text: 'Five Gallon Bottle',
                                  fontSize: font13,
                                  fontweight: wt600,
                                  color: black1111,
                                ),
                              ),
                              const SizedBox(height: 10),
                              OrderStatusCard1(
                                text: "5 Gallon Bottle",
                                productImage: 'assets/bottle_Img.png',
                                count: (salesReportPro.fiveGallonBottleCount + salesReportPro.focBottlesCount).toInt() + salesReportPro.mfocBottlesCount,
                              ),
                              const SizedBox(height: 20),
                              _buildProductSection(
                                  context, 'Pet Bottles', salesReportPro.productReportPetBottles),
                              _buildProductSection(
                                  context, 'Accessories', salesReportPro.productReportAccessories),
                              _buildProductSection(
                                  context, 'Others', salesReportPro.productReportOthers),
                              const SizedBox(height: 10),
                              Padding(
                                padding: const EdgeInsets.only(left: 10.0, top: 10),
                                child: Text_Widget(
                                  text: 'Coupons',
                                  fontSize: font14,
                                  fontweight: wt600,
                                ),
                              ),
                              const SizedBox(height: 13),
                              Consumer2<SalesManProvider, SaleReportScreenProvider>(
                                builder: (context, provider, salesReportPro, child) {
                                  print(provider.couponsDataList.length,);
                                  print("dasdassssssssssssss");
                                  return ListView.builder(
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemCount: provider.couponsDataList.length,
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) {
                                      final coupon = provider.couponsDataList[index];
                                      final soldQuantity =
                                      salesReportPro.getCouponSoldQuantity(coupon.couponId);
                                      return Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        margin:
                                        const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(15),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              height: 40,
                                              width: 40,
                                              margin: EdgeInsets.only(right: 10),
                                              padding: EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(10),
                                                boxShadow: const [
                                                  BoxShadow(
                                                    color: grey0D0D,
                                                    blurRadius: 1,
                                                    spreadRadius: 1,
                                                  ),
                                                ],
                                                color: whiteFFFF,
                                              ),
                                              child:kIsWeb? Image.network("https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${coupon.couponImage}", width: 100, height: 100):Image.network(coupon.couponImage, scale: 3),
                                            ),
                                            Expanded(
                                              child: Text_Widget(
                                                text: coupon.couponName,
                                                fontSize: font14,
                                                textOverflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: '$soldQuantity',
                                              fontSize: font16,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                              const SizedBox(height: 25),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductSection(BuildContext context, String title, List productList) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10.0, top: 10),
          child: Text(
            title,
            style: TextStyle(fontWeight: wt600, fontSize: font13, color: black1111),
          ),
        ),
        const SizedBox(height: 5),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: productList.length,
          itemBuilder: (context, index) {
            var item = productList[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 5.0),
              child: OrderStatusCard1(
                text: item.productName,
                productImage: item.imageUrl,
                count: item.count,
              ),
            );
          },
        ),
      ],
    );
  }
}


class OrderStatusCard1 extends StatelessWidget {
  const OrderStatusCard1(
      {super.key,
      required this.text,
      required this.productImage,
      required this.count});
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
          Container(
            height: 37,
            width: 37,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(9),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 155, 150, 150),
                  spreadRadius: 0.05,
                  offset: Offset(.05, 0.05),
                ),
              ],
            ),
            child: Center(
              child:text=="5 Gallon Bottle"?Image.asset(productImage):
              kIsWeb?Image.network("https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$productImage", width: 100, height: 100,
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
              ):Image.network(productImage,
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
          const SizedBox(
            width: 8,
          ),
          Text_Widget(
            text: text,
            color: black0000,
            fontSize: 13,
            fontweight: FontWeight.w400,
          ),
          const Spacer(),
          Text_Widget(
            color: black0000,
            text: count.toString(),
            fontSize: 15,
            fontweight: FontWeight.w600,
          ),
        ],
      ),
    );
  }
}
