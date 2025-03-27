import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';

class AddOtherProductDropDown extends StatelessWidget {
  const AddOtherProductDropDown({super.key});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<CustomerCareWebMainProvider>(builder: (context2, admin, child) {
      return Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              provider.isDropdownVisible
                  ? Container(
                      width: provider.isDropdownVisible ? width : 150,
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 18, bottom: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: "Select Product",
                                  fontSize: font14,
                                  color: blue3F9D,
                                  fontweight: wt600,
                                ),
                                IconButton(
                                  icon: Icon(
                                    Icons.close,
                                    color: Colors.black,
                                    size: 16,
                                  ),
                                  onPressed: provider.toggleDropdown,
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            _buildCategory(
                                "Coupons",
                                [
                                  '28 bottle + Cooler',
                                  '28 bottle',
                                  '58 bottle',
                                  '11 bottle'
                                  // "Buy 28 Bottle Cooler",
                                  // "Buy 58 Bottle",
                                  // "Buy 28 Bottle"
                                ],
                                width,
                                height,
                                context),
                            // _buildCouponCategory("Coupons", context),

                            sizedBoxHT10,
                            _buildCategory("Accessories",
                                admin.accessoryProductNames , width, height, context),
                            // _buildCategory("Accessories", admin.accessoriesNames, width, height, context),
                            sizedBoxHT10,
                            _buildCategory("Pet Bottles", admin.petBottleProductNames ,
                                width, height, context),
                          ],
                        ),
                      ),
                    )
                  : InkWell(
                      onTap: provider.toggleDropdown,
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: blueF3FF,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: "Add other product",
                              fontSize: font12,
                              fontweight: wt400,
                              color: blue3F9D,
                            ),
                            sizedBoxWT5,
                            Icon(
                              Icons.add,
                              color: blue3F9D,
                              size: 14,
                            ),
                            sizedBoxWT10,
                          ],
                        ),
                      ),
                    ),
            ],
          );
        },
      );
    });
  }
  Widget _buildCouponCategory(String title, BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, couponProvider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(
              text: title,
              fontSize: font12,
              color: black1111,
              fontweight: wt400,
            ),
            sizedBoxHT3,
            Wrap(
              spacing: 5,
              children: couponProvider.couponsList.map((coupon) {
                return InkWell(
                  onTap: () {
                    final adminProvider =
                    Provider.of<AdminProvider>(context, listen: false);

                    // Add product to order
                    Provider.of<CustomerCareWebMainProvider>(context, listen: false)
                        .addProductForCC(coupon.name, title, adminProvider);

                    // Close dropdown after selection
                    Provider.of<CustomerCareWebMainProvider>(context, listen: false)
                        .toggleDropdown();
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    margin: EdgeInsets.symmetric(vertical: 3),
                    height: 40,
                    width: 200,
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "${coupon.name} +",
                        fontSize: font12,
                        fontweight: wt400,
                        color: blue3F9D,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }


  Widget _buildCategory(String title, List<String> items, double width,
      double height, BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
        builder: (context, provider, child) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: title,
            fontSize: font12,
            color: black1111,
            fontweight: wt400,
          ),
          sizedBoxHT3,
          Wrap(
            spacing: 5,
            children: items.map((item) {
              return InkWell(
                onTap: () {
                  final adminProvider =
                      Provider.of<AdminProvider>(context, listen: false);

                  // Add product to order
                  provider.addProductForCC(item, title, adminProvider);

                  // Close dropdown after selection
                  provider.toggleDropdown();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  margin: EdgeInsets.symmetric(vertical: 3),
                  height: 40,
                  width: 200,
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "$item +",
                      fontSize: font12,
                      fontweight: wt400,
                      color: blue3F9D,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      );
    });
  }
}
// class AddOtherProductDropDown extends StatelessWidget {
//   const AddOtherProductDropDown({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Consumer<CustomerCareWebMainProvider>(builder: (context2, admin, child) {
//       return Consumer<CustomerCareWebMainProvider>(
//         builder: (context, provider, child) {
//           return Column(
//             children: [
//               provider.isDropdownVisible
//                   ? Container(
//                       width: provider.isDropdownVisible ? width : 150,
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.1),
//                             blurRadius: 4,
//                             offset: Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.only(left: 18, bottom: 18),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Text_Widget(
//                                   text: "Select Product",
//                                   fontSize: font14,
//                                   color: blue3F9D,
//                                   fontweight: wt600,
//                                 ),
//                                 IconButton(
//                                   icon: Icon(
//                                     Icons.close,
//                                     color: Colors.black,
//                                     size: 16,
//                                   ),
//                                   onPressed: provider.toggleDropdown,
//                                 ),
//                               ],
//                             ),
//                             sizedBoxHT10,
//                             // _buildCategory(
//                             //     "Coupons",
//                             //     [
//                             //       "Buy 28 Bottle Cooler",
//                             //       "Buy 58 Bottle",
//                             //       "Buy 28 Bottle"
//                             //     ],
//                             //     width,
//                             //     height,
//                             //     context),
//                             _buildCouponCategory("Coupons", context),
//
//                             sizedBoxHT10,
//                             _buildCategory("Accessories",
//                                 admin.accessoryProductNames , width, height, context),
//                             // _buildCategory("Accessories", admin.accessoriesNames, width, height, context),
//                             sizedBoxHT10,
//                             _buildCategory("Pet Bottles", admin.petBottleProductNames ,
//                                 width, height, context),
//                           ],
//                         ),
//                       ),
//                     )
//                   : InkWell(
//                       onTap: provider.toggleDropdown,
//                       child: Container(
//                         height: 40,
//                         decoration: BoxDecoration(
//                           color: blueF3FF,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text_Widget(
//                               text: "Add other product",
//                               fontSize: font12,
//                               fontweight: wt400,
//                               color: blue3F9D,
//                             ),
//                             sizedBoxWT5,
//                             Icon(
//                               Icons.add,
//                               color: blue3F9D,
//                               size: 14,
//                             ),
//                             sizedBoxWT10,
//                           ],
//                         ),
//                       ),
//                     ),
//             ],
//           );
//         },
//       );
//     });
//   }
//   Widget _buildCouponCategory(String title, BuildContext context) {
//     return Consumer<CustomerCareWebMainProvider>(
//       builder: (context, couponProvider, child) {
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text_Widget(
//               text: title,
//               fontSize: font12,
//               color: black1111,
//               fontweight: wt400,
//             ),
//             sizedBoxHT3,
//             Wrap(
//               spacing: 5,
//               children: couponProvider.coupons.map((coupon) {
//                 return InkWell(
//                   onTap: () {
//                     final adminProvider =
//                     Provider.of<AdminProvider>(context, listen: false);
//
//                     // Add product to order
//                     Provider.of<CustomerCareWebMainProvider>(context, listen: false)
//                         .addProductToOrder(coupon.name, title, adminProvider);
//
//                     // Close dropdown after selection
//                     Provider.of<CustomerCareWebMainProvider>(context, listen: false)
//                         .toggleDropdown();
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 5),
//                     margin: EdgeInsets.symmetric(vertical: 3),
//                     height: 40,
//                     width: 200,
//                     decoration: BoxDecoration(
//                       color: blueF3FF,
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Center(
//                       child: Text_Widget(
//                         text: "${coupon.name} +",
//                         fontSize: font12,
//                         fontweight: wt400,
//                         color: blue3F9D,
//                       ),
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//
//   Widget _buildCategory(String title, List<String> items, double width,
//       double height, BuildContext context) {
//     return Consumer<CustomerCareWebMainProvider>(
//         builder: (context, provider, child) {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text_Widget(
//             text: title,
//             fontSize: font12,
//             color: black1111,
//             fontweight: wt400,
//           ),
//           sizedBoxHT3,
//           Wrap(
//             spacing: 5,
//             children: items.map((item) {
//               return InkWell(
//                 onTap: () {
//                   final adminProvider =
//                       Provider.of<AdminProvider>(context, listen: false);
//
//                   // Add product to order
//                   provider.addProductToOrder(item, title, adminProvider);
//
//                   // Close dropdown after selection
//                   provider.toggleDropdown();
//                 },
//                 child: Container(
//                   padding: EdgeInsets.symmetric(horizontal: 5),
//                   margin: EdgeInsets.symmetric(vertical: 3),
//                   height: 40,
//                   width: 200,
//                   decoration: BoxDecoration(
//                     color: blueF3FF,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Center(
//                     child: Text_Widget(
//                       text: "$item +",
//                       fontSize: font12,
//                       fontweight: wt400,
//                       color: blue3F9D,
//                     ),
//                   ),
//                 ),
//               );
//             }).toList(),
//           ),
//         ],
//       );
//     });
//   }
// }
