import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Constants/my_functions.dart' as CupertinoIcons;
import '../../../../../../../../constants/my_functions.dart';
import '../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../Login Screen/registrationScreen.dart';
import '../../../BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';
import '../bestOfferScreen.dart';
import 'Widget/CouponList Widget.dart';
import 'package:provider/provider.dart';




class CouponPageGuestApp extends StatelessWidget {
  String from;
  List<String> downNmae = [
    "item",
    "item",
    "item",
    "item",
  ];
  CouponPageGuestApp({super.key,required this.from});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    final isWeb=width>600;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: Colors.white,
              leading: from == 'home'
                  ? const SizedBox()
                  : IconButton(
                onPressed: () => back(context),
                icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
              ),
              titleSpacing: 0,
              title: Text(
                // 'Coupons',
                'Coupons',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 19,
                ),
              ),
            ),
            Expanded(
              child: Consumer<CustomerProvider>(
                  builder: (context1, custPro, _) {
                    final allCoupons = [
                      ...custPro.couponsDataList,
                      ...custPro.specialCouponsList.where((sc) => !custPro.couponsDataList.any((c) => c.couponId == sc.couponId)),
                    ];

                    // bool isLoading = custPro.productPetBottlesAndAccessoriesLoader || custPro.couponListLoader;
                    bool isLoading = custPro.couponListLoader;
                    // bool isEmpty = allCoupons.isEmpty && custPro.productPetBottlesAndAccessoriesList.isEmpty;
                    bool isEmpty = allCoupons.isEmpty;

                return isLoading
                    ? const Center(
                        child: SizedBox(
                            width: 35,
                            height: 35,
                            child: CircularProgressIndicator()))
                    : isEmpty
                        ? const Center(
                            child: Padding(
                            padding: EdgeInsets.only(top: 10.0),
                            child: Text("No Products Available"),
                          ))
                        : CustomScrollView(
                            slivers: [
                              // Coupons Section
                              if (allCoupons.isNotEmpty)
                                SliverPadding(
                                  padding: const EdgeInsets.all(12),
                                  sliver: SliverGrid(
                                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      mainAxisSpacing: 16,
                                      crossAxisSpacing: 16,
                                      childAspectRatio: 0.65,
                                    ),
                                    delegate: SliverChildBuilderDelegate(
                                      (context, index) {
                                        final item = allCoupons[index];
                                        double saveAmount = (item.couponPrice - item.couponOfferPrice).toDouble();
                                        if (saveAmount < 0) saveAmount = 0;
                                        final isInCart = custPro.cartProductIds.contains(item.couponId);

                                        return InkWell(
                                          onTap: () {
                                            if (custPro.similarCouponLoader) return;
                                            custPro.fetchSimilarCoupons(item.couponId);
                                            callNext(BestOfferScreenForCoupons(couponData: item), context);
                                          },
                                          highlightColor: Colors.transparent,
                                          splashColor: Colors.transparent,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF1F9FF),
                                              borderRadius: BorderRadius.circular(15),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black.withOpacity(0.04),
                                                  blurRadius: 10,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ],
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                // Image section with cart icon
                                                Expanded(
                                                  flex: 4,
                                                  child: Stack(
                                                    children: [
                                                      CachedNetworkImage(
                                                        imageUrl: item.couponImage,
                                                        imageBuilder: (context, imageProvider) => Container(
                                                          width: double.infinity,
                                                          decoration: BoxDecoration(
                                                            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                                            image: DecorationImage(
                                                              image: imageProvider,
                                                              fit: BoxFit.fitHeight,
                                                            ),
                                                          ),
                                                        ),
                                                        placeholder: (context, url) => Shimmer.fromColors(
                                                          baseColor: Colors.grey.shade300,
                                                          highlightColor: Colors.grey.shade100,
                                                          child: Container(
                                                            width: double.infinity,
                                                            decoration: const BoxDecoration(
                                                              color: Colors.white,
                                                              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                                                            ),
                                                          ),
                                                        ),
                                                        errorWidget: (context, url, error) => const Center(
                                                          child: Icon(Icons.error, color: Colors.grey),
                                                        ),
                                                      ),
                                                      Positioned(
                                                        bottom: 10,
                                                        left: 10,
                                                        child: Container(
                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: Colors.white.withOpacity(0.9),
                                                            borderRadius: BorderRadius.circular(12),
                                                          ),
                                                          child: Text(
                                                            "USE COUPON",
                                                            style: GoogleFonts.poppins(
                                                              fontSize: 8,
                                                              fontWeight: FontWeight.w600,
                                                              color: const Color(0xFF2C59A4),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      // Add to Cart icon (top-right)
                                                      Positioned(
                                                        top: 8,
                                                        right: 8,
                                                        child: GestureDetector(
                                                          onTap: () async {
                                                            if (custPro.addToCartLoader) return;
                                                            final added = await custPro.addToCart(
                                                              context: context,
                                                              productId: item.couponId,
                                                              productName: item.couponName,
                                                              productImage: item.couponImage,
                                                              price: item.couponPrice,
                                                              offerPrice: item.couponPrice,
                                                              offerPercentage: 0,
                                                              productCategory: "coupons",
                                                            );
                                                            if (added && context.mounted) {
                                                              showDialog(
                                                                context: context,
                                                                barrierDismissible: false,
                                                                builder: (_) {
                                                                  return Center(
                                                                    child: Image.asset("assets/gif/cartLoading.gif"),
                                                                  );
                                                                },
                                                              );
                                                              await Future.delayed(const Duration(seconds: 3));
                                                              if (context.mounted) Navigator.of(context).pop();
                                                            }
                                                          },
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              shape: BoxShape.circle,
                                                              color: Colors.white,
                                                              boxShadow: [
                                                                BoxShadow(
                                                                  color: Colors.black.withOpacity(0.10),
                                                                  spreadRadius: 2,
                                                                  blurRadius: 5,
                                                                  offset: const Offset(2, 2),
                                                                ),
                                                              ],
                                                            ),
                                                            child: CircleAvatar(
                                                              radius: width / 19.45,
                                                              backgroundColor: Colors.transparent,
                                                              child: isInCart
                                                                  ? Image.asset(
                                                                      "assets/cartImageGreen.png",
                                                                      fit: BoxFit.contain,
                                                                      height: width / 16,
                                                                    )
                                                                  : Icon(
                                                                      Icons.shopping_cart_outlined,
                                                                      color: Colors.black,
                                                                      size: width / 18.45,
                                                                    ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                // Product info
                                                Expanded(
                                                  flex: 4,
                                                  child: Padding(
                                                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      mainAxisAlignment: MainAxisAlignment.center,
                                                      children: [
                                                        Text(
                                                          item.couponName,
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.w700,
                                                            color: Colors.black,
                                                          ),
                                                          maxLines: 1,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                        Text(
                                                          item.description,
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.w500,
                                                            color: Colors.black,
                                                          ),
                                                          maxLines: 1,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                        const SizedBox(height: 6),
                                                        Row(
                                                          children: [
                                                            Image.asset(
                                                              "assets/CustomerApp/dirhamIcon.png",
                                                              width: 14,
                                                              height: 14,
                                                              color: const Color(0xFF2C59A4),
                                                            ),
                                                            const SizedBox(width: 4),
                                                            Text(
                                                              item.couponPrice.toStringAsFixed(2),
                                                              style: GoogleFonts.poppins(
                                                                fontSize: 15,
                                                                fontWeight: FontWeight.w800,
                                                                color: const Color(0xFF2C59A4),
                                                              ),
                                                            ),
                                                            if((item.couponPrice - item.couponOfferPrice) < item.couponPrice) ...[
                                                              const SizedBox(width: 8),
                                                              const Text(
                                                                "Save",
                                                                style: TextStyle(
                                                                  fontSize: 10,
                                                                  color: Colors.grey,
                                                                ),
                                                              ),
                                                              const SizedBox(width: 2),
                                                              Image.asset(
                                                                "assets/CustomerApp/dirhamIcon.png",
                                                                width: 10,
                                                                height: 10,
                                                                color: Colors.grey,
                                                              ),
                                                              const SizedBox(width: 1),
                                                              Text(
                                                                saveAmount.toStringAsFixed(2),
                                                                style: GoogleFonts.poppins(
                                                                  fontSize: 10,
                                                                  fontWeight: FontWeight.w500,
                                                                  color: Colors.grey,
                                                                ),
                                                              ),
                                                            ],
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                // Buy Now button
                                                Padding(
                                                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
                                                  child: SizedBox(
                                                    width: double.infinity,
                                                    child: Consumer<CustomerProvider>(
                                                      builder: (context, buyPro, _) {
                                                        return OutlinedButton(
                                                          onPressed: () async {
                                                            if (buyPro.isEnquiryLoading) return;
                                                            SharedPreferences prefs = await SharedPreferences.getInstance();
                                                            String? custId = prefs.getString("customerId");
                                                            String? registerType = prefs.getString("registerType");
                                                            if (custId == null || custId.isEmpty) {
                                                              buyPro.getAllRegions();
                                                              callNext(RegistrationscreenForCA(), context);
                                                            } else {
                                                              if (registerType == "TRUE") {
                                                                buyPro.addEnquiry(
                                                                  context,
                                                                  fromWhere: 'coupons',
                                                                  productName: item.couponName,
                                                                  offerPrice: double.parse(item.couponPrice.toString()),
                                                                  productCategory: "coupons",
                                                                  productId: item.couponId,
                                                                  productPrice: double.parse(item.couponPrice.toString()),
                                                                  productImage: item.couponImage,
                                                                );
                                                              } else {
                                                                buyPro.addCustomerPhoneOrder(
                                                                  context,
                                                                  productPrice: item.couponPrice,
                                                                  productId: item.couponId,
                                                                  productCategory: 'coupons',
                                                                  offerPrice: item.couponPrice,
                                                                  productName: item.couponName,
                                                                  fromWhere: 'coupons',
                                                                  productImage: item.couponImage,
                                                                );
                                                              }
                                                            }
                                                          },
                                                          style: OutlinedButton.styleFrom(
                                                            backgroundColor: Colors.white,
                                                            side: BorderSide(color: Colors.grey.withOpacity(0.20)),
                                                            shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius.circular(28),
                                                            ),
                                                          ),
                                                          child: buyPro.isCouponLoading(item.couponId)
                                                              ? const SizedBox(
                                                                  height: 20,
                                                                  width: 20,
                                                                  child: CircularProgressIndicator(
                                                                    strokeWidth: 2,
                                                                    color: blue3F9D,
                                                                  ),
                                                                )
                                                              : Text(
                                                                  "Buy Now",
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize: width / 30.45,
                                                                    fontWeight: wt600,
                                                                    color: blue3F9D,
                                                                  ),
                                                                ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                      childCount: allCoupons.length,
                                    ),
                                  ),
                                ),

                              // Products Section
                              // if (custPro.productPetBottlesAndAccessoriesList.isNotEmpty)
                              //   SliverPadding(
                              //     padding: const EdgeInsets.all(12),
                              //     sliver: SliverGrid(
                              //       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              //         crossAxisCount: 2,
                              //         mainAxisSpacing: 8,
                              //         crossAxisSpacing: 8,
                              //         mainAxisExtent: 310,
                              //       ),
                              //       delegate: SliverChildBuilderDelegate(
                              //         (context12, index) {
                              //           final item = custPro.productPetBottlesAndAccessoriesList[index];
                              //           final isInCart = custPro.cartProductIds.contains(item.productId);
                              //           return Container(
                              //             margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 3),
                              //             decoration: BoxDecoration(
                              //               color: Colors.white,
                              //               borderRadius: BorderRadius.circular(12),
                              //               boxShadow: [
                              //                 BoxShadow(
                              //                   color: Colors.grey.withOpacity(0.1),
                              //                   spreadRadius: 1,
                              //                   blurRadius: 4,
                              //                   offset: const Offset(0, 2),
                              //                 ),
                              //               ],
                              //             ),
                              //             child: Column(
                              //               crossAxisAlignment: CrossAxisAlignment.start,
                              //               children: [
                              //                 // Image section
                              //                 Container(
                              //                   height: isWeb?130:140,
                              //                   decoration: BoxDecoration(
                              //                     color: Colors.white,
                              //                     image: DecorationImage(
                              //                       image: NetworkImage(item.productImage),
                              //                       fit: BoxFit.contain,
                              //                     ),
                              //                     borderRadius: const BorderRadius.only(
                              //                       topLeft: Radius.circular(12),
                              //                       topRight: Radius.circular(12),
                              //                     ),
                              //                   ),
                              //                   child: Align(
                              //                     alignment: Alignment.topRight,
                              //                     child: Padding(
                              //                       padding: const EdgeInsets.all(8.0),
                              //                       child: GestureDetector(
                              //                         onTap: () async {
                              //                           if (custPro.addToCartLoader) return;
                              //                           final added = await custPro.addToCart(
                              //                             context: context,
                              //                             productId: item.productId,
                              //                             productName: item.productName,
                              //                             productImage: item.productImage,
                              //                             price: item.price,
                              //                             offerPrice: item.offerPrice,
                              //                             offerPercentage: item.offerPercentage,
                              //                             productCategory: item.productCategory,
                              //                             productPrice: item.productPrice,
                              //                           );
                              //                           if (added && context.mounted) {
                              //                             showDialog(
                              //                               context: context,
                              //                               barrierDismissible: false,
                              //                               builder: (_) {
                              //                                 return Center(
                              //                                   child: Image.asset("assets/gif/cartLoading.gif"),
                              //                                 );
                              //                               },
                              //                             );
                              //                             await Future.delayed(const Duration(seconds: 3));
                              //                             if (context.mounted) Navigator.of(context).pop();
                              //                           }
                              //                         },
                              //                         child: Container(
                              //                           decoration: BoxDecoration(
                              //                             shape: BoxShape.circle,
                              //                             color: Colors.white,
                              //                             boxShadow: [
                              //                               BoxShadow(
                              //                                 color: Colors.black.withOpacity(0.10),
                              //                                 spreadRadius: 2,
                              //                                 blurRadius: 5,
                              //                                 offset: const Offset(2, 2),
                              //                               ),
                              //                             ],
                              //                           ),
                              //                           child: CircleAvatar(
                              //                             radius: width / 19.45,
                              //                             backgroundColor: Colors.transparent,
                              //                             child: isInCart
                              //                                 ? Image.asset(
                              //                                     "assets/cartImageGreen.png",
                              //                                     fit: BoxFit.contain,
                              //                                     height: width / 16,
                              //                                   )
                              //                                 : Icon(
                              //                                     Icons.shopping_cart_outlined,
                              //                                     color: Colors.black,
                              //                                     size: width / 18.45,
                              //                                   ),
                              //                           ),
                              //                         ),
                              //                       ),
                              //                     ),
                              //                   ),
                              //                 ),
                              //                 Padding(
                              //                   padding: const EdgeInsets.all(8.0),
                              //                   child: Column(
                              //                     crossAxisAlignment: CrossAxisAlignment.start,
                              //                     children: [
                              //                       Text(
                              //                         item.productName,
                              //                         style: GoogleFonts.poppins(
                              //                           fontSize: 14,
                              //                           fontWeight: FontWeight.w400,
                              //                         ),
                              //                         maxLines: 1,
                              //                         overflow: TextOverflow.ellipsis,
                              //                       ),
                              //                       const SizedBox(height: 4),
                              //                       Text(
                              //                         item.productDescription,
                              //                         style: GoogleFonts.inter(
                              //                           fontSize: width / 34.34,
                              //                           fontWeight: wt400,
                              //                           color: Colors.grey,
                              //                         ),
                              //                         maxLines: 1,
                              //                         overflow: TextOverflow.ellipsis,
                              //                       ),
                              //                       const SizedBox(height: 4),
                              //                       Row(
                              //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              //                         children: [
                              //                           Text(
                              //                             "${item.offerPrice.toString()} AED",
                              //                             style: GoogleFonts.inter(
                              //                               fontSize: 13,
                              //                               fontWeight: FontWeight.w500,
                              //                               color: Colors.black,
                              //                             ),
                              //                           ),
                              //                           Text(
                              //                             "${item.price.toString()} AED",
                              //                             style: GoogleFonts.inter(
                              //                               fontSize: width / 38,
                              //                               fontWeight: wt400,
                              //                               color: Colors.grey,
                              //                               decoration: TextDecoration.lineThrough,
                              //                             ),
                              //                           ),
                              //                           Flexible(
                              //                             child: Text(
                              //                               "#${item.offerPercentage}% off",
                              //                               style: GoogleFonts.poppins(
                              //                                 fontSize: 9,
                              //                                 fontWeight: wt600,
                              //                                 color: Colors.red,
                              //                               ),
                              //                               overflow: TextOverflow.ellipsis,
                              //                             ),
                              //                           ),
                              //                         ]),
                              //                       const SizedBox(height: 8),
                              //                       SizedBox(
                              //                         width: double.infinity,
                              //                         child: OutlinedButton(
                              //                           onPressed: () async {
                              //                             if (item.productCategory == "Pet Bottles") {
                              //                               custPro.fetchSimilarPetBottles(item.productId);
                              //                               callNext(
                              //                                   BestOfferScreenForPetBottles(
                              //                                     petBottleData: item,
                              //                                   ),
                              //                                   context);
                              //                             } else {
                              //                               custPro.fetchSimilarAccessories(item.productId);
                              //                               callNext(
                              //                                   BestOfferScreenForAccessories(
                              //                                     accessoryData: item,
                              //                                   ),
                              //                                   context);
                              //                             }
                              //                           },
                              //                           style: OutlinedButton.styleFrom(
                              //                             backgroundColor: Colors.white,
                              //                             side: BorderSide(color: Colors.grey.withOpacity(0.20)),
                              //                             shape: RoundedRectangleBorder(
                              //                               borderRadius: BorderRadius.circular(28),
                              //                             )),
                              //                           child: custPro.isCouponLoading(item.productId)
                              //                               ? const SizedBox(
                              //                                   height: 20,
                              //                                   width: 20,
                              //                                   child: CircularProgressIndicator(
                              //                                       strokeWidth: 2, color: blue3F9D))
                              //                               : Text(
                              //                                   "Buy Now",
                              //                                   style: GoogleFonts.poppins(
                              //                                     fontSize: width / 30.45,
                              //                                     fontWeight: wt600,
                              //                                     color: blue3F9D,
                              //                                   ),
                              //                                 ),
                              //                         ),
                              //                       ),
                              //                     ],
                              //                   ),
                              //                 ),
                              //               ],
                              //             ),
                              //           );
                              //         },
                              //         childCount: custPro.productPetBottlesAndAccessoriesList.length,
                              //       ),
                              //     ),
                              //   ),
                            ],
                          );
                  }),
            ),

          ],
        ),
      ),
    );
  }
}

class CouponAndProductsPageGuestApp extends StatelessWidget {
  String from;
  List<String> downNmae = [
    "item",
    "item",
    "item",
    "item",
  ];
  CouponAndProductsPageGuestApp({super.key,required this.from});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    final isWeb=width>600;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: Colors.white,
              leading: from == 'home'
                  ? const SizedBox()
                  : IconButton(
                onPressed: () => back(context),
                icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
              ),
              titleSpacing: 0,
              title: Text(
                // 'Coupons',
                'Coupons & Products',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: FontWeight.w600,
                  fontSize: 19,
                ),
              ),
            ),
            Expanded(
              child: Consumer<CustomerProvider>(
                  builder: (context1, custPro, _) {
                    final allCoupons = [
                      ...custPro.couponsDataList,
                      ...custPro.specialCouponsList.where((sc) => !custPro.couponsDataList.any((c) => c.couponId == sc.couponId)),
                    ];

                    bool isLoading = custPro.productPetBottlesAndAccessoriesLoader || custPro.couponListLoader;
                    bool isEmpty = allCoupons.isEmpty && custPro.productPetBottlesAndAccessoriesList.isEmpty;

                    return isLoading
                        ? const Center(
                        child: SizedBox(
                            width: 35,
                            height: 35,
                            child: CircularProgressIndicator()))
                        : isEmpty
                        ? const Center(
                        child: Padding(
                          padding: EdgeInsets.only(top: 10.0),
                          child: Text("No Products Available"),
                        ))
                        : CustomScrollView(
                      slivers: [
                        // Coupons Section
                        if (allCoupons.isNotEmpty)
                          SliverPadding(
                            padding: const EdgeInsets.all(12),
                            sliver: SliverGrid(
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 16,
                                crossAxisSpacing: 16,
                                childAspectRatio: 0.65,
                              ),
                              delegate: SliverChildBuilderDelegate(
                                    (context, index) {
                                  final item = allCoupons[index];
                                  double saveAmount = (item.couponPrice - item.couponOfferPrice).toDouble();
                                  if (saveAmount < 0) saveAmount = 0;
                                  final isInCart = custPro.cartProductIds.contains(item.couponId);

                                  return InkWell(
                                    onTap: () {
                                      if (custPro.similarCouponLoader) return;
                                      custPro.fetchSimilarCoupons(item.couponId);
                                      callNext(BestOfferScreenForCoupons(couponData: item), context);
                                    },
                                    highlightColor: Colors.transparent,
                                    splashColor: Colors.transparent,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF1F9FF),
                                        borderRadius: BorderRadius.circular(15),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.04),
                                            blurRadius: 10,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            flex: 4,
                                            child: Stack(
                                              children: [
                                                CachedNetworkImage(
                                                  imageUrl: item.couponImage,
                                                  imageBuilder: (context, imageProvider) => Container(
                                                    width: double.infinity,
                                                    decoration: BoxDecoration(
                                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                                      image: DecorationImage(
                                                        image: imageProvider,
                                                        fit: BoxFit.fitHeight,
                                                      ),
                                                    ),
                                                  ),
                                                  placeholder: (context, url) => Shimmer.fromColors(
                                                    baseColor: Colors.grey.shade300,
                                                    highlightColor: Colors.grey.shade100,
                                                    child: Container(
                                                      width: double.infinity,
                                                      decoration: const BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                                                      ),
                                                    ),
                                                  ),
                                                  errorWidget: (context, url, error) => const Center(
                                                    child: Icon(Icons.error, color: Colors.grey),
                                                  ),
                                                ),
                                                Positioned(
                                                  bottom: 10,
                                                  left: 10,
                                                  child: Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                    decoration: BoxDecoration(
                                                      color: Colors.white.withOpacity(0.9),
                                                      borderRadius: BorderRadius.circular(12),
                                                    ),
                                                    child: Text(
                                                      "USE COUPON",
                                                      style: GoogleFonts.poppins(
                                                        fontSize: 8,
                                                        fontWeight: FontWeight.w600,
                                                        color: const Color(0xFF2C59A4),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                // Add to Cart icon (top-right)
                                                Positioned(
                                                  top: 8,
                                                  right: 8,
                                                  child: GestureDetector(
                                                    onTap: () async {
                                                      if (custPro.addToCartLoader) return;
                                                      final added = await custPro.addToCart(
                                                        context: context,
                                                        productId: item.couponId,
                                                        productName: item.couponName,
                                                        productImage: item.couponImage,
                                                        price: item.couponPrice,
                                                        offerPrice: item.couponPrice,
                                                        offerPercentage: 0,
                                                        productCategory: "coupons",
                                                      );
                                                      if (added && context.mounted) {
                                                        showDialog(
                                                          context: context,
                                                          barrierDismissible: false,
                                                          builder: (_) {
                                                            return Center(
                                                              child: Image.asset("assets/gif/cartLoading.gif"),
                                                            );
                                                          },
                                                        );
                                                        await Future.delayed(const Duration(seconds: 3));
                                                        if (context.mounted) Navigator.of(context).pop();
                                                      }
                                                    },
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Colors.white,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: Colors.black.withOpacity(0.10),
                                                            spreadRadius: 2,
                                                            blurRadius: 5,
                                                            offset: const Offset(2, 2),
                                                          ),
                                                        ],
                                                      ),
                                                      child: CircleAvatar(
                                                        radius: width / 19.45,
                                                        backgroundColor: Colors.transparent,
                                                        child: isInCart
                                                            ? Image.asset(
                                                                "assets/cartImageGreen.png",
                                                                fit: BoxFit.contain,
                                                                height: width / 16,
                                                              )
                                                            : Icon(
                                                                Icons.shopping_cart_outlined,
                                                                color: Colors.black,
                                                                size: width / 18.45,
                                                              ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            flex: 4,
                                            child: Padding(
                                              padding: const EdgeInsets.all(12.0),
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    item.couponName,
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w700,
                                                      color: Colors.black,
                                                    ),
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                  Text(
                                                    item.description,
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w500,
                                                      color: Colors.black,
                                                    ),
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                  const SizedBox(height: 6),
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                        "assets/CustomerApp/dirhamIcon.png",
                                                        width: 14,
                                                        height: 14,
                                                        color: const Color(0xFF2C59A4),
                                                      ),
                                                      const SizedBox(width: 4),
                                                      Text(
                                                        item.couponPrice.toStringAsFixed(2),
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 15,
                                                          fontWeight: FontWeight.w800,
                                                          color: const Color(0xFF2C59A4),
                                                        ),
                                                      ),
                                                      if((item.couponPrice - item.couponOfferPrice) < item.couponPrice) ...[
                                                        const SizedBox(width: 8),
                                                        const Text(
                                                          "Save",
                                                          style: TextStyle(
                                                            fontSize: 10,
                                                            color: Colors.grey,
                                                          ),
                                                        ),
                                                        const SizedBox(width: 2),
                                                        Image.asset(
                                                          "assets/CustomerApp/dirhamIcon.png",
                                                          width: 10,
                                                          height: 10,
                                                          color: Colors.grey,
                                                        ),
                                                        const SizedBox(width: 1),
                                                        Text(
                                                          saveAmount.toStringAsFixed(2),
                                                          style: GoogleFonts.poppins(
                                                            fontSize: 10,
                                                            fontWeight: FontWeight.w500,
                                                            color: Colors.grey,
                                                          ),
                                                        ),
                                                      ],
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          // Buy Now button
                                          Padding(
                                            padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
                                            child: SizedBox(
                                              width: double.infinity,
                                              child: Consumer<CustomerProvider>(
                                                builder: (context, buyPro, _) {
                                                  return OutlinedButton(
                                                    onPressed: () async {
                                                     if (custPro.similarCouponLoader) return;
                                                     custPro.fetchSimilarCoupons(item.couponId);
                                                     callNext(BestOfferScreenForCoupons(couponData: item), context);
                                                    },
                                                    style: OutlinedButton.styleFrom(
                                                      backgroundColor: Colors.white,
                                                      side: BorderSide(color: Colors.grey.withOpacity(0.20)),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(28),
                                                      ),
                                                    ),
                                                    child: buyPro.isCouponLoading(item.couponId)
                                                        ? const SizedBox(
                                                            height: 20,
                                                            width: 20,
                                                            child: CircularProgressIndicator(
                                                              strokeWidth: 2,
                                                              color: blue3F9D,
                                                            ),
                                                          )
                                                        : Text(
                                                            "Buy Now",
                                                            style: GoogleFonts.poppins(
                                                              fontSize: width / 30.45,
                                                              fontWeight: wt600,
                                                              color: blue3F9D,
                                                            ),
                                                          ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                childCount: allCoupons.length,
                              ),
                            ),
                          ),

                        // Products Section
                        if (custPro.productPetBottlesAndAccessoriesList.isNotEmpty)
                          SliverPadding(
                            padding: const EdgeInsets.all(12),
                            sliver: SliverGrid(
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 8,
                                crossAxisSpacing: 8,
                                mainAxisExtent: 310,
                              ),
                              delegate: SliverChildBuilderDelegate(
                                    (context12, index) {
                                  final item = custPro.productPetBottlesAndAccessoriesList[index];
                                  final isInCart = custPro.cartProductIds.contains(item.productId);
                                  return Container(
                                    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 3),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.1),
                                          spreadRadius: 1,
                                          blurRadius: 4,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Image section
                                        SizedBox(
                                          height: isWeb ? 130 : 140,
                                          child: Stack(
                                            children: [
                                              Positioned.fill(
                                                child: CachedNetworkImage(
                                                  imageUrl: item.productImage,
                                                  imageBuilder: (context, imageProvider) => Container(
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      image: DecorationImage(
                                                        image: imageProvider,
                                                        fit: BoxFit.contain,
                                                      ),
                                                      borderRadius: const BorderRadius.only(
                                                        topLeft: Radius.circular(12),
                                                        topRight: Radius.circular(12),
                                                      ),
                                                    ),
                                                  ),
                                                  placeholder: (context, url) => Shimmer.fromColors(
                                                    baseColor: Colors.grey.shade300,
                                                    highlightColor: Colors.grey.shade100,
                                                    child: Container(
                                                      decoration: const BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius: BorderRadius.only(
                                                          topLeft: Radius.circular(12),
                                                          topRight: Radius.circular(12),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  errorWidget: (context, url, error) => const Center(
                                                    child: Icon(Icons.error, color: Colors.grey),
                                                  ),
                                                ),
                                              ),
                                              Align(
                                                alignment: Alignment.topRight,
                                                child: Padding(
                                                  padding: const EdgeInsets.all(8.0),
                                                  child: GestureDetector(
                                                    onTap: () async {
                                                      if (custPro.addToCartLoader) return;
                                                      final added = await custPro.addToCart(
                                                        context: context,
                                                        productId: item.productId,
                                                        productName: item.productName,
                                                        productImage: item.productImage,
                                                        price: item.price,
                                                        offerPrice: item.offerPrice,
                                                        offerPercentage: item.offerPercentage,
                                                        productCategory: item.productCategory,
                                                        productPrice: item.productPrice,
                                                      );
                                                      if (added && context.mounted) {
                                                        showDialog(
                                                          context: context,
                                                          barrierDismissible: false,
                                                          builder: (_) {
                                                            return Center(
                                                              child: Image.asset("assets/gif/cartLoading.gif"),
                                                            );
                                                          },
                                                        );
                                                        await Future.delayed(const Duration(seconds: 3));
                                                        if (context.mounted) Navigator.of(context).pop();
                                                      }
                                                    },
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Colors.white,
                                                        boxShadow: [
                                                          BoxShadow(
                                                            color: Colors.black.withOpacity(0.10),
                                                            spreadRadius: 2,
                                                            blurRadius: 5,
                                                            offset: const Offset(2, 2),
                                                          ),
                                                        ],
                                                      ),
                                                      child: CircleAvatar(
                                                        radius: width / 19.45,
                                                        backgroundColor: Colors.transparent,
                                                        child: isInCart
                                                            ? Image.asset(
                                                          "assets/cartImageGreen.png",
                                                          fit: BoxFit.contain,
                                                          height: width / 16,
                                                        )
                                                            : Icon(
                                                          Icons.shopping_cart_outlined,
                                                          color: Colors.black,
                                                          size: width / 18.45,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item.productName,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                item.productDescription,
                                                style: GoogleFonts.inter(
                                                  fontSize: width / 34.34,
                                                  fontWeight: wt400,
                                                  color: Colors.grey,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 4),
                                              Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Text(
                                                      "${item.offerPrice.toString()} AED",
                                                      style: GoogleFonts.inter(
                                                        fontSize: 13,
                                                        fontWeight: FontWeight.w500,
                                                        color: Colors.black,
                                                      ),
                                                    ),
                                                    Text(
                                                      "${item.price.toString()} AED",
                                                      style: GoogleFonts.inter(
                                                        fontSize: width / 38,
                                                        fontWeight: wt400,
                                                        color: Colors.grey,
                                                        decoration: TextDecoration.lineThrough,
                                                      ),
                                                    ),
                                                    Flexible(
                                                      child: Text(
                                                        "#${item.offerPercentage}% off",
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 9,
                                                          fontWeight: wt600,
                                                          color: Colors.red,
                                                        ),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                  ]),
                                              const SizedBox(height: 8),
                                              SizedBox(
                                                width: double.infinity,
                                                child: OutlinedButton(
                                                  onPressed: () async {
                                                    if (item.productCategory == "Pet Bottles") {
                                                      custPro.fetchSimilarPetBottles(item.productId);
                                                      callNext(
                                                          BestOfferScreenForPetBottles(
                                                            petBottleData: item,
                                                          ),
                                                          context);
                                                    } else {
                                                      custPro.fetchSimilarAccessories(item.productId);
                                                      callNext(
                                                          BestOfferScreenForAccessories(
                                                            accessoryData: item,
                                                          ),
                                                          context);
                                                    }
                                                  },
                                                  style: OutlinedButton.styleFrom(
                                                      backgroundColor: Colors.white,
                                                      side: BorderSide(color: Colors.grey.withOpacity(0.20)),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.circular(28),
                                                      )),
                                                  child: custPro.isCouponLoading(item.productId)
                                                      ? const SizedBox(
                                                      height: 20,
                                                      width: 20,
                                                      child: CircularProgressIndicator(
                                                          strokeWidth: 2, color: blue3F9D))
                                                      : Text(
                                                    "Buy Now",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: width / 30.45,
                                                      fontWeight: wt600,
                                                      color: blue3F9D,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                childCount: custPro.productPetBottlesAndAccessoriesList.length,
                              ),
                            ),
                          ),
                      ],
                    );
                  }),
            ),

          ],
        ),
      ),
    );
  }
}

