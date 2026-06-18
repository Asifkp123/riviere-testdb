import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/FiveGallonBottle/Five%20GallonBottle%20Page.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import '../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/Accessories/Accessories Page.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/Coupon/CouponPage.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/OtherCategory/otherCategoryScreen.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/Widget/LastList Widget.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/bestOfferScreen.dart';
import '../../../../GuestCustomer/Views/Home Screen/View/smallBottle/smallBottleScreen.dart';
import '../../../../GuestCustomer/Views/Subscription/Views/subscribe_details_screen.dart';
import '../../../../Login Screen/registrationScreen.dart';
import 'Widget/CustomerSupportContainerSubApp.dart';
import 'Widget/LocationSelectionWidgetSubApp.dart';
import 'Widget/NotificationWidgetSubApp.dart';

class HomeScreenForSubscriberApp extends StatelessWidget {
  String customerId;
  String customerName;
  String registerType;
  String regionName;
  final SubscriberProvider subValue = SubscriberProvider();

  final List<Widget> pages = [
    CouponPageGuestApp(
      from: '',
    ),
    FiveGallonBottlePageGuestApp(),
    const AccessoriesPage(),
    const SmallBottleScreen(),
  ];

  HomeScreenForSubscriberApp({
    super.key,
    required this.customerId,
    required this.registerType,
    required this.customerName,
    required this.regionName,
  });
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Consumer<SubscriberProvider>(builder: (context, value, child) {
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: customerId.isEmpty
            ? null
            : AppBar(
                automaticallyImplyLeading: false,
                backgroundColor: Colors.white,
                title: Row(
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            // showModalBottomSheet(
                            //   context: context,
                            //   isScrollControlled: true,
                            //   shape: const RoundedRectangleBorder(
                            //     borderRadius: BorderRadius.only(
                            //       topLeft: Radius.circular(16),
                            //       topRight: Radius.circular(16),
                            //     ),
                            //   ),
                            //   builder: (context) => LocationSelectionWidgetSubApp(),
                            // );
                          },
                          child: Image.asset(
                            "assets/icons/locationIconForLoginCustomer.png",
                            scale: 4,
                          ),
                        ),
                        SizedBox(width: width / 45.67),
                        Consumer<CustomerProvider>(
                            builder: (context, custPro, _) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: regionName,
                                fontSize: font16,
                                fontweight: wt600,
                              ),
                              // Text_Widget(
                              //   text: custPro.subLocality,
                              //   fontSize: font12,
                              //   fontweight: wt400,
                              //   color: grey5454,
                              // ),
                            ],
                          );
                        }),
                      ],
                    ),
                    const Spacer(),
                    // Consumer<CustomerProvider>(
                    //   builder: (context,custPro,_) {
                    //     return InkWell(
                    //       onTap: () async {
                    //
                    //           callNext(chatWithUSub(), context);
                    //       },
                    //       child: Image.asset(
                    //         "assets/gif/chatGif.gif",
                    //         width: 70,
                    //         height: 70,
                    //       ),
                    //     );
                    //   }
                    // ),
                    NotificationBellWidgetSubApp(
                      customerId: customerId,
                    ),
                  ],
                ),
                elevation: 0,
              ),
        body: customerId.isEmpty
            ? _buildGuestHome(context, width, height)
            : SingleChildScrollView(
                child: Consumer<CustomerProvider>(builder: (context, val, _) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: width / 38.45),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // Search bar
                        // SearchBarWidgetForSubApp(context),

                        // First Carousal......
                        // SizedBox(
                        //   height: height / 44.78,
                        // ),
                        // Consumer<CustomerProvider>(
                        //     builder: (context,custPro,_) {
                        //       return
                        //         custPro.listBannersLoader?const Center(
                        //           child: SizedBox(
                        //             width: 35,
                        //             height: 35,
                        //             child: Center(child: CircularProgressIndicator()),
                        //           ),
                        //         ):
                        //         custPro.bannersList.isEmpty?const Center(child: Text("No banners available")):const CustomCarousel();
                        //     }
                        // ),

                        //Divider
                        // if(customerId.isNotEmpty && val.isAnyPendingOrder == true) SizedBox(
                        //   height: height / 44.78,
                        // ),
                        // if(customerId.isNotEmpty && val.isAnyPendingOrder == true) Center(
                        //   child: SizedBox(
                        //     width: width / 1.11,
                        //     child: Row(
                        //       children: [
                        //         Expanded(
                        //           child: Container(
                        //             margin: EdgeInsets.only(right: 10),
                        //             height: 1,
                        //             color: Color(0xffEDEDED).withOpacity(1),
                        //           ),
                        //         ),
                        //         Text_Widget(
                        //           text: 'Next Service Day',
                        //           fontSize: font14,
                        //           fontweight: wt500,
                        //           color: black5454,
                        //         ),
                        //         Expanded(
                        //           child: Container(
                        //             margin: EdgeInsets.only(left: 10),
                        //             height: 1,
                        //             color: Color(0xffEDEDED).withOpacity(1),
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),

                        // SizedBox(height: height/44.78,),
                        if (customerId.isNotEmpty &&
                            val.isAnyPendingOrder == true)
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                margin:
                                    const EdgeInsets.only(top: 15, right: 10),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 20),
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFDF6E3),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "Your order successfully placed.",
                                      style: GoogleFonts.agbalumo(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xFFECA300),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      "Our representative will contact you shortly for a quick verification. After that, salesman will bring the product to your doorstep.",
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        color: Colors.black54,
                                        height: 1.4,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                top: 0,
                                right: 0,
                                child: Container(
                                  height: 35,
                                  width: 35,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFECA300),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.black12,
                                          blurRadius: 4,
                                          offset: Offset(0, 2))
                                    ],
                                  ),
                                  child: const Icon(Icons.info_outline,
                                      color: Colors.white, size: 24),
                                ),
                              ),
                            ],
                          ),

                        //bottle left Container
                        sizedBoxHT45,
                        Row(
                          children: [
                            Expanded(
                                child: InkWell(
                                    onTap: () {
                                      if (val.productFiveGallonLoader) return;
                                      val.fetchCartProducts();
                                      val.fetchFiveGallon();
                                      callNext(FiveGallonBottlePageGuestApp(),
                                          context);
                                    },
                                    child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 2),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFFFFFFFF),
                                              Color(0xFFD8F2FD),
                                            ],
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(
                                                  "assets/customerHomeFiveGallonIcon.png",
                                                  height: 50,
                                                  fit: BoxFit.contain,
                                                  errorBuilder: (c, e, s) =>
                                                      Image.asset(
                                                          "assets/galonBottle For Grid.png",
                                                          height: 50)),
                                              const SizedBox(height: 8),
                                              FittedBox(
                                                child: Text(
                                                  "Five Gallon",
                                                  style: GoogleFonts.poppins(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: const Color(
                                                          0xFF163E72)),
                                                ),
                                              ),
                                            ])))),
                            const SizedBox(width: 8),
                            Expanded(
                                child: InkWell(
                                    onTap: () {
                                      if (val.couponListLoader) return;
                                      val.fetchCartProducts();
                                      val.fetchCoupons();
                                      callNext(
                                          CouponPageGuestApp(
                                            from: '',
                                          ),
                                          context);
                                    },
                                    child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 2),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFFFFFFFF),
                                              Color(0xFFD8F2FD),
                                            ],
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(
                                                  "assets/CustomerApp/customerHomeNewCouponImage.png",
                                                  height: 50,
                                                  fit: BoxFit.contain,
                                                  errorBuilder: (c, e, s) =>
                                                      const SizedBox(
                                                          height: 50)),
                                              const SizedBox(height: 8),
                                              FittedBox(
                                                child: Text(
                                                  "Coupons",
                                                  style: GoogleFonts.poppins(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: const Color(
                                                          0xFF163E72)),
                                                ),
                                              ),
                                            ])))),
                            const SizedBox(width: 8),
                            Expanded(
                                child: InkWell(
                                    onTap: () {
                                      if (val.productAccessoriesLoader) return;
                                      val.fetchCartProducts();
                                      val.fetchAccessories();
                                      callNext(
                                          const AccessoriesPage(), context);
                                    },
                                    child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 2),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFFFFFFFF),
                                              Color(0xFFD8F2FD),
                                            ],
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(
                                                  "assets/accessForGrid.png",
                                                  height: 50,
                                                  fit: BoxFit.contain,
                                                  errorBuilder: (c, e, s) =>
                                                      const SizedBox(
                                                          height: 50)),
                                              const SizedBox(height: 8),
                                              FittedBox(
                                                child: Text(
                                                  "Accessories",
                                                  style: GoogleFonts.poppins(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: const Color(
                                                          0xFF163E72)),
                                                ),
                                              ),
                                            ])))),
                            const SizedBox(width: 8),
                            Expanded(
                                child: InkWell(
                                    onTap: () {
                                      if (val.productPetBottlesLoader) return;
                                      val.fetchCartProducts();
                                      val.fetchPetBottles();
                                      callNext(
                                          const SmallBottleScreen(), context);
                                    },
                                    child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 2),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFFFFFFFF),
                                              Color(0xFFD8F2FD),
                                            ],
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(
                                                  "assets/CustomerApp/singlePetBottle.png",
                                                  height: 50,
                                                  fit: BoxFit.contain,
                                                  errorBuilder: (c, e, s) =>
                                                      const SizedBox(
                                                          height: 50)),
                                              const SizedBox(height: 8),
                                              FittedBox(
                                                child: Text(
                                                  "Small Bottles",
                                                  style: GoogleFonts.poppins(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: const Color(
                                                          0xFF163E72)),
                                                ),
                                              ),
                                            ])))),
                            const SizedBox(width: 8),
                            Expanded(
                                child: InkWell(
                                    onTap: () {
                                      if (val.otherProductsLoader) return;
                                      val.fetchCartProducts();
                                      val.fetchOtherProducts();
                                      callNext(
                                          const OtherCategoryScreen(), context);
                                    },
                                    child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 2),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              Color(0xFFFFFFFF),
                                              Color(0xFFD8F2FD),
                                            ],
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(
                                                  "assets/CustomerApp/otherCategoryIcon.jpeg",
                                                  height: 50,
                                                  fit: BoxFit.contain,
                                                  errorBuilder: (c, e, s) =>
                                                      const SizedBox(
                                                          height: 50)),
                                              const SizedBox(height: 8),
                                              FittedBox(
                                                child: Text(
                                                  "Others",
                                                  style: GoogleFonts.poppins(
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: const Color(
                                                          0xFF163E72)),
                                                ),
                                              ),
                                            ])))),
                          ],
                        ),
                        sizedBoxHT32,
                        Consumer<LoginProvider>(builder: (context, logPro, _) {
                          return logPro.permanentCustomer == false
                              ? const ServiceInfoCard()
                              : const SizedBox();
                        }),
                        //Coupons Divaider
                        // SizedBox(
                        //   height: height / 44.78,
                        // ),
                        //
                        // // Coupons Refill Widget
                        // Consumer<CustomerProvider>(
                        //     builder: (context2, custPro, _) {
                        //   return Container(
                        //     width: double.infinity,
                        //     height: 180,
                        //     decoration: BoxDecoration(
                        //       borderRadius: BorderRadius.circular(15),
                        //       image: const DecorationImage(
                        //         image: AssetImage(
                        //             'assets/CustomerApp/rifillCouponGroupImage.png'),
                        //         fit: BoxFit.cover,
                        //       ),
                        //     ),
                        //     child: Stack(
                        //       children: [
                        //         Positioned(
                        //           top: 25,
                        //           left: width * 0.35,
                        //           child: Row(
                        //             crossAxisAlignment:
                        //                 CrossAxisAlignment.center,
                        //             children: [
                        //               ShaderMask(
                        //                 shaderCallback: (Rect bounds) {
                        //                   return const LinearGradient(
                        //                     colors: [
                        //                       Color(0xffFF5B5B),
                        //                       Color(0xffFF8E3C)
                        //                     ],
                        //                     begin: Alignment.topCenter,
                        //                     end: Alignment.bottomCenter,
                        //                   ).createShader(bounds);
                        //                 },
                        //                 child: Text(
                        //                   custPro.totalInHandCoupons
                        //                       .toStringAsFixed(0),
                        //                   style: GoogleFonts.poppins(
                        //                     fontSize: 45,
                        //                     fontWeight: FontWeight.w700,
                        //                     color: Colors.white,
                        //                   ),
                        //                 ),
                        //               ),
                        //               const SizedBox(width: 8),
                        //               Column(
                        //                 crossAxisAlignment:
                        //                     CrossAxisAlignment.start,
                        //                 children: [
                        //                   Text(
                        //                     'Coupons left',
                        //                     style: GoogleFonts.poppins(
                        //                       fontSize: 22,
                        //                       fontWeight: FontWeight.w800,
                        //                       color: const Color(0xff2C3F9D),
                        //                       height: 1.1,
                        //                     ),
                        //                   ),
                        //                   Text(
                        //                     'in your book',
                        //                     style: GoogleFonts.poppins(
                        //                       fontSize: 22,
                        //                       fontWeight: FontWeight.w800,
                        //                       color: const Color(0xff2C3F9D),
                        //                       height: 1.1,
                        //                     ),
                        //                   ),
                        //                 ],
                        //               ),
                        //             ],
                        //           ),
                        //         ),
                        //         Align(
                        //           alignment: Alignment.bottomCenter,
                        //           child: Padding(
                        //             padding: const EdgeInsets.only(bottom: 12),
                        //             child: InkWell(
                        //               onTap: () {
                        //                 if (val.couponListLoader) return;
                        //                 val.fetchCartProducts();
                        //                 val.fetchCoupons();
                        //                 callNext(
                        //                     CouponPageGuestApp(
                        //                       from: '',
                        //                     ),
                        //                     context);
                        //               },
                        //               child: Container(
                        //                 padding: const EdgeInsets.symmetric(
                        //                     horizontal: 45, vertical: 10),
                        //                 decoration: BoxDecoration(
                        //                   color: const Color(0xffFEE700),
                        //                   borderRadius:
                        //                       BorderRadius.circular(30),
                        //                   boxShadow: [
                        //                     BoxShadow(
                        //                       color:
                        //                           Colors.black.withOpacity(0.1),
                        //                       blurRadius: 5,
                        //                       offset: const Offset(0, 3),
                        //                     ),
                        //                   ],
                        //                 ),
                        //                 child: Text(
                        //                   'Refill Coupon',
                        //                   style: GoogleFonts.poppins(
                        //                     fontSize: 18,
                        //                     fontWeight: FontWeight.w700,
                        //                     color: Colors.black,
                        //                   ),
                        //                 ),
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   );
                        // }),

                        SizedBox(
                          height: height / 44.78,
                        ),
                        Center(
                          child: SizedBox(
                            width: width / 1.11,
                            child: Row(
                              children: [
                                Expanded(
                                    child: Container(
                                        margin: const EdgeInsets.only(
                                            right: 15, top: 5),
                                        height: 1,
                                        color: Colors.grey[300])),
                                Text("Coupons",
                                    style: GoogleFonts.agbalumo(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xff545454))),
                                Expanded(
                                    child: Container(
                                        margin: const EdgeInsets.only(
                                            left: 15, top: 5),
                                        height: 1,
                                        color: Colors.grey[300])),
                              ],
                            ),
                          ),
                        ),

                        SizedBox(
                          height: height / 56.78,
                        ),
                        Consumer<CustomerProvider>(
                            builder: (context1, custPro1, _) {
                          return custPro1.couponListLoader
                              ? const Center(
                                  child: SizedBox(
                                      width: 35,
                                      height: 35,
                                      child: CircularProgressIndicator()))
                              : custPro1.couponsDataList.isEmpty
                                  ? const Center(
                                      child: Padding(
                                      padding: EdgeInsets.only(top: 10.0),
                                      child: Text("No Coupons Available"),
                                    ))
                                  : SizedBox(
                                      height: 205,
                                      child: ListView.builder(
                                        scrollDirection: Axis.horizontal,
                                        itemCount:
                                            custPro1.couponsDataList.length,
                                        itemBuilder: (context, index) {
                                          var item =
                                              custPro1.couponsDataList[index];
                                          return _buildCouponCard(
                                              item, width, context, custPro1);
                                        },
                                      ),
                                    );
                        }),

                        SizedBox(
                          height: height / 23.87,
                        ),
                        Center(
                          child: SizedBox(
                            width: width / 1.11,
                            child: Row(
                              children: [
                                Expanded(
                                    child: Container(
                                        margin: const EdgeInsets.only(
                                            right: 15, top: 5),
                                        height: 1,
                                        color: Colors.grey[300])),
                                Text("Products",
                                    style: GoogleFonts.agbalumo(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xff545454))),
                                Expanded(
                                    child: Container(
                                        margin: const EdgeInsets.only(
                                            left: 15, top: 5),
                                        height: 1,
                                        color: Colors.grey[300])),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: height / 56.78,
                        ),
                        Consumer<CustomerProvider>(
                            builder: (context1, custPro, _) {
                          return custPro.productPetBottlesAndAccessoriesLoader
                              ? const Center(
                                  child: SizedBox(
                                      width: 35,
                                      height: 35,
                                      child: CircularProgressIndicator()))
                              : custPro.productPetBottlesAndAccessoriesList
                                      .isEmpty
                                  ? const Center(
                                      child: Padding(
                                      padding: EdgeInsets.only(top: 10.0),
                                      child: Text("No Products Available"),
                                    ))
                                  : LastList();
                        }),
                        //CustommerSupport Container
                        SizedBox(
                          height: height / 58.87,
                        ),
                        SizedBox(
                          height: height / 23.87,
                        ),
                        CustomerSupportContainerSubApp(),

                        //last List....

                        // Phone Order Divider
                        // if (customerId.isNotEmpty && registerType == 'FALSE')
                        //   SizedBox(
                        //     height: height / 23.87,
                        //   ),
                        // if (customerId.isNotEmpty && registerType == 'FALSE')
                        //   Center(
                        //     child: SizedBox(
                        //       width: width / 1.11,
                        //       child: Row(
                        //         children: [
                        //           Expanded(
                        //             child: Container(
                        //               margin: const EdgeInsets.only(right: 10),
                        //               height: 1,
                        //               color: const Color(0xffEDEDED)
                        //                   .withOpacity(1),
                        //             ),
                        //           ),
                        //           Text_Widget(
                        //             text: 'Phone Order',
                        //             fontSize: font14,
                        //             fontweight: wt500,
                        //             color: black5454,
                        //           ),
                        //           Expanded(
                        //             child: Container(
                        //               margin: const EdgeInsets.only(left: 10),
                        //               height: 1,
                        //               color: const Color(0xffEDEDED)
                        //                   .withOpacity(1),
                        //             ),
                        //           ),
                        //         ],
                        //       ),
                        //     ),
                        //   ),
                        //
                        // //PhoneOrder Container
                        // if (customerId.isNotEmpty && registerType == 'FALSE')
                        //   SizedBox(
                        //     height: height / 58.87,
                        //   ),
                        // if (customerId.isNotEmpty && registerType == 'FALSE')
                        //   PhoneOrderContainerSubApp(),

                        // //why us Devaider
                        // SizedBox(
                        //   height: height / 23.87,
                        // ),
                        // Center(
                        //   child: SizedBox(
                        //     width: width / 1.11,
                        //     child: Row(
                        //       children: [
                        //         Expanded(
                        //           child: Container(
                        //             margin: EdgeInsets.only(right: 10),
                        //             height: 1,
                        //             color: Color(0xffEDEDED).withOpacity(1),
                        //           ),
                        //         ),
                        //         Text_Widget(
                        //           text: 'Why Us?',
                        //           fontSize: font14,
                        //           fontweight: wt500,
                        //           color: black5454,
                        //         ),
                        //         Expanded(
                        //           child: Container(
                        //             margin: EdgeInsets.only(left: 10),
                        //             height: 1,
                        //             color: Color(0xffEDEDED).withOpacity(1),
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),

                        // PageDownLastListSubApp()
                      ],
                    ),
                  );
                }),
              ),
      );
    });
  }

  Widget _buildGuestHome(BuildContext context, double width, double height) {
    return Consumer<CustomerProvider>(builder: (context, custPro, _) {
      return SingleChildScrollView(
          child: Column(children: [
        Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/CustomerApp/customerAppHomeTopBg.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding:
                  EdgeInsets.symmetric(horizontal: width / 38.45, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16),
                                topRight: Radius.circular(16),
                              ),
                            ),
                            builder: (context) =>
                                LocationSelectionWidgetSubApp(),
                          );
                        },
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/CustomerApp/locationIcon.png',
                              scale: 4,
                            ),
                            const SizedBox(width: 5),
                            Text(regionName,
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16,
                                    color: cl000000)),
                            const Icon(Icons.keyboard_arrow_down,
                                color: Colors.black, size: 20),
                          ],
                        ),
                      ),
                      // InkWell(
                      //   onTap: () {
                      //     callNext(NotificationScreenSubscribed_CA(), context);
                      //   },
                      //   child: const Stack(
                      //     children: [
                      //       Icon(Icons.notifications_none, size: 30),
                      //       Positioned(
                      //         left: 0,
                      //         top: 0,
                      //         child: CircleAvatar(
                      //           radius: 8,
                      //           backgroundColor: Colors.red,
                      //           child: Text("3",
                      //               style: TextStyle(
                      //                   fontSize: 10, color: Colors.white)),
                      //         ),
                      //       )
                      //     ],
                      //   ),
                      // )
                      Spacer(),
                    ],
                  ),
                  // Text(custPro.subLocality, style: GoogleFonts.poppins(fontSize: 12, color: cl000000)),
                  const SizedBox(height: 15),
                  Image.asset(
                      "assets/CustomerApp/customerAppHomeTopRiviereIcon.png",
                      height: 21),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "5 Gallon\nBottle",
                              style: GoogleFonts.poppins(
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                                color: const Color(0xff2C3F9D),
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/CustomerApp/dirhamIcon.png',
                                  scale: 4.5,
                                ),
                                Text(
                                  custPro.productFiveGallonList.isNotEmpty
                                      ? " ${custPro.productFiveGallonList[0].offerPrice}"
                                      : "AED 6.50",
                                  style: GoogleFonts.poppins(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/CustomerApp/dirhamIcon.png',
                                  scale: 4.5,
                                ),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text: " 20.00",
                                        style: GoogleFonts.poppins(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                      TextSpan(
                                        text: " Deposit amount",
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(height: 15),
                            ElevatedButton(
                              onPressed: () async {
                                // if (custPro.productFiveGallonLoader) return;
                                // await custPro.fetchFiveGallon();
                                custPro.quantityController;
                                custPro.isNewUnregisteredCustomer = false;
                                custPro.isFromToSubscribe = false;

                                callNext(
                                  SubscribeDetailsScreen(
                                    item: custPro.productFiveGallonList.first,
                                  ),
                                  context,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xffFEE700),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 10),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(60)),
                              ),
                              child: Text(
                                "Subscribe",
                                style: GoogleFonts.poppins(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16),
                              ),
                            )
                          ],
                        ),
                      ),
                      // Image.asset("assets/bottle For Carousal.png", width: width * 0.45, errorBuilder: (c, e, s) => SizedBox(width: width * 0.45)),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(width / 38.45),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCategoryCard("Coupons",
                  "assets/CustomerApp/customerHomeNewCouponImage.png", () {
                if (custPro.couponListLoader) return;
                custPro.fetchCartProducts();
                custPro.fetchCoupons();
                callNext(CouponPageGuestApp(from: ''), context);
              }, width),
              _buildCategoryCard("Accessories",
                  "assets/CustomerApp/customerHomeNewAccessoryIcon.png", () {
                if (custPro.productAccessoriesLoader) return;
                custPro.fetchCartProducts();
                custPro.fetchAccessories();
                callNext(const AccessoriesPage(), context);
              }, width),
              _buildCategoryCard("Small Bottles",
                  "assets/CustomerApp/customerHomeNewPetBottleIcon.png", () {
                if (custPro.productPetBottlesLoader) return;
                custPro.fetchCartProducts();
                custPro.fetchPetBottles();
                callNext(const SmallBottleScreen(), context);
              }, width),
              _buildCategoryCard(
                  "Others", "assets/CustomerApp/otherCategoryIcon.jpeg", () {
                if (custPro.otherProductsLoader) return;
                custPro.fetchCartProducts();
                custPro.fetchOtherProducts();
                callNext(const OtherCategoryScreen(), context);
              }, width),
            ],
          ),
        ),
        _buildDivider("Coupons", width),
        const SizedBox(height: 15),
        custPro.couponListLoader
            ? const Center(child: CircularProgressIndicator())
            : custPro.couponsDataList.isEmpty
                ? const Center(child: Text("No Coupons Available"))
                : SizedBox(
                    height: 210,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: width / 38.45),
                      itemCount: custPro.couponsDataList.length,
                      itemBuilder: (context, index) {
                        var item = custPro.couponsDataList[index];
                        return _buildCouponCard(item, width, context, custPro);
                      },
                    ),
                  ),
        const SizedBox(height: 20),
        _buildDivider("Products", width),
        const SizedBox(height: 15),
        custPro.productPetBottlesAndAccessoriesLoader
            ? const Center(child: CircularProgressIndicator())
            : custPro.productPetBottlesAndAccessoriesList.isEmpty
                ? const Center(child: Text("No Products Available"))
                : SizedBox(
                    height: 250,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: EdgeInsets.symmetric(horizontal: width / 38.45),
                      itemCount:
                          custPro.productPetBottlesAndAccessoriesList.length,
                      itemBuilder: (context, index) {
                        var item =
                            custPro.productPetBottlesAndAccessoriesList[index];
                        return Container(
                          width: width * 0.45,
                          margin: const EdgeInsets.only(right: 15),
                          child: _buildProductCard(item, width),
                        );
                      },
                    ),
                  ),
        const SizedBox(height: 30),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width / 38.45),
          child: CustomerSupportContainerSubApp(),
        ),
        const SizedBox(height: 30),
        Container(
          height: height / 4.5,
          width: width,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                      'assets/CustomerApp/customerAppBottomBg.png'))),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text_Widget(
                text: "Don't waste Your Time, Login now",
                fontSize: 14,
                fontweight: FontWeight.w400,
                color: Color(0xff23024E),
              ),
              sizedBoxHT10,
              Consumer<CustomerProvider>(builder: (context, custPro, _) {
                return InkWell(
                  onTap: () {
                    Provider.of<LoginProvider>(context, listen: false)
                        .clearCARegistration(context);
                    custPro.getAllRegions();
                    callNext(RegistrationscreenForCA(), context);
                  },
                  child: Container(
                    width: width / 2.35,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: const Color(0xffFEE700),
                    ),
                    child: Center(
                      child: Text(
                        "Login",
                        style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                            fontSize: 16),
                      ),
                    ),
                  ),
                );
              })
            ],
          ),
        ),
        const SizedBox(height: 10),
      ]));
    });
  }

  Widget _buildCategoryCard(
      String title, String imagePath, VoidCallback onTap, double width) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: width * 0.22,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFFFFFF),
              Color(0xFFD8F2FD),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Image.asset(imagePath,
                height: 65,
                errorBuilder: (c, e, s) => const SizedBox(height: 65)),
            const SizedBox(height: 5),
            FittedBox(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xff2C3F9D)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildDivider(String title, double width) {
    return Center(
      child: SizedBox(
        width: width / 1.11,
        child: Row(
          children: [
            Expanded(
                child: Container(
                    margin: const EdgeInsets.only(top: 5),
                    height: 1,
                    color: Colors.grey.withOpacity(0.3))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(title,
                  style: GoogleFonts.agbalumo(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: Colors.black54)),
            ),
            Expanded(
                child: Container(
                    margin: const EdgeInsets.only(top: 5),
                    height: 1,
                    color: Colors.grey.withOpacity(0.3))),
          ],
        ),
      ),
    );
  }

  Widget _buildCouponCard(dynamic item, double width, BuildContext context,
      CustomerProvider custPro) {
    return InkWell(
      onTap: () {
        if (custPro.similarCouponLoader) {
          return;
        }
        custPro.fetchSimilarCoupons(item.couponId);
        callNext(
            BestOfferScreenForCoupons(
              couponData: item,
            ),
            context);
      },
      child: Container(
        width: width * 0.70,
        margin: const EdgeInsets.only(right: 15, bottom: 5),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFFFFFF),
              Color(0xFFEDF9FE),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: item.couponImage,
              imageBuilder: (context, imageProvider) => Container(
                height: 120,
                decoration: BoxDecoration(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(15)),
                  image:
                      DecorationImage(image: imageProvider, fit: BoxFit.fill),
                ),
              ),
              placeholder: (context, url) => Shimmer.fromColors(
                baseColor: Colors.grey.shade300,
                highlightColor: Colors.grey.shade100,
                child: Container(
                  height: 120,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(15)),
                  ),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                height: 120,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                ),
                child: const Center(
                  child: Icon(Icons.error, color: Colors.grey),
                ),
              ),
            ),
            // child: Stack(
            //   children: [
            //     // Positioned(
            //     //   right: -10,
            //     //   bottom: -10,
            //     //   child: Image.network(item.couponImage, width: 120, errorBuilder: (c, e, s) => SizedBox()),
            //     // ),
            //     // Padding(
            //     //   padding: EdgeInsets.all(12),
            //     //   child: Column(
            //     //     crossAxisAlignment: CrossAxisAlignment.start,
            //     //     children: [
            //     //       Text("Special Rate Coupons", style: GoogleFonts.poppins(color: Colors.white, fontSize: 10)),
            //     //       SizedBox(height: 5),
            //     //       Row(
            //     //         crossAxisAlignment: CrossAxisAlignment.center,
            //     //         children: [
            //     //           Padding(padding: EdgeInsets.only(top: 8), child: Text("AED", style: GoogleFonts.poppins(color: Colors.yellow, fontSize: 10, fontWeight: FontWeight.bold))),
            //     //           SizedBox(width: 2),
            //     //           Text("${item.couponPrice}", style: GoogleFonts.poppins(color: Colors.yellow, fontSize: 24, fontWeight: FontWeight.bold)),
            //     //         ],
            //     //       ),
            //     //       Spacer(),
            //     //       ElevatedButton(
            //     //         onPressed: () {
            //     //            if(custPro.similarCouponLoader) return;
            //     //            custPro.fetchSimilarCoupons(item.couponId);
            //     //            callNext(BestOfferScreen(couponData: item,), context);
            //     //         },
            //     //         style: ElevatedButton.styleFrom(
            //     //           minimumSize: Size(90, 25),
            //     //           padding: EdgeInsets.symmetric(horizontal: 10),
            //     //           backgroundColor: Colors.white.withOpacity(0.9),
            //     //           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))
            //     //         ),
            //     //         child: Text("USE COUPON", style: GoogleFonts.poppins(color: Color(0xff2C3F9D), fontSize: 10, fontWeight: FontWeight.bold)),
            //     //       )
            //     //     ]
            //     //   )
            //     // )
            //   ]
            // )
            Padding(
                padding: const EdgeInsets.all(6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.couponName ?? "10+1 Coupons",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(item.description ?? "10+1 Coupons",
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500, fontSize: 12)),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'assets/CustomerApp/dirhamIcon.png',
                              scale: 4.5,
                              color: const Color(0xff2C3F9D),
                            ),
                            Text(" ${item.couponPrice}",
                                style: GoogleFonts.poppins(
                                    color: const Color(0xff2C3F9D),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14)),
                            const SizedBox(width: 5),
                            if (item.couponOfferPrice != null &&
                                item.couponPrice > item.couponOfferPrice)
                              Text("Save ",
                                  style: GoogleFonts.poppins(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12)),
                            Image.asset(
                              'assets/CustomerApp/dirhamIcon.png',
                              scale: 5,
                              color: Colors.grey,
                            ),
                            Text(
                                " ${(item.couponPrice - item.couponOfferPrice).toStringAsFixed(2)}",
                                style: GoogleFonts.poppins(
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12)),
                          ],
                        ),
                        Consumer<CustomerProvider>(
                            builder: (context, subValue, child) {
                          final isInCart =
                              subValue.cartProductIds.contains(item.couponId);
                          return InkWell(
                            onTap: () async {
                              if (subValue.addToCartLoader) return;
                              final added = await subValue.addToCart(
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
                                      child: Image.asset(
                                          "assets/gif/cartLoading.gif"),
                                    );
                                  },
                                );
                                // Wait for 2 seconds
                                await Future.delayed(Duration(seconds: 3));

                                // Close Dialog
                                if (context.mounted)
                                  Navigator.of(context).pop();
                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.withOpacity(0.05),
                                shape: BoxShape.circle,
                              ),
                              child: isInCart
                                  ? Image.asset(
                                      "assets/cartImageGreen.png",
                                      fit: BoxFit.contain,
                                      height: 25,
                                    )
                                  : Icon(
                                      Icons.shopping_cart_outlined,
                                      color: Colors.black,
                                      size: 18,
                                    ),
                            ),
                          );
                        }),
                      ],
                    )
                  ],
                ))
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(dynamic item, double width) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        // border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Consumer<CustomerProvider>(builder: (context, custPro, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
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
                  // Wait for 3 seconds
                  await Future.delayed(const Duration(seconds: 3));

                  if (context.mounted) Navigator.of(context).pop();
                }
              },
              child: Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        // decoration: BoxDecoration(
                        //   shape: BoxShape.circle,
                        //   color: Colors.green.withOpacity(0.1)
                        // ),
                        child: custPro.cartProductIds.contains(item.productId)
                            ? Image.asset(
                                "assets/cartImageGreen.png",
                                fit: BoxFit.contain,
                                height: 28,
                              )
                            : const Icon(Icons.shopping_cart_outlined,
                                size: 16),
                      ))),
            ),
            Expanded(
              child: Center(
                child: CachedNetworkImage(
                  imageUrl: item.productImage ?? "",
                  placeholder: (context, url) => Shimmer.fromColors(
                    baseColor: Colors.grey.shade300,
                    highlightColor: Colors.grey.shade100,
                    child: Container(
                      width: 100,
                      height: 100,
                      color: Colors.white,
                    ),
                  ),
                  errorWidget: (context, url, error) => Image.asset(
                      "assets/galonBottle For Grid.png",
                      height: 100),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.productName ?? "Product",
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                          fontSize: 12, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Image.asset(
                        'assets/CustomerApp/dirhamIcon.png',
                        scale: 4.8,
                        color: const Color(0xff2C3F9D),
                      ),
                      Text(" ${item.price ?? '10.00'}",
                          style: GoogleFonts.poppins(
                              color: const Color(0xff2C3F9D),
                              fontWeight: FontWeight.bold,
                              fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () async {
                        SharedPreferences prefs =
                            await SharedPreferences.getInstance();
                        String? custId = prefs.getString("customerId");

                        if (custId == null || custId.isEmpty) {
                          custPro.getAllRegions();
                          callNext(RegistrationscreenForCA(), context);
                          return;
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey.withOpacity(0.2)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text("Buy Now",
                          style: GoogleFonts.poppins(
                              color: const Color(0xff2C3F9D),
                              fontWeight: FontWeight.bold)),
                    ),
                  )
                ],
              ),
            )
          ],
        );
      }),
    );
  }
}

