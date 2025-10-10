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

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../controllers/saleReportScreenController.dart';

class ProductWiseSaleScreen extends StatelessWidget {
  String userId,routeId;
   ProductWiseSaleScreen({super.key,required this.userId,required this.routeId,});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Product wise sales ",
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer2<SaleReportScreenProvider,SalesManProvider>(
                    builder: (context23,salesReportPro,salesManPro,child) {
                      return InkWell(
                        onTap: () {
                          salesManPro.selectDateDialogue(
                            context: context,
                            lastDate: DateTime.now(),
                            firstDate: DateTime(2015),
                            initialDate:DateTime.now() ,
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) async {
                              DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              DateTime endDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                              salesReportPro.fetchProductCounts(userId: userId, startDate: firstDate, endDate: endDate, routeId: routeId);
                            },
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10,horizontal:10),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(salesManPro.dateController.text.isEmpty?DateFormat('E,dd MMM').format(DateTime.now()):salesManPro.dateController.text),
                              const Icon(
                                Icons.calendar_month,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                ),

                Consumer<SaleReportScreenProvider>(
                  builder: (context57,salesReportPro,child) {
                    return !salesReportPro.productReportIsLoading?
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sizedBoxHT10,
                        Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Text_Widget(
                              text: 'Five Gallon Bottle',
                              fontSize: font13,
                              fontweight: wt600,
                              color: black1111,
                            )),
                        sizedBoxHT10,
                        Consumer<SaleReportScreenProvider>(
                            builder: (context23,salesReportPro,child) {
                              return OrderStatusCard1(
                                  text: "5 Gallon Bottle",
                                  productImage: 'assets/bottle_Img.png',
                                  count: salesReportPro.fiveGallonBottleCount.toInt()
                              );
                            }
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10.0,top: 10),
                          child: Text(
                            "Pet Bottles",
                            style: TextStyle(
                                fontWeight: wt600, fontSize: font13, color: black1111),
                          ),
                        ),
                        sizedBoxHT5,
                        Consumer<SaleReportScreenProvider>(
                            builder: (context23,salesReportPro,child) {
                              return ListView.builder(
                                shrinkWrap: true,
                                itemCount: salesReportPro.productReportPetBottles.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context56, index) {
                                  var items=salesReportPro.productReportPetBottles[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 5.0),
                                    child: OrderStatusCard1(
                                        text:items.productName,
                                        productImage:items.imageUrl,
                                        count: items.count),
                                  );
                                },
                              );
                            }
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10.0,top: 10),
                          child: Text(
                            "Accessories",
                            style: TextStyle(
                                fontWeight: wt600, fontSize: font13, color: black1111),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Consumer<SaleReportScreenProvider>(
                            builder: (context23,salesReportPro,child) {
                              return ListView.builder(
                                shrinkWrap: true,
                                itemCount:salesReportPro.productReportAccessories.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context81, index) {
                                  var items=salesReportPro.productReportAccessories[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 5.0),
                                    child: OrderStatusCard1(
                                        text:items.productName,
                                        productImage:items.imageUrl,
                                        count: items.count),
                                  );
                                },
                              );
                            }
                        ),

                        Padding(
                          padding: const EdgeInsets.only(left: 10.0,top: 10),
                          child: Text(
                            "Others",
                            style: TextStyle(
                                fontWeight: wt600, fontSize: font13, color: black1111),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Consumer<SaleReportScreenProvider>(
                            builder: (context23,salesReportPro,child) {
                              return ListView.builder(
                                shrinkWrap: true,
                                itemCount:salesReportPro.productReportOthers.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context81, index) {
                                  var items=salesReportPro.productReportOthers[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 5.0),
                                    child: OrderStatusCard1(
                                        text:items.productName,
                                        productImage:items.imageUrl,
                                        count: items.count),
                                  );
                                },
                              );
                            }
                        ),
                        const SizedBox(height: 5),
                        Text_Widget(
                          text: 'Coupons',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                        const SizedBox(
                          height: 13,
                        ),
                        Consumer2<SalesManProvider,SaleReportScreenProvider>(
                          builder: (context, provider,salesReportPro, child) {
                            return ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: provider.couponsDataList.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                final coupon = provider.couponsDataList[index];
                                final soldQuantity = salesReportPro.getCouponSoldQuantity(coupon.couponId);
                                return Container(
                                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                  margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
                                  width: width / 1.1,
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
                                        child: Image.network(coupon.couponImage,scale: 3,),
                                      ),
                                      Text_Widget(
                                        text: coupon.couponName,
                                        fontSize: font14,
                                        textOverflow: TextOverflow.ellipsis,
                                      ),
                                      const Spacer(),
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
                        sizedBoxHT25,
                      ],
                    ):Center(child: Image.asset('assets/loading.gif', scale: 4.5,))  ;
                  }
                ),

              ],
            ),
          ),
        ),
      ),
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
              child:text=="5 Gallon Bottle"?Image.asset(productImage):Image.network(productImage),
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
