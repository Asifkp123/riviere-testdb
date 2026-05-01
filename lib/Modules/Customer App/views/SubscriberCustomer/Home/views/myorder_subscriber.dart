import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Models/myOrdersModel.dart';
import '../../Profile/orderDetails_customerAppSub.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyOrderSubscriber extends StatelessWidget {
  const MyOrderSubscriber({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final sub = Provider.of<CustomerProvider>(context);
    final selectedTab = sub.selectedTab;
    return Scaffold(
      backgroundColor: whiteFFFF,

      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'My Orders',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Column(
                  children: [
                    Container(
                      height: 50,
                      width: width,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                                color: whiteF3F3,
                                blurRadius: 4,
                                spreadRadius: 1,
                                offset: Offset(0, 0))
                          ]),
                      child: Row(
                        children: [
                          Consumer<CustomerProvider>(
                            builder: (context,custPro,_) {
                              return Expanded(
                                child: TextField(
                                  controller: custPro.searchOrdersCt,
                                  focusNode: custPro.searchFocusNode,
                                  onChanged: (value) {
                                    if (value.isNotEmpty) {
                                      custPro.setSearchText(value);
                                      if (!custPro.searchFocusNode.hasFocus) {
                                        custPro.searchFocusNode.requestFocus();
                                      }
                                    } else {
                                      custPro.setSearchText('');
                                      custPro.searchFocusNode.unfocus();
                                    }
                                  },
                                  decoration: InputDecoration(
                                    hintText: "Search here",
                                    border: UnderlineInputBorder(borderSide: BorderSide.none),
                                    disabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                                    hintStyle: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                        fontSize: font14,
                                        fontWeight: wt400,
                                        color: grey9B9B,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 25),
                            child: Container(
                              height: 30,
                              width: 1,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                    colors: [
                                      whiteFFFF,
                                      grey9F9F.withOpacity(0.2),
                                      whiteFFFF,
                                    ],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.topCenter),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Container(
                                padding: EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: whiteFFFF,
                                    boxShadow: [
                                      BoxShadow(
                                          color: whiteF3F3,
                                          blurRadius: 4,
                                          spreadRadius: 1,
                                          offset: Offset(0, 0))
                                    ]),
                                child: Center(
                                    child: Image.asset(
                                  'assets/icons/search-02.png',
                                  width: 16,
                                ))),
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT15,
                    Consumer<CustomerProvider>(builder: (context, val, child) {
                      return HomeTab(
                        onCategorySelected: (category) {
                          val.setSearchText('');
                          val.setSelectedTab(category);
                          },
                      );
                    }),
                    SizedBox(
                      height: 5,
                    ),
                    Expanded(child: _getContentForSelectedCategory(selectedTab, context)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  final Function(String) onCategorySelected;
  const HomeTab({super.key, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Consumer<CustomerProvider>(
      builder: (context, provider, child) {
        String selectedCategory = provider.selectedTab;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: whiteFFFF,
          ),
          width: double.infinity,
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  onCategorySelected("All Orders");
                  provider.setSelectedTab("All Orders");
                  provider.setSelectedIndexTab(0);
                },
                child: Container(
                  width: width / 3,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: selectedCategory == "All Orders"
                          ? blue2C3F
                          : whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: selectedCategory == "All Orders"
                              ? Colors.transparent
                              : blue2C3F)),
                  child: Text(
                    "All Orders",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: selectedCategory == "All Orders"
                          ? whiteFFFF
                          : black1111,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  onCategorySelected("Coupons");
                  provider.setSelectedTab("Coupons");
                  provider.setSelectedIndexTab(1);
                },
                child: Container(
                  width: width / 3,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color:
                          selectedCategory == "Coupons" ? blue2C3F : whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: selectedCategory == "Coupons"
                              ? Colors.transparent
                              : blue2C3F)),
                  child: Text(
                    "Coupons",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color:
                          selectedCategory == "Coupons" ? whiteFFFF : black1111,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _getContentForSelectedCategory(String category, BuildContext context) {
  switch (category) {
    case "All Orders":
      return orderTab(context);
    case "Coupons":
      return coupenTab(context);
    default:
      return const Center(child: Text(""));
  }
}

// Widget orderTab(BuildContext context) {
//   var width = MediaQuery.of(context).size.width;
//   var height = MediaQuery.of(context).size.height;
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 10),
//     child: Consumer<CustomerProvider>(builder: (context, val, child) {
//       return Column(
//         mainAxisSize: MainAxisSize.max,
//         children: [
//           // Consumer<CustomerProvider>(
//           //   builder: (context,custPro,_) {
//           //     return ListView.builder(
//           //         itemCount: custPro.myOrdersModelList.length,
//           //         shrinkWrap: true,
//           //         physics: const NeverScrollableScrollPhysics(),
//           //         itemBuilder: (BuildContext context, int index) {
//           //           return InkWell(
//           //             onTap: () {
//           //               ///navigate to the order details
//           //               // callNext(orderDetails_customerAppSub(), context);
//           //             },
//           //             child: Container(
//           //                 padding: const EdgeInsets.symmetric(
//           //                     vertical: 10, horizontal: 10),
//           //                 margin: const EdgeInsets.symmetric(vertical: 5),
//           //                 width: width / 1.1,
//           //                 decoration: BoxDecoration(
//           //                   borderRadius: BorderRadius.circular(20),
//           //                   color: whiteFFFF,
//           //                   boxShadow: [
//           //                     BoxShadow(
//           //                       color: Color(
//           //                           0x0F000000), // Equivalent to #0000000F (6% opacity black)
//           //                       blurRadius:
//           //                           10.0, // Matches the 10px blur radius in CSS
//           //                       spreadRadius:
//           //                           0.2, // Matches the 0.2px spread radius in CSS
//           //                       offset: Offset(0,
//           //                           0), // Matches the x (0px) and y (0px) offsets
//           //                     ),
//           //                   ],
//           //                 ),
//           //                 child: Row(
//           //                   children: [
//           //                     Container(
//           //                       height: 66,
//           //                       width: 66,
//           //                       padding: const EdgeInsets.all(6),
//           //                       decoration: BoxDecoration(
//           //                         color: whiteFFFF,
//           //                       ),
//           //                       child: Image.asset("assets/bottle_Img.png"),
//           //                     ),
//           //                     sizedBoxWT10,
//           //                     Column(
//           //                       crossAxisAlignment: CrossAxisAlignment.start,
//           //                       children: [
//           //                         Text_Widget(
//           //                           text: "Five Gallon Bottles",
//           //                           fontSize: 16,
//           //                           fontweight: FontWeight.w400,
//           //                           color: black1111,
//           //                         ),
//           //                         sizedBoxHT5,
//           //                         Text_Widget(
//           //                           text: "Delivery on July 01",
//           //                           fontSize: 12,
//           //                           fontweight: FontWeight.w400,
//           //                           color: grey9B9B,
//           //                         ),
//           //                       ],
//           //                     ),
//           //                   ],
//           //                 )),
//           //           );
//           //         });
//           //   }
//           // ),
//           Consumer<CustomerProvider>(
//             builder: (context, custPro, _) {
//               if (custPro.isLoadingMyOrders) {
//                 return const Center(child: CircularProgressIndicator());
//               }
//
//               if (custPro.myOrdersModelList.isEmpty) {
//                 return const Center(child: Text("No Orders Found"));
//               }
//
//               return ListView.builder(
//                 itemCount: custPro.myOrdersModelList.length,
//                 shrinkWrap: true,
//                 // physics: const ScrollPhysics(),
//                 itemBuilder: (context, index) {
//                   final order = custPro.myOrdersModelList[index];
//                   final products = order.orderedProducts.values.toList();
//
//                   return InkWell(
//                     onTap: () {
//                       /// Navigate to Order Details
//                     },
//                     child: Container(
//                       margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: const [
//                           BoxShadow(
//                             color: Color(0x0F000000),
//                             blurRadius: 10,
//                             spreadRadius: 0.2,
//                           ),
//                         ],
//                       ),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//
//                           /// 🔴 IMAGE + BADGE
//                           Stack(
//                             children: [
//                               Container(
//                                 height: 66,
//                                 width: 66,
//                                 padding: const EdgeInsets.all(6),
//                                 decoration: BoxDecoration(
//                                   color: whiteFFFF,
//                                   borderRadius: BorderRadius.circular(14),
//                                 ),
//                                 child: Image.asset("assets/bottle_Img.png"),
//                               ),
//
//                               if (products.length > 1)
//                                 Positioned(
//                                   top: 0,
//                                   right: 0,
//                                   child: Container(
//                                     padding: const EdgeInsets.all(6),
//                                     decoration: const BoxDecoration(
//                                       color: Colors.red,
//                                       shape: BoxShape.circle,
//                                     ),
//                                     child: Text(
//                                       "${products.length - 1}+",
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 10,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                             ],
//                           ),
//
//                           const SizedBox(width: 12),
//
//                           /// 🔹 ORDER DETAILS
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//
//                                 /// Product Name
//                                 Text_Widget(
//                                   text: products.isNotEmpty
//                                       ? products.first.name
//                                       : "No Product",
//                                   fontSize: 16,
//                                   fontweight: FontWeight.w500,
//                                   color: black1111,
//                                 ),
//
//                                 const SizedBox(height: 4),
//
//                                 /// Quantity
//                                 Text_Widget(
//                                   text: products.isNotEmpty
//                                       ? "Qty: ${products.first.quantity}"
//                                       : "",
//                                   fontSize: 12,
//                                   fontweight: FontWeight.w400,
//                                   color: grey9B9B,
//                                 ),
//
//                                 /// More Items
//                                 if (products.length > 1)
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 4),
//                                     child: Text_Widget(
//                                       text: "+ ${products.length - 1} more item(s)",
//                                       fontSize: 12,
//                                       fontweight: FontWeight.w400,
//                                       color: Colors.red,
//                                     ),
//                                   ),
//
//                                 const SizedBox(height: 6),
//
//                                 /// Delivery Date
//                                 Text_Widget(
//                                   text:
//                                   "Delivery on ${DateFormat("MMM dd").format(order.addedDate!)}",
//                                   fontSize: 12,
//                                   fontweight: FontWeight.w400,
//                                   color: grey9B9B,
//                                 ),
//                               ],
//                             ),
//                           ),
//
//                           /// ➡️ ARROW
//                           const Icon(
//                             Icons.arrow_forward_ios,
//                             size: 14,
//                             color: Colors.grey,
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               );
//             },
//           ),
//
//         ],
//       );
//     }),
//   );
// }

Widget orderTab(BuildContext context) {
  return Consumer<CustomerProvider>(
    builder: (context, custPro, _) {

      if (custPro.isLoadingMyOrders) {
        return const Center(child: CircularProgressIndicator());
      }

      if (custPro.filteredOrders.isEmpty) {
        return const Center(child: Text("No Orders Found"));
      }

      return ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: custPro.filteredOrders.length,
        itemBuilder: (context, index) {
          final order = custPro.filteredOrders[index];
          final products = order.orderedProducts.values.toList();

          return InkWell(
            onTap: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              String? customerId = prefs.getString('customerId');
              print(order.phoneOrderId);
              print('order.phoneOrderId');
              await custPro.fetchBillsByPhoneOrderId(order.phoneOrderId);
              custPro.getCustomerDetails(customerId!).then((
                  customerDetailsModel) async {
                callNext(orderDetails_customerAppSub(orderedProducts: products, orderStatus: order.orderStatus,
                  billId: order.billId, customerData: customerDetailsModel!, billedProducts: custPro.phoneOrderedBill!.products,), context);
                // callNext(ComplaintRegistrationScreen(customerData: customerDetailsModel!,),context);
                // showRegisterComplaintCustomerDialog(context,customerDetailsModel!);
              });
              },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0F000000),
                    blurRadius: 10,
                    spreadRadius: 0.2,
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Stack(
                    children: [
                      Container(
                        height: 66,
                        width: 66,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: products.isNotEmpty && products.first.image.isNotEmpty
                            ? Image.network(
                          products.first.image,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Image.asset("assets/bottle_Img.png");
                          },
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(
                              child: SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            );
                          },
                        )
                            : Image.asset("assets/bottle_Img.png"),
                      ),

                      if (products.length > 1)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              "${products.length - 1}+",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(width: 12),

                  /// DETAILS
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: products.isNotEmpty
                              ? products.first.name
                              : "No Product",
                          fontSize: 16,
                          fontweight: FontWeight.w500,
                          color: black1111,
                        ),

                        const SizedBox(height: 4),

                        Text_Widget(
                          text: products.isNotEmpty
                              ? "Qty: ${products.first.quantity}"
                              : "",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: grey9B9B,
                        ),

                        if (products.length > 1)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text_Widget(
                              text: "+ ${products.length - 1} more item(s)",
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: Colors.red,
                            ),
                          ),

                        const SizedBox(height: 6),

                        Text_Widget(
                          text:
                          getOrderDateText(order),
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: Colors.grey,
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget coupenTab(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Consumer<CustomerProvider>(builder: (context, val, child) {
       if (val.filteredOrders.isEmpty) {
        return const Center(child: Text("No Coupons Found"));
      }

      return ListView.builder(
         shrinkWrap: true,
         physics: const ScrollPhysics(),
         itemCount: val.filteredOrders
             .expand((o) => o.orderedProducts.values)
             .where((p) => p.category.toLowerCase() == "coupons")
             .length,
         itemBuilder: (context, index) {
           final couponProducts = val.filteredOrders
               .expand((o) => o.orderedProducts.values)
               .where((p) => p.category.toLowerCase() == "coupons")
               .toList();

           final couponProduct = couponProducts[index];

           return InkWell(
             child: _CouponItem(
               couponProduct: couponProduct,
             ),
           );
         },
       );

    }),
  );
}

class _CouponItem extends StatelessWidget {
  final OrderedProductModel couponProduct;

  const _CouponItem({required this.couponProduct});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: whiteFFFF,
          boxShadow: const [
            BoxShadow(
              color: Color(0x0F000000),
              blurRadius: 10,
              spreadRadius: 0.2,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              height: 66,
              width: 66,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: greyF4F5,
              ),
              child: Image.asset(
                "assets/icons/coupon-59 1.png",
                scale: 4,
              ),
            ),
            sizedBoxWT10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: context.width/1.9,
                  child: Text_Widget(
                    text: couponProduct.name,
                    fontSize: 16,
                    fontweight: FontWeight.w400,
                    color: black1111,
                    textOverflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

String getOrderDateText(OrderModel order) {
  DateTime? date;
  String label;

  if (order.orderStatus == "COMPLETED") {
    date = order.completedDate;
    label = "Delivery on";
  } else if (order.orderStatus == "CANCELLED") {
    date = order.cancelledDate;
    label = "Cancelled on";
  } else if (order.orderStatus == "Rescheduled") {
    date = order.rescheduledDate;
    label = "Rescheduled on";
  } else {
    date = order.addedDate;
    label = "Ordered on";
  }

  if (date == null) {
    return label;
  }

  return "$label ${DateFormat("MMM dd").format(date)}";
}