Widget SearchBarWidgetForSubApp(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;
  return Container(
    height: height / 16.10,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          blurRadius: 8,
          offset: const Offset(4, 4),
        ),
      ],
    ),
    child: TextField(
      decoration: InputDecoration(
        hintText: 'Search ',
        hintStyle: GoogleFonts.roboto(
            fontWeight: wt400, color: grey9B9B, fontSize: font14),
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 24,
              width: 1,
              color: grey9B9B.withOpacity(0.45),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10, left: 10),
              child: Image.asset('assets/SearchIcon.png', scale: 1),
            ),
          ],
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
    ),
  );
}

class ServiceInfoCard extends StatelessWidget {
  const ServiceInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Colors.white,
            Color(0xFFFFF9E9),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        border: Border.all(
          color: Colors.black.withOpacity(0.04), // 4% black
          width: 0.5, // 0.5 px
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child:
            Consumer<CustomerProvider>(builder: (context, customerPro, child) {
          print(
              "########################${customerPro.customer.serviceDay}################################");
          print(
              "########################${customerPro.customer.nextServiceDate}################################");
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Top Section: Salesman Details (Rearranged to top)
              Consumer<CustomerCareWebMainProvider>(
                builder: (context, CustWebMainPro, child) {
                  return Row(
                    children: [
                      Image.asset(
                        "assets/CustomerApp/img_1.png",
                        height: 32,
                        width: 32,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Salesman",
                              style: TextStyle(
                                  color: Color(0xff6D6D6D),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "${CustWebMainPro.salesmanName} ${CustWebMainPro.salesmanPhone}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Color(0xff111111),
                              ),
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          makeCall(CustWebMainPro.salesmanPhone);
                        },
                        child: Container(
                          height: 32,
                          width: 32,
                          decoration: const BoxDecoration(
                            color: Color(0xFF32B922), // Vibrant green
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              )
                            ],
                          ),
                          child: const Icon(
                            Icons.phone_outlined,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Divider(
                  height: 1,
                  thickness: 1,
                  color: Color(0xFFF5F5F5),
                ),
              ),
              // Bottom Section: Service Day and Next Service Date
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: _buildInfoTile(
                      icon: "assets/CustomerApp/img.png",
                      label: 'Service Day',
                      value:
                          customerPro.customer.serviceDay.split(',').map((day) {
                        final d = day.trim();
                        return d.substring(0, d.length < 3 ? d.length : 3);
                      }).join(', '),
                    ),
                  ),
                  Container(
                    height: 40,
                    width: 1,
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    color: const Color(0xFFF0F0F0),
                  ),
                  Expanded(
                    flex: 2,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEE700)
                            .withOpacity(0.1), // Highlight color
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: _buildInfoTile(
                        icon: "assets/CustomerApp/img.png",
                        label: 'Next Service',
                        value: customerPro.nextDateString,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildInfoTile({
    required String icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(
          icon,
          height: 31,
          width: 31,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                    color: Color(0xff6D6D6D),
                    fontSize: 12,
                    fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xff111111),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

Future<void> makeCall(String number) async {
  final Uri url = Uri.parse('tel:$number');

  if (await canLaunchUrl(url)) {
    await launchUrl(url);
  } else {
    throw 'Could not launch $url';
  }
}
