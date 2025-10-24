import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/activityLogsProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/Customerdetails_Viewmore.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Widgets/ProductStatus_ViewMore.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Salesman/controllers/customerDetailScreenController.dart';

class ProductStatus_widget extends StatelessWidget {
  String custId;
   ProductStatus_widget({super.key,required this.custId});

  @override
  Widget build(BuildContext context) {
    print(custId);
    print("custIdcustId");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer2<CustomerCareWebMainProvider,ActivityLogsProvider>(
      builder: (context58,value,value10,child) {
        return Row(
          children: [
            Container(
              // height: height / 1.5,
              width: width / 1.95,
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [

                  const ProductStatus_ViewMore(),
                  // sizedBoxHT10,
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 50),
                    width: width / 2.15,
                    height: height / 1100,
                    color: greyEAED,
                  ),
                  InkWell(
                    onTap: () {
                      // value.fetchCustomerDetails(value.searchController.text);
                      value.fetchCustomerDetails(value10.selectedCustomerID,);
                      var customerData=value.customerDataList;

                    },
                      child: Customerdetails_Viewmore(CustID: value10.selectedCustomerID, )
                  ),

                  // Padding(
                  //   padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       Text_Widget(
                  //         text: "Coupon Status",
                  //         fontSize: font14,
                  //         fontweight: wt600,
                  //         color: black1111,
                  //       ),
                  //       Row(
                  //         mainAxisAlignment: MainAxisAlignment.center,
                  //         children: [
                  //           Text_Widget(
                  //             text: "View More",
                  //             fontSize: font11,
                  //             fontweight: wt500,
                  //             color: blue3F9D,
                  //           ),
                  //           const Icon(
                  //             Icons.arrow_forward_ios,
                  //             color: blue3F9D,
                  //             size: 11,
                  //           )
                  //         ],
                  //       )
                  //     ],
                  //   ),
                  // ),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.spaceAround,
                  //   children: [
                  //     Container(
                  //       height: height / 8,
                  //       width: width / 4.5,
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(18),
                  //         color: greyFAFA,
                  //       ),
                  //       child: Padding(
                  //         padding: const EdgeInsets.symmetric(horizontal: 20),
                  //         child: Row(
                  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //           children: [
                  //             Row(
                  //               children: [
                  //                 Image.asset(
                  //                   "assets/couponbottleWithbackground.png",
                  //                   scale: 6,
                  //                 ),
                  //                 sizedBoxWT10,
                  //                 Column(
                  //                   mainAxisAlignment: MainAxisAlignment.center,
                  //                   crossAxisAlignment: CrossAxisAlignment.start,
                  //                   children: [
                  //                     Text_Widget(
                  //                       text: "58 bottle",
                  //                       fontSize: font12,
                  //                       fontweight: wt600,
                  //                       color: blue5BCC,
                  //                     ),
                  //                     Text_Widget(
                  //                       text: "58 Coupons",
                  //                       fontSize: font9,
                  //                       fontweight: wt400,
                  //                       color: grey5454,
                  //                     ),
                  //                     Text_Widget(
                  //                       text: "360 AED",
                  //                       fontSize: font10,
                  //                       fontweight: wt500,
                  //                       color: greenC759,
                  //                     ),
                  //                   ],
                  //                 ),
                  //               ],
                  //             ),
                  //             Column(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               crossAxisAlignment: CrossAxisAlignment.end,
                  //               children: [
                  //                 Text_Widget(
                  //                   text: "85620021",
                  //                   fontSize: font10,
                  //                   fontweight: wt400,
                  //                   color: grey5454,
                  //                 ),
                  //                 Row(
                  //                   children: [
                  //                     const Icon(
                  //                       Icons.fire_truck_sharp,
                  //                       size: 15,
                  //                       color: grey5454,
                  //                     ),
                  //                     // sizedBoxWT3,
                  //                     Text_Widget(
                  //                       text: "Delivered by",
                  //                       fontSize: font8,
                  //                       fontweight: wt400,
                  //                       color: grey5454,
                  //                     ),
                  //                   ],
                  //                 ),
                  //                 Text_Widget(
                  //                   text: "06 July 24  ",
                  //                   fontSize: font10,
                  //                   fontweight: wt400,
                  //                   color: grey5454,
                  //                 ),
                  //               ],
                  //             )
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //     Container(
                  //       height: height / 8,
                  //       width: width / 4.5,
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(15),
                  //         color: greyFAFA,
                  //       ),
                  //       child: Padding(
                  //         padding: const EdgeInsets.symmetric(horizontal: 18),
                  //         child: Row(
                  //           mainAxisAlignment: MainAxisAlignment.spaceAround,
                  //           children: [
                  //             Column(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               children: [
                  //                 Row(
                  //                   children: [
                  //                     Image.asset(
                  //                       "assets/bottleFilled_Img.png",
                  //                       scale: 4.5,
                  //                     ),
                  //                     sizedBoxWT3,
                  //                     Text_Widget(
                  //                       text: "33",
                  //                       fontSize: font24,
                  //                       color: greenC759,
                  //                       fontweight: wt600,
                  //                     )
                  //                   ],
                  //                 ),
                  //                 Text_Widget(
                  //                   text: "Used",
                  //                   fontSize: font12,
                  //                   color: grey5454,
                  //                   fontweight: wt400,
                  //                 )
                  //               ],
                  //             ),
                  //             Container(
                  //               height: height / 15,
                  //               width: width / 785,
                  //               color: greyE9E9,
                  //             ),
                  //             Column(
                  //               mainAxisAlignment: MainAxisAlignment.center,
                  //               children: [
                  //                 Row(
                  //                   children: [
                  //                     Image.asset(
                  //                       "assets/bottleFilled_Img.png",
                  //                       scale: 4.5,
                  //                     ),
                  //                     sizedBoxWT3,
                  //                     Text_Widget(
                  //                       text: "25",
                  //                       fontSize: font24,
                  //                       color: greenC759,
                  //                       fontweight: wt600,
                  //                     )
                  //                   ],
                  //                 ),
                  //                 Text_Widget(
                  //                   text: "balance",
                  //                   fontSize: font12,
                  //                   color: red3B30,
                  //                   fontweight: wt400,
                  //                 )
                  //               ],
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  // sizedBoxHT20,
                  // Container(
                  //   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                  //   height: height / 16,
                  //   width: width / 2.15,
                  //   decoration: BoxDecoration(
                  //     color: whiteFFFF,
                  //     borderRadius: BorderRadius.circular(20),
                  //     border: Border.all(color: greyE9E9),
                  //     boxShadow: [
                  //       BoxShadow(
                  //         color: black0000.withOpacity(0.1),
                  //         spreadRadius: -5,
                  //         blurRadius: 8,
                  //         offset: const Offset(0, 2),
                  //       ),
                  //     ],
                  //   ),
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Text_Widget(
                  //         text: "Consumed 3 Coupons",
                  //         fontSize: font11,
                  //         fontweight: wt400,
                  //         color: redF575A,
                  //       ),
                  //       Text_Widget(
                  //         text: "25 March 2024",
                  //         fontSize: font9,
                  //         fontweight: wt400,
                  //         color: grey5454,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  // sizedBoxHT10,
                  // Container(
                  //   padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
                  //   height: height / 16,
                  //   width: width / 2.15,
                  //   decoration: BoxDecoration(
                  //     color: whiteFFFF,
                  //     borderRadius: BorderRadius.circular(20),
                  //     border: Border.all(color: greyE9E9),
                  //     boxShadow: [
                  //       BoxShadow(
                  //         color: black0000.withOpacity(0.1),
                  //         spreadRadius: -5,
                  //         blurRadius: 8,
                  //         offset: const Offset(0, 2),
                  //       ),
                  //     ],
                  //   ),
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Text_Widget(
                  //         text: "Consumed 3 Coupons",
                  //         fontSize: font11,
                  //         fontweight: wt400,
                  //         color: redF575A,
                  //       ),
                  //       Text_Widget(
                  //         text: "25 March 2024",
                  //         fontSize: font9,
                  //         fontweight: wt400,
                  //         color: grey5454,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  sizedBoxHT15,
                ],
              ),
            )
          ],
        );
      }
    );
  }
}
