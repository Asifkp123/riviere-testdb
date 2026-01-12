import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/Cart/cartpage.dart';
import 'package:riviere/Modules/Customer%20App/widget/containerWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Models/couponModel.dart';
import '../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../Models/mergedProductModel.dart';
import '../../../../Login Screen/registrationScreen.dart';
import '../../AddToCart/AddToCartGuestApp.dart';
import '../../Payment/PaymentPageGuestApp.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BestOfferScreen extends StatelessWidget {
  CouponDetailsModel couponData;
  BestOfferScreen({super.key, required this.couponData});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              title: const Text_Widget(
                  text: "Best Offers",
                  fontSize: 18,
                  fontweight: FontWeight.w500),
              centerTitle: true,
              backgroundColor: Colors.grey.withOpacity(0.10),
              leading: InkWell(
                  onTap: () {
                    back(context);
                  },
                  child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
              elevation: 0,
            ),
            Expanded(
              child: Stack(children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        sizedBoxHT10,
                        Stack(
                          children: [
                            // Gradient background container
                            Container(
                              height: height / 2.8,
                              width: width,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                              ),
                              child: Image.asset(
                                "assets/watterbackground.png",
                                fit: BoxFit.fill,
                              ),
                            ),

                            // Price text in the top-right corner
                            Positioned(
                              bottom: 1,
                              right: 0,
                              left: 0,
                              child: Container(
                                  // padding: EdgeInsets.symmetric(horizontal: 15),
                                  width: width,
                                  child: Image.network(
                                    couponData.couponImage,
                                    fit: BoxFit.fitWidth,
                                  )),
                            ),
                            Positioned(
                              top: 10, // Adjust top positioning
                              right: 10, // Adjust right positioning
                              child: Text_Widget(
                                text:
                                    "${couponData.couponPrice.toString()} AED",
                                color: Colors.white,
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT8,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Column
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${couponData.couponPrice.toString()} AED",
                                  style: const TextStyle(
                                    fontSize: 29,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Buy 56 Bottle ${couponData.couponPrice} AED",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  height: height / 20,
                                  width: width / 4,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFF8E1),
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "Add-One",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFFD64700),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  "8 FIVE GALLON +",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                const Text(
                                  "DISPENSER FREE",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxWT20,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  FittedBox(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      height: 55,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(26),
                                        border: Border.all(
                                            color: const Color(0xFFEBEBEB)),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x1F000000),
                                            offset: Offset(0, -1),
                                            blurRadius: 16.6,
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Text(
                                              "Quantity",
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                            ),
                                            sizedBoxWT20,
                                            Consumer<CustomerProvider>(builder:
                                                (context, custController,
                                                    child) {
                                              return Row(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      custController
                                                          .decrement();
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      decoration: BoxDecoration(
                                                          color: blue8ED0,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20)),
                                                      child: const Center(
                                                          child: Icon(
                                                              Icons.remove,
                                                              color: Colors
                                                                  .white)),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    "${custController.quantityController}",
                                                    style: const TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  GestureDetector(
                                                    onTap: () {
                                                      custController
                                                          .increment();
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      width: 25,
                                                      decoration: BoxDecoration(
                                                          color: blue8ED0,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20)),
                                                      child: const Center(
                                                          child: Icon(Icons.add,
                                                              color: Colors
                                                                  .white)),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            })
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // Description Text
                        // Text(
                        //   "The perfect combination of a durable, reusable five-gallon water bottle and a sleek, compact mini water dispenser, designed to provide a convenient, eco-friendly, and space-saving solution for accessing fresh, clean drinking water, whether at home, in the office, or on the go.",
                        //   style: const TextStyle(
                        //     fontSize: 12,
                        //     fontWeight: FontWeight.w400,
                        //     color: Colors.black,
                        //   ),
                        //   textAlign: TextAlign.justify,
                        // ),
                        // Description Text
                        Align(
                          // alignment: AlignmentGeometry.centerLeft,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            couponData.description,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ),
                        sizedBoxHT10,
                        const Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BulletPoint(text: 'Unique Quality Of Minerals'),
                              BulletPoint(text: 'BPA Free Bottles'),
                              BulletPoint(text: 'Low Sodium'),
                              BulletPoint(text: 'BPA Free Bottles'),
                              BulletPoint(text: 'Free Home Delivery'),
                            ],
                          ),
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                height: 1,
                                color: greyEDED,
                              ),
                            ),
                            sizedBoxWT10,
                            const Text_Widget(
                              text: "Similar Products",
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: grey5454,
                            ),
                            sizedBoxWT10,
                            Expanded(
                              child: Container(
                                height: 1,
                                color: greyEDED,
                              ),
                            ),
                          ],
                        ),

                        sizedBoxHT15,
                        Consumer<CustomerProvider>(
                            builder: (context1, custPro, _) {
                          return custPro.similarCouponLoader
                              ? const CircularProgressIndicator()
                              : custPro.similarProductCouponsList.isEmpty
                                  ? const Text("No Product Found")
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      physics: const BouncingScrollPhysics(),
                                      itemCount: custPro
                                          .similarProductCouponsList.length,
                                      itemBuilder: (context, index) {
                                        var item = custPro
                                            .similarProductCouponsList[index];
                                        return Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: Container(
                                            width: width,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border:
                                                  Border.all(color: whiteF3F3),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: whiteFFFF,
                                                  offset: Offset(0, -1),
                                                  blurRadius: 16.6,
                                                ),
                                              ],
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  height: height / 5.8,
                                                  width: width / 3.5,
                                                  decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                      image: NetworkImage(
                                                          item.couponImage),
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(4),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                          children: [
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          12),
                                                              height: 30,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: const Color(
                                                                    0xFFFFF8E1),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            26),
                                                              ),
                                                              child:
                                                                  const Center(
                                                                child: Text(
                                                                  "10 Gallon Free",
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    color: Color(
                                                                        0xFFD64700),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        const Text_Widget(
                                                          text:
                                                              "28 bottle + Cooler",
                                                          fontSize: 13,
                                                          fontweight:
                                                              FontWeight.w600,
                                                          color: black1111,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                        Text_Widget(
                                                          text: item.couponName,
                                                          fontSize:
                                                              width / 34.45,
                                                          fontweight:
                                                              FontWeight.w400,
                                                          color: const Color(
                                                              0xff1C526A),
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                        RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text:
                                                                    '${item.couponPrice.toString()} AED',
                                                                style:
                                                                    const TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w800,
                                                                  color:
                                                                      black1111,
                                                                ),
                                                              ),
                                                              const TextSpan(
                                                                text:
                                                                    "425 AED ",
                                                                style:
                                                                    TextStyle(
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color:
                                                                      black1111,
                                                                  decoration:
                                                                      TextDecoration
                                                                          .lineThrough,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            height: 10),
                                                        Consumer<
                                                                CustomerProvider>(
                                                            builder: (context,
                                                                custPro, _) {
                                                          return Align(
                                                            alignment: Alignment
                                                                .centerRight,
                                                            child: InkWell(
                                                              onTap: () async {
                                                                SharedPreferences
                                                                    prefs =
                                                                    await SharedPreferences
                                                                        .getInstance();
                                                                String? custId = prefs.getString("customerId");
                                                                String? registerType = prefs.getString("registerType");
                                                                if(custPro.similarCouponLoader){
                                                                  return;
                                                                }
                                                                custPro.fetchSimilarCoupons(item.couponId);
                                                                callNextReplacement(BestOfferScreen(couponData: item,), context);
                                                                // if (custId ==
                                                                //         null ||
                                                                //     custId
                                                                //         .isEmpty) {
                                                                //   custPro
                                                                //       .getAllRegions();
                                                                //   callNext(
                                                                //       RegistrationscreenForCA(),
                                                                //       context);
                                                                // } else {
                                                                //   if (registerType == "TRUE") {
                                                                //     custPro.addEnquiry(
                                                                //       context,
                                                                //       fromWhere: 'coupons',
                                                                //       productName: item.couponName,
                                                                //       offerPrice: item.couponOfferPrice,
                                                                //       productCategory: '',
                                                                //       productId: item.couponId,
                                                                //       productPrice: double.parse(
                                                                //           item.couponPrice.toString()),
                                                                //     );
                                                                //   } else {
                                                                //     custPro.addCustomerPhoneOrder(
                                                                //         context,
                                                                //         productPrice:item.couponPrice,
                                                                //         productId: item.couponId,
                                                                //         productCategory: 'coupons',
                                                                //         offerPrice: item.couponOfferPrice,
                                                                //         productName: item.couponName,
                                                                //     );
                                                                    // callNext(
                                                                    //     const PaymentpageGuestApp(), context);
                                                                  // }
                                                                // }
                                                              },
                                                              child: Container(
                                                                height:
                                                                    height / 22,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color:
                                                                      blue2C3F,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              50),
                                                                ),
                                                                child:
                                                                     const Center(
                                                                  child:
                                                                  Text(
                                                                    'Buy Now',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          16,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        }),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                        }),
                        Container(
                          height: 100,
                        )
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .spaceEvenly, // Adjust spacing between the containers
                    children: [
                      // Go to Cart Container
                      Consumer<CustomerProvider>(
                        builder: (context, subValue, child) {
                          return InkWell(
                            onTap: () async {
                              // if (subValue.buttonText == "Go to Cart") {
                              //   // Navigate to CartpageSubscriber
                              //   Navigator.of(context).push(
                              //     MaterialPageRoute(builder: (context) => Cartpage()),
                              //   );
                              // } else {
                              //   // Show the dialog with the GIF
                              //   showDialog(
                              //     context: context,
                              //     barrierDismissible: false,
                              //     builder: (_) {
                              //       return Center(
                              //         child:
                              //             Image.asset("assets/gif/cartLoading.gif"),
                              //       );
                              //     },
                              //   );
                              //
                              //   Future.delayed(const Duration(seconds: 3), () {
                              //     Navigator.of(context).pop();
                              //     subValue.updateButtonText("Go to Cart");
                              //   });
                              // }
                              SharedPreferences prefs = await SharedPreferences.getInstance();
                              String? custId = prefs.getString("customerId");
                              if (custId == null || custId.isEmpty) {
                                subValue.getAllRegions();
                              callNext(RegistrationscreenForCA(), context);
                              } else{
                                await subValue.addToCart(
                                  productId: couponData.couponId,
                                  productName: couponData.couponName,
                                  productImage: couponData.couponImage,
                                  price: couponData.couponPrice,
                                  offerPrice: couponData.couponPrice,
                                  offerPercentage: 0,
                                  productCategory: "coupons",
                                );
                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (_) {
                                    return Center(
                                      child: Image.asset("assets/gif/cartLoading.gif"),
                                    );
                                  },
                                );
                                // Wait for 2 seconds
                                await Future.delayed(Duration(seconds: 3));

                                // Close Dialog
                                Navigator.of(context).pop();
                              }
                            },
                            child: Container(
                              height: height / 14,
                              width: width / 2,
                              padding: const EdgeInsets.symmetric(
                                  horizontal:
                                      30), // Padding inside the container
                              decoration: BoxDecoration(
                                color: whiteFFFF, // White background
                                borderRadius: BorderRadius.circular(
                                    50), // Rounded corners
                                border: Border.all(
                                    color: whiteFFFF, width: 2), // White border
                              ),
                              child: Center(
                                child: Text_Widget(
                                  // Assuming Text_Widget exists and works properly
                                  text: subValue.buttonText,
                                  color: blue2C3F, // Blue text color
                                  fontSize: 16,
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      // Container(
                      //   height: height / 14,
                      //   width: width / 2.4,
                      //   padding: const EdgeInsets.symmetric(horizontal: 30), // Padding inside the container
                      //   decoration: BoxDecoration(
                      //     color: whiteFFFF, // White background
                      //     borderRadius: BorderRadius.circular(50), // Rounded corners
                      //     border: Border.all(color: whiteFFFF, width: 2), // White border
                      //   ),
                      //   child: Center(
                      //     child: InkWell(
                      //       onTap: () {
                      //         callNext(addToCartGuestApp(), context);
                      //       },
                      //       child: Text_Widget( // Assuming Text_Widget exists and works properly
                      //         text: 'Go to Cart',
                      //         color: blue2C3F, // Blue text color
                      //         fontSize: 16,
                      //         fontweight: FontWeight.w600,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // Buy Now Container
                      Consumer<CustomerProvider>(
                          builder: (context1, custPro, _) {
                        return InkWell(
                            onTap: () async {
                              if(custPro.isEnquiryLoading){
                                return;
                              }
                              SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              String? custId = prefs.getString("customerId");
                              String? registerType =
                                  prefs.getString("registerType");

                              if (custId == null || custId.isEmpty) {
                                custPro.getAllRegions();
                                callNext(RegistrationscreenForCA(), context);
                              } else {
                                if (registerType == "TRUE") {
                                  custPro.addEnquiry(
                                    context,
                                    fromWhere: 'coupons',
                                    productName: couponData.couponName,
                                    offerPrice: double.parse(
                                        couponData.couponPrice.toString()),
                                    productCategory: "coupons",
                                    productId: couponData.couponId,
                                    productPrice: double.parse(
                                        couponData.couponPrice.toString()),
                                    productImage: couponData.couponImage,
                                  );
                                } else {
                                  custPro.addCustomerPhoneOrder(
                                    context,
                                    productPrice:couponData.couponPrice,
                                    productId: couponData.couponId,
                                    productCategory: 'coupons',
                                    offerPrice: couponData.couponPrice,
                                    productName: couponData.couponName,
                                    fromWhere: 'coupons',
                                    productImage: couponData.couponImage,
                                  );
                                  // callNext(
                                  //     const PaymentpageGuestApp(), context);
                                }
                              }
                            },
                            child: RoundedBlueButtonWithLoader(
                                width: width / 2, text: "Buy Now", isLoaderOn: custPro.isEnquiryLoading,));
                      })
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class BestOfferScreenForAccessories extends StatelessWidget {
  MergedProductModel accessoryData;
  BestOfferScreenForAccessories({super.key, required this.accessoryData});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              title: const Text_Widget(
                  text: "Best Offers",
                  fontSize: 18,
                  fontweight: FontWeight.w500),
              centerTitle: true,
              backgroundColor: Colors.grey.withOpacity(0.10),
              leading: InkWell(
                  onTap: () {
                    back(context);
                  },
                  child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
              elevation: 0,
            ),
            Expanded(
              child: Stack(children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        sizedBoxHT10,
                        Container(
                            // padding: EdgeInsets.symmetric(horizontal: 15),
                            //   width: width/3,
                            height: 250,
                            child: Image.network(
                              accessoryData.productImage,
                              fit: BoxFit.fitHeight,
                            )),
                        sizedBoxHT8,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Column
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${accessoryData.offerPrice.toString()} AED",
                                  style: const TextStyle(
                                    fontSize: 29,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Buy 56 Bottle ${accessoryData.offerPrice} AED",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  height: height / 20,
                                  width: width / 4,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFF8E1),
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "Add-One",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFFD64700),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  "8 FIVE GALLON +",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                const Text(
                                  "DISPENSER FREE",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxWT20,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  FittedBox(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      height: 55,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(26),
                                        border: Border.all(
                                            color: const Color(0xFFEBEBEB)),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x1F000000),
                                            offset: Offset(0, -1),
                                            blurRadius: 16.6,
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Text(
                                              "Quantity",
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                            ),
                                            sizedBoxWT20,
                                            Consumer<CustomerProvider>(builder:
                                                (context, custController,
                                                    child) {
                                              return Row(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      custController
                                                          .decrement();
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      decoration: BoxDecoration(
                                                          color: blue8ED0,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20)),
                                                      child: const Center(
                                                          child: Icon(
                                                              Icons.remove,
                                                              color: Colors
                                                                  .white)),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    "${custController.quantityController}",
                                                    style: const TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  GestureDetector(
                                                    onTap: () {
                                                      custController
                                                          .increment();
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      width: 25,
                                                      decoration: BoxDecoration(
                                                          color: blue8ED0,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20)),
                                                      child: const Center(
                                                          child: Icon(Icons.add,
                                                              color: Colors
                                                                  .white)),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            })
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // Description Text
                        // Text(
                        //   "The perfect combination of a durable, reusable five-gallon water bottle and a sleek, compact mini water dispenser, designed to provide a convenient, eco-friendly, and space-saving solution for accessing fresh, clean drinking water, whether at home, in the office, or on the go.",
                        //   style: const TextStyle(
                        //     fontSize: 12,
                        //     fontWeight: FontWeight.w400,
                        //     color: Colors.black,
                        //   ),
                        //   textAlign: TextAlign.justify,
                        // ),
                        // Description Text
                        Align(
                          // alignment: AlignmentGeometry.centerLeft,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            accessoryData.productDescription,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ),
                        sizedBoxHT10,
                        const Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BulletPoint(text: 'Unique Quality Of Minerals'),
                              BulletPoint(text: 'BPA Free Bottles'),
                              BulletPoint(text: 'Low Sodium'),
                              BulletPoint(text: 'BPA Free Bottles'),
                              BulletPoint(text: 'Free Home Delivery'),
                            ],
                          ),
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                height: 1,
                                color: greyEDED,
                              ),
                            ),
                            sizedBoxWT10,
                            const Text_Widget(
                              text: "Similar Products",
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: grey5454,
                            ),
                            sizedBoxWT10,
                            Expanded(
                              child: Container(
                                height: 1,
                                color: greyEDED,
                              ),
                            ),
                          ],
                        ),

                        sizedBoxHT15,
                        Consumer<CustomerProvider>(
                            builder: (context1, custPro, _) {
                          return custPro.similarAccessoriesLoader
                              ? const CircularProgressIndicator()
                              : custPro.similarAccessoriesList.isEmpty
                                  ? const Text("No Product Found")
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      physics: const BouncingScrollPhysics(),

                                      itemCount:
                                          custPro.similarAccessoriesList.length,
                                      itemBuilder: (context, index) {
                                        var item = custPro
                                            .similarAccessoriesList[index];

                                        return Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: Container(
                                            width: width,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border:
                                                  Border.all(color: whiteF3F3),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: whiteFFFF,
                                                  offset: Offset(0, -1),
                                                  blurRadius: 16.6,
                                                ),
                                              ],
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  height: height / 5.8,
                                                  width: width / 3.5,
                                                  decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                      image: NetworkImage(
                                                          item.productImage),
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(4),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                          children: [
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          12),
                                                              height: 30,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: const Color(
                                                                    0xFFFFF8E1),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            26),
                                                              ),
                                                              child:
                                                                  const Center(
                                                                child: Text(
                                                                  "10 Gallon Free",
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    color: Color(
                                                                        0xFFD64700),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        const Text_Widget(
                                                          text:
                                                              "28 bottle + Cooler",
                                                          fontSize: 13,
                                                          fontweight:
                                                              FontWeight.w600,
                                                          color: black1111,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                        Text_Widget(
                                                          text:
                                                              item.productName,
                                                          fontSize:
                                                              width / 34.45,
                                                          fontweight:
                                                              FontWeight.w400,
                                                          color: const Color(
                                                              0xff1C526A),
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                        RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text:
                                                                    '${item.offerPrice.toString()} AED',
                                                                style:
                                                                    const TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w800,
                                                                  color:
                                                                      black1111,
                                                                ),
                                                              ),
                                                              const TextSpan(
                                                                text:
                                                                    "425 AED ",
                                                                style:
                                                                    TextStyle(
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color:
                                                                      black1111,
                                                                  decoration:
                                                                      TextDecoration
                                                                          .lineThrough,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            height: 10),
                                                        Consumer<
                                                                CustomerProvider>(
                                                            builder: (context,
                                                                custPro, _) {
                                                          return Align(
                                                            alignment: Alignment
                                                                .centerRight,
                                                            child: InkWell(
                                                              onTap: () async {
                                                                SharedPreferences
                                                                    prefs =
                                                                    await SharedPreferences
                                                                        .getInstance();
                                                                String? custId = prefs.getString("customerId");
                                                                String? registerType = prefs.getString("registerType");
                                                                String? region = prefs.getString("region");
                                                                custPro.fetchSimilarAccessories(item.productId);
                                                                callNextReplacement(BestOfferScreenForAccessories(accessoryData: item,), context);
                                                                // if (custId ==
                                                                //         null ||
                                                                //     custId
                                                                //         .isEmpty) {
                                                                //   custPro
                                                                //       .getAllRegions();
                                                                //   callNext(
                                                                //       RegistrationscreenForCA(),
                                                                //       context);
                                                                // } else {
                                                                //   if (registerType == "TRUE") {
                                                                //     custPro.addEnquiry(
                                                                //       context,
                                                                //       fromWhere: 'products',
                                                                //       productName: item.productName,
                                                                //       offerPrice: double.parse(
                                                                //           item.offerPrice.toString()),
                                                                //       productCategory: item.productCategory,
                                                                //       productId: item.productId,
                                                                //       productPrice: double.parse(item.price.toString()),
                                                                //     );
                                                                //   } else {
                                                                //     custPro.addCustomerPhoneOrder(
                                                                //       context,
                                                                //       productPrice:item.price,
                                                                //       productId: item.productId,
                                                                //       productCategory: item.productCategory,
                                                                //       offerPrice: item.offerPrice,
                                                                //       productName: item.productName,
                                                                //     );
                                                                    // callNext(
                                                                    //     const PaymentpageGuestApp(), context);
                                                                //   }
                                                                // }
                                                              },
                                                              child: Container(
                                                                height:
                                                                    height / 22,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color:
                                                                      blue2C3F,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              50),
                                                                ),
                                                                child:
                                                                     const Center(
                                                                  child: Text(
                                                                    'Buy Now',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          16,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        }),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                        }),
                        Container(
                          height: 100,
                        )
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .spaceEvenly, // Adjust spacing between the containers
                    children: [
                      // Go to Cart Container
                      Consumer<CustomerProvider>(
                        builder: (context, custPro, child) {
                          return InkWell(
                            onTap: () async {
                              // if (subValue.buttonText == "Go to Cart") {
                              //   // Navigate to CartpageSubscriber
                              //   Navigator.of(context).push(
                              //     MaterialPageRoute(builder: (context) => Cartpage()),
                              //   );
                              // } else {
                              //   // Show the dialog with the GIF
                              //   showDialog(
                              //     context: context,
                              //     barrierDismissible: false,
                              //     builder: (_) {
                              //       return Center(
                              //         child:
                              //             Image.asset("assets/gif/cartLoading.gif"),
                              //       );
                              //     },
                              //   );
                              //
                              //   Future.delayed(const Duration(seconds: 3), () {
                              //     Navigator.of(context).pop();
                              //     subValue.updateButtonText("Go to Cart");
                              //   });
                              // }
                              SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              String? custId = prefs.getString("customerId");

                              if (custId == null || custId.isEmpty) {
                                custPro.getAllRegions();
                                callNext(RegistrationscreenForCA(), context);
                                return;
                              } else {
                                await custPro.addToCart(
                                  productId: accessoryData.productId,
                                  productName: accessoryData.productName,
                                  productImage: accessoryData.productImage,
                                  price: accessoryData.price,
                                  offerPrice: accessoryData.offerPrice,
                                  offerPercentage:
                                      accessoryData.offerPercentage,
                                  productCategory:
                                      accessoryData.productCategory,
                                );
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
                                await Future.delayed(const Duration(seconds: 3));

                                // Close Dialog
                                Navigator.of(context).pop();
                                finish(context);
                              }
                            },
                            child: Container(
                              height: height / 14,
                              width: width / 2.1,
                              padding: const EdgeInsets.symmetric(
                                  horizontal:
                                      30), // Padding inside the container
                              decoration: BoxDecoration(
                                color: whiteFFFF, // White background
                                borderRadius: BorderRadius.circular(
                                    50), // Rounded corners
                                border: Border.all(
                                    color: whiteFFFF, width: 2), // White border
                              ),
                              child: Center(
                                child: Text_Widget(
                                  // Assuming Text_Widget exists and works properly
                                  text: custPro.buttonText,
                                  color: blue2C3F, // Blue text color
                                  fontSize: 16,
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      // Container(
                      //   height: height / 14,
                      //   width: width / 2.4,
                      //   padding: const EdgeInsets.symmetric(horizontal: 30), // Padding inside the container
                      //   decoration: BoxDecoration(
                      //     color: whiteFFFF, // White background
                      //     borderRadius: BorderRadius.circular(50), // Rounded corners
                      //     border: Border.all(color: whiteFFFF, width: 2), // White border
                      //   ),
                      //   child: Center(
                      //     child: InkWell(
                      //       onTap: () {
                      //         callNext(addToCartGuestApp(), context);
                      //       },
                      //       child: Text_Widget( // Assuming Text_Widget exists and works properly
                      //         text: 'Go to Cart',
                      //         color: blue2C3F, // Blue text color
                      //         fontSize: 16,
                      //         fontweight: FontWeight.w600,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // Buy Now Container
                      Consumer<CustomerProvider>(
                          builder: (context, custPro, _) {
                        return InkWell(
                            onTap: () async {
                              if(custPro.isEnquiryLoading){
                                return;
                              }
                              SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              String? custId = prefs.getString("customerId");
                              String? registerType = prefs.getString("registerType");

                              if (custId == null || custId.isEmpty) {
                                custPro.getAllRegions();
                                callNext(RegistrationscreenForCA(), context);
                              } else {
                                if (registerType == "TRUE") {
                                  custPro.addEnquiry(
                                    context,
                                    fromWhere: 'products',
                                    productName: accessoryData.productName,
                                    offerPrice: double.parse(
                                        accessoryData.offerPrice.toString()),
                                    productCategory: accessoryData.productCategory,
                                    productId: accessoryData.productId,
                                    productPrice: double.parse(accessoryData.price.toString()),
                                    productImage: accessoryData.productImage,
                                  );
                                } else {
                                  custPro.addCustomerPhoneOrder(
                                    context,
                                    productPrice:accessoryData.price,
                                    productId: accessoryData.productId,
                                    productCategory: accessoryData.productCategory,
                                    offerPrice: accessoryData.offerPrice,
                                    productName: accessoryData.productName,
                                    fromWhere: 'products',
                                    productImage: accessoryData.productImage,
                                  );
                                  // callNext(
                                  //     const PaymentpageGuestApp(), context);
                                }
                              }
                            },
                            child: RoundedBlueButtonWithLoader(
                                width: width / 2.1, text: "Buy Now", isLoaderOn: custPro.isEnquiryLoading,));
                      })
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class BestOfferScreenForPetBottles extends StatelessWidget {
  MergedProductModel petBottleData;
  BestOfferScreenForPetBottles({super.key, required this.petBottleData});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              title: const Text_Widget(
                  text: "Best Offers",
                  fontSize: 18,
                  fontweight: FontWeight.w500),
              centerTitle: true,
              backgroundColor: Colors.grey.withOpacity(0.10),
              leading: InkWell(
                  onTap: () {
                    back(context);
                  },
                  child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
              elevation: 0,
            ),
            Expanded(
              child: Stack(children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        sizedBoxHT10,
                        Container(
                            // padding: EdgeInsets.symmetric(horizontal: 15),
                            //   width: width/3,
                            height: 250,
                            child: Image.network(
                              petBottleData.productImage,
                              fit: BoxFit.fitHeight,
                            )),
                        sizedBoxHT8,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Column
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${petBottleData.offerPrice.toString()} AED",
                                  style: const TextStyle(
                                    fontSize: 29,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Buy 56 Bottle ${petBottleData.offerPrice} AED",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  height: height / 20,
                                  width: width / 4,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFF8E1),
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "Add-One",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFFD64700),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  "8 FIVE GALLON +",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                const Text(
                                  "DISPENSER FREE",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxWT20,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  FittedBox(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      height: 55,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(26),
                                        border: Border.all(
                                            color: const Color(0xFFEBEBEB)),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x1F000000),
                                            offset: Offset(0, -1),
                                            blurRadius: 16.6,
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Text(
                                              "Quantity",
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                            ),
                                            sizedBoxWT20,
                                            Consumer<CustomerProvider>(builder:
                                                (context, custController,
                                                    child) {
                                              return Row(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      custController
                                                          .decrement();
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      decoration: BoxDecoration(
                                                          color: blue8ED0,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20)),
                                                      child: const Center(
                                                          child: Icon(
                                                              Icons.remove,
                                                              color: Colors
                                                                  .white)),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    "${custController.quantityController}",
                                                    style: const TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  GestureDetector(
                                                    onTap: () {
                                                      custController
                                                          .increment();
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      width: 25,
                                                      decoration: BoxDecoration(
                                                          color: blue8ED0,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20)),
                                                      child: const Center(
                                                          child: Icon(Icons.add,
                                                              color: Colors
                                                                  .white)),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            })
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // Description Text
                        // Text(
                        //   "The perfect combination of a durable, reusable five-gallon water bottle and a sleek, compact mini water dispenser, designed to provide a convenient, eco-friendly, and space-saving solution for accessing fresh, clean drinking water, whether at home, in the office, or on the go.",
                        //   style: const TextStyle(
                        //     fontSize: 12,
                        //     fontWeight: FontWeight.w400,
                        //     color: Colors.black,
                        //   ),
                        //   textAlign: TextAlign.justify,
                        // ),
                        // Description Text
                        Align(
                          // alignment: AlignmentGeometry.centerLeft,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            petBottleData.productDescription,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ),
                        sizedBoxHT10,
                        const Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BulletPoint(text: 'Unique Quality Of Minerals'),
                              BulletPoint(text: 'BPA Free Bottles'),
                              BulletPoint(text: 'Low Sodium'),
                              BulletPoint(text: 'BPA Free Bottles'),
                              BulletPoint(text: 'Free Home Delivery'),
                            ],
                          ),
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Container(
                                height: 1,
                                color: greyEDED,
                              ),
                            ),
                            sizedBoxWT10,
                            const Text_Widget(
                              text: "Similar Products",
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: grey5454,
                            ),
                            sizedBoxWT10,
                            Expanded(
                              child: Container(
                                height: 1,
                                color: greyEDED,
                              ),
                            ),
                          ],
                        ),

                        sizedBoxHT15,
                        Consumer<CustomerProvider>(
                            builder: (context1, custPro, _) {
                          return custPro.similarPetBottlesLoader
                              ? const CircularProgressIndicator()
                              : custPro.similarPetBottlesList.isEmpty
                                  ? const Text("No Product Found")
                                  : ListView.builder(
                                      shrinkWrap: true,
                                      physics: const BouncingScrollPhysics(),
                                      itemCount:
                                          custPro.similarPetBottlesList.length,
                                      itemBuilder: (context, index) {
                                        var item = custPro
                                            .similarPetBottlesList[index];
                                        return Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: Container(
                                            width: width,
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border:
                                                  Border.all(color: whiteF3F3),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: whiteFFFF,
                                                  offset: Offset(0, -1),
                                                  blurRadius: 16.6,
                                                ),
                                              ],
                                            ),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Container(
                                                  height: height / 5.8,
                                                  width: width / 6,
                                                  decoration: BoxDecoration(
                                                    image: DecorationImage(
                                                      image: NetworkImage(
                                                        item.productImage,
                                                      ),
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(4),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                          children: [
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                      horizontal:
                                                                          12),
                                                              height: 30,
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: const Color(
                                                                    0xFFFFF8E1),
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            26),
                                                              ),
                                                              child:
                                                                  const Center(
                                                                child: Text(
                                                                  "10 Gallon Free",
                                                                  style:
                                                                      TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w400,
                                                                    color: Color(
                                                                        0xFFD64700),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        const Text_Widget(
                                                          text:
                                                              "28 bottle + Cooler",
                                                          fontSize: 13,
                                                          fontweight:
                                                              FontWeight.w600,
                                                          color: black1111,
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                        Text_Widget(
                                                          text:
                                                              item.productName,
                                                          fontSize:
                                                              width / 34.45,
                                                          fontweight:
                                                              FontWeight.w400,
                                                          color: const Color(
                                                              0xff1C526A),
                                                          textOverflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                        ),
                                                        RichText(
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text:
                                                                    '${item.offerPrice.toString()} AED',
                                                                style:
                                                                    const TextStyle(
                                                                  fontSize: 18,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w800,
                                                                  color:
                                                                      black1111,
                                                                ),
                                                              ),
                                                              const TextSpan(
                                                                text:
                                                                    "425 AED ",
                                                                style:
                                                                    TextStyle(
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  color:
                                                                      black1111,
                                                                  decoration:
                                                                      TextDecoration
                                                                          .lineThrough,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            height: 10),
                                                        Consumer<
                                                                CustomerProvider>(
                                                            builder: (context,
                                                                custPro, _) {
                                                          return Align(
                                                            alignment: Alignment
                                                                .centerRight,
                                                            child: InkWell(
                                                              onTap: () async {
                                                                SharedPreferences
                                                                    prefs =
                                                                    await SharedPreferences
                                                                        .getInstance();
                                                                String? custId = prefs.getString("customerId");
                                                                String? registerType = prefs.getString("registerType");
                                                                String? region = prefs.getString("region");
                                                                if(custPro.similarPetBottlesLoader){
                                                                  return;
                                                                }
                                                                custPro.fetchSimilarPetBottles(item.productId);
                                                                callNextReplacement(BestOfferScreenForPetBottles(petBottleData: item,), context);
                                                                // if (custId ==
                                                                //         null ||
                                                                //     custId
                                                                //         .isEmpty) {
                                                                //   custPro
                                                                //       .getAllRegions();
                                                                //   callNext(
                                                                //       RegistrationscreenForCA(),
                                                                //       context);
                                                                // } else {
                                                                //   if (registerType == "TRUE") {
                                                                //     custPro.addEnquiry(
                                                                //       context,
                                                                //       fromWhere: 'products',
                                                                //       productName: item.productName,
                                                                //       offerPrice: double.parse(
                                                                //           item.offerPrice.toString()),
                                                                //       productCategory: item.productCategory,
                                                                //       productId: item.productId,
                                                                //       productPrice: double.parse(item.price.toString()),
                                                                //     );
                                                                //   } else {
                                                                //     custPro.addCustomerPhoneOrder(
                                                                //       context,
                                                                //       productPrice:item.price,
                                                                //       productId: item.productId,
                                                                //       productCategory: item.productCategory,
                                                                //       offerPrice: item.offerPrice,
                                                                //       productName: item.productName,
                                                                //     );
                                                                    // callNext(
                                                                    //     const PaymentpageGuestApp(), context);
                                                                //   }
                                                                // }
                                                              },
                                                              child: Container(
                                                                height:
                                                                    height / 22,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color:
                                                                      blue2C3F,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              50),
                                                                ),
                                                                child:
                                                                     const Center(
                                                                  child: Text(
                                                                    'Buy Now',
                                                                    style:
                                                                        TextStyle(
                                                                      color: Colors
                                                                          .white,
                                                                      fontSize:
                                                                          16,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          );
                                                        }),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                    );
                        }),
                        Container(
                          height: 100,
                        )
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .spaceEvenly, // Adjust spacing between the containers
                    children: [
                      // Go to Cart Container
                      Consumer<CustomerProvider>(
                        builder: (context, subValue, child) {
                          return InkWell(
                            onTap: () {
                              // if (subValue.buttonText == "Go to Cart") {
                              //   // Navigate to CartpageSubscriber
                              //   Navigator.of(context).push(
                              //     MaterialPageRoute(builder: (context) => Cartpage()),
                              //   );
                              // } else {
                              //   // Show the dialog with the GIF
                              //   showDialog(
                              //     context: context,
                              //     barrierDismissible: false,
                              //     builder: (_) {
                              //       return Center(
                              //         child:
                              //             Image.asset("assets/gif/cartLoading.gif"),
                              //       );
                              //     },
                              //   );
                              //
                              //   Future.delayed(const Duration(seconds: 3), () {
                              //     Navigator.of(context).pop();
                              //     subValue.updateButtonText("Go to Cart");
                              //   });
                              // }
                              subValue.getAllRegions();
                              callNext(RegistrationscreenForCA(), context);
                            },
                            child: Container(
                              height: height / 14,
                              width: width / 2.1,
                              padding: const EdgeInsets.symmetric(
                                  horizontal:
                                      30), // Padding inside the container
                              decoration: BoxDecoration(
                                color: whiteFFFF, // White background
                                borderRadius: BorderRadius.circular(
                                    50), // Rounded corners
                                border: Border.all(
                                    color: whiteFFFF, width: 2), // White border
                              ),
                              child: Center(
                                child: Text_Widget(
                                  // Assuming Text_Widget exists and works properly
                                  text: subValue.buttonText,
                                  color: blue2C3F, // Blue text color
                                  fontSize: 16,
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      // Container(
                      //   height: height / 14,
                      //   width: width / 2.4,
                      //   padding: const EdgeInsets.symmetric(horizontal: 30), // Padding inside the container
                      //   decoration: BoxDecoration(
                      //     color: whiteFFFF, // White background
                      //     borderRadius: BorderRadius.circular(50), // Rounded corners
                      //     border: Border.all(color: whiteFFFF, width: 2), // White border
                      //   ),
                      //   child: Center(
                      //     child: InkWell(
                      //       onTap: () {
                      //         callNext(addToCartGuestApp(), context);
                      //       },
                      //       child: Text_Widget( // Assuming Text_Widget exists and works properly
                      //         text: 'Go to Cart',
                      //         color: blue2C3F, // Blue text color
                      //         fontSize: 16,
                      //         fontweight: FontWeight.w600,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // Buy Now Container
                      Consumer<CustomerProvider>(
                          builder: (context, custPro, _) {
                        return InkWell(
                            onTap: () async {
                              if(custPro.isEnquiryLoading){
                                return;
                              }
                              SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              String? custId = prefs.getString("customerId");
                              String? registerType = prefs.getString("registerType");

                              if (custId == null || custId.isEmpty) {
                                custPro.getAllRegions();
                                callNext(RegistrationscreenForCA(), context);
                              } else {
                                if (registerType == "TRUE") {
                                  custPro.addEnquiry(
                                    context,
                                    fromWhere: 'products',
                                    productName: petBottleData.productName,
                                    offerPrice: double.parse(
                                        petBottleData.offerPrice.toString()),
                                    productCategory: petBottleData.productCategory,
                                    productId: petBottleData.productId,
                                    productPrice: double.parse(petBottleData.price.toString()),
                                    productImage: petBottleData.productImage,
                                  );
                                } else {
                                  custPro.addCustomerPhoneOrder(
                                    context,
                                    productPrice:petBottleData.price,
                                    productId: petBottleData.productId,
                                    productCategory: petBottleData.productCategory,
                                    offerPrice: petBottleData.offerPrice,
                                    productName: petBottleData.productName,
                                    fromWhere: 'products',
                                    productImage: petBottleData.productImage,
                                  );
                                  // callNext(
                                  //     const PaymentpageGuestApp(), context);
                                }
                              }
                            },
                            child: RoundedBlueButtonWithLoader(
                                width: width / 2.1, text: "Buy Now", isLoaderOn: custPro.isEnquiryLoading,));
                      })
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class BestOfferScreenForFiveGallon extends StatelessWidget {
  MergedProductModel accessoryData;
  BestOfferScreenForFiveGallon({super.key, required this.accessoryData});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              title: const Text_Widget(
                  text: "Best Offers",
                  fontSize: 18,
                  fontweight: FontWeight.w500),
              centerTitle: true,
              backgroundColor: Colors.grey.withOpacity(0.10),
              leading: InkWell(
                  onTap: () {
                    back(context);
                  },
                  child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
              elevation: 0,
            ),
            Expanded(
              child: Stack(children: [
                SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      children: [
                        sizedBoxHT10,
                        // Container(
                        //   // padding: EdgeInsets.symmetric(horizontal: 15),
                        //   //   width: width/3,
                        //     height: 250,
                        //     child: Image.network(accessoryData.productImage,fit: BoxFit.fitHeight,)),
                        Stack(
                          children: [
                            // Gradient background container
                            Container(
                              height: height / 2.8,
                              width: width,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                ),
                              ),
                              child: Image.asset(
                                "assets/watterbackground.png",
                                fit: BoxFit.fill,
                              ),
                            ),

                            // Price text in the top-right corner
                            Positioned(
                              bottom: 1,
                              right: 0,
                              left: 0,
                              child: Container(
                                  // padding: EdgeInsets.symmetric(horizontal: 15),
                                  width: width,
                                  height: height / 3.3,
                                  child: Image.network(
                                    accessoryData.productImage,
                                    fit: BoxFit.fitHeight,
                                  )),
                            ),
                            Positioned(
                              top: 10, // Adjust top positioning
                              right: 10, // Adjust right positioning
                              child: Text_Widget(
                                text:
                                    "${accessoryData.offerPrice.toString()} AED",
                                color: Colors.white,
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT8,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Column
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${accessoryData.offerPrice.toString()} AED",
                                  style: const TextStyle(
                                    fontSize: 29,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Buy 56 Bottle ${accessoryData.offerPrice} AED",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  height: height / 20,
                                  width: width / 4,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFF8E1),
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                  child: const Center(
                                    child: Text(
                                      "Add-One",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xFFD64700),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                const Text(
                                  "8 FIVE GALLON +",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                                const Text(
                                  "DISPENSER FREE",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxWT20,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  FittedBox(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      height: 55,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(26),
                                        border: Border.all(
                                            color: const Color(0xFFEBEBEB)),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x1F000000),
                                            offset: Offset(0, -1),
                                            blurRadius: 16.6,
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            const Text(
                                              "Quantity",
                                              style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                            ),
                                            sizedBoxWT20,
                                            Consumer<CustomerProvider>(builder:
                                                (context, custController,
                                                    child) {
                                              return Row(
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      custController
                                                          .decrement();
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      decoration: BoxDecoration(
                                                          color: blue8ED0,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20)),
                                                      child: const Center(
                                                          child: Icon(
                                                              Icons.remove,
                                                              color: Colors
                                                                  .white)),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    "${custController.quantityController}",
                                                    style: const TextStyle(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  GestureDetector(
                                                    onTap: () {
                                                      custController
                                                          .increment();
                                                    },
                                                    child: Container(
                                                      height: 25,
                                                      width: 25,
                                                      decoration: BoxDecoration(
                                                          color: blue8ED0,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20)),
                                                      child: const Center(
                                                          child: Icon(Icons.add,
                                                              color: Colors
                                                                  .white)),
                                                    ),
                                                  ),
                                                ],
                                              );
                                            })
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // Description Text
                        // Text(
                        //   "The perfect combination of a durable, reusable five-gallon water bottle and a sleek, compact mini water dispenser, designed to provide a convenient, eco-friendly, and space-saving solution for accessing fresh, clean drinking water, whether at home, in the office, or on the go.",
                        //   style: const TextStyle(
                        //     fontSize: 12,
                        //     fontWeight: FontWeight.w400,
                        //     color: Colors.black,
                        //   ),
                        //   textAlign: TextAlign.justify,
                        // ),
                        // Description Text
                        Align(
                          // alignment: AlignmentGeometry.centerLeft,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            accessoryData.productDescription,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ),
                        sizedBoxHT10,
                        const Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              BulletPoint(text: 'Unique Quality Of Minerals'),
                              BulletPoint(text: 'BPA Free Bottles'),
                              BulletPoint(text: 'Low Sodium'),
                              BulletPoint(text: 'BPA Free Bottles'),
                              BulletPoint(text: 'Free Home Delivery'),
                            ],
                          ),
                        ),
                        // sizedBoxHT10,
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.center,
                        //   children: [
                        //     Expanded(
                        //       child: Container(
                        //         height: 1,
                        //         color: greyEDED,
                        //       ),
                        //     ),
                        //     sizedBoxWT10,
                        //     const Text_Widget(
                        //       text: "Similar Products",
                        //       fontSize: 14,
                        //       fontweight: FontWeight.w500,
                        //       color: grey5454,
                        //     ),
                        //     sizedBoxWT10,
                        //     Expanded(
                        //       child: Container(
                        //         height: 1,
                        //         color: greyEDED,
                        //       ),
                        //     ),
                        //   ],
                        // ),
                        //
                        // sizedBoxHT15,
                        // Consumer<CustomerProvider>(
                        //     builder: (context1, custPro, _) {
                        //   return custPro.similarFiveGallonLoader
                        //       ? const CircularProgressIndicator()
                        //       : custPro.similarFiveGallonList.isEmpty
                        //           ? const Text("No Product Found")
                        //           : ListView.builder(
                        //               shrinkWrap: true,
                        //               physics: const BouncingScrollPhysics(),
                        //               itemCount:
                        //                   custPro.similarFiveGallonList.length,
                        //               itemBuilder: (context, index) {
                        //                 var item = custPro
                        //                     .similarFiveGallonList[index];
                        //                 return Padding(
                        //                   padding: const EdgeInsets.all(5),
                        //                   child: Container(
                        //                     width: width,
                        //                     decoration: BoxDecoration(
                        //                       color: whiteFFFF,
                        //                       borderRadius:
                        //                           BorderRadius.circular(12),
                        //                       border:
                        //                           Border.all(color: whiteF3F3),
                        //                       boxShadow: const [
                        //                         BoxShadow(
                        //                           color: whiteFFFF,
                        //                           offset: Offset(0, -1),
                        //                           blurRadius: 16.6,
                        //                         ),
                        //                       ],
                        //                     ),
                        //                     child: Row(
                        //                       crossAxisAlignment:
                        //                           CrossAxisAlignment.start,
                        //                       children: [
                        //                         Container(
                        //                           height: height / 6.4,
                        //                           width: width / 3.5,
                        //                           margin: const EdgeInsets.only(
                        //                               top: 5, bottom: 5),
                        //                           decoration: BoxDecoration(
                        //                             image: DecorationImage(
                        //                               image: NetworkImage(
                        //                                   item.productImage),
                        //                               fit: BoxFit.fitHeight,
                        //                             ),
                        //                           ),
                        //                         ),
                        //                         Expanded(
                        //                           child: Padding(
                        //                             padding:
                        //                                 const EdgeInsets.all(4),
                        //                             child: Column(
                        //                               crossAxisAlignment:
                        //                                   CrossAxisAlignment
                        //                                       .start,
                        //                               children: [
                        //                                 Row(
                        //                                   mainAxisAlignment:
                        //                                       MainAxisAlignment
                        //                                           .end,
                        //                                   children: [
                        //                                     Container(
                        //                                       padding:
                        //                                           const EdgeInsets
                        //                                               .symmetric(
                        //                                               horizontal:
                        //                                                   12),
                        //                                       height: 30,
                        //                                       decoration:
                        //                                           BoxDecoration(
                        //                                         color: const Color(
                        //                                             0xFFFFF8E1),
                        //                                         borderRadius:
                        //                                             BorderRadius
                        //                                                 .circular(
                        //                                                     26),
                        //                                       ),
                        //                                       child:
                        //                                           const Center(
                        //                                         child: Text(
                        //                                           "10 Gallon Free",
                        //                                           style:
                        //                                               TextStyle(
                        //                                             fontSize:
                        //                                                 12,
                        //                                             fontWeight:
                        //                                                 FontWeight
                        //                                                     .w400,
                        //                                             color: Color(
                        //                                                 0xFFD64700),
                        //                                           ),
                        //                                         ),
                        //                                       ),
                        //                                     ),
                        //                                   ],
                        //                                 ),
                        //                                 const Text_Widget(
                        //                                   text:
                        //                                       "28 bottle + Cooler",
                        //                                   fontSize: 13,
                        //                                   fontweight:
                        //                                       FontWeight.w600,
                        //                                   color: black1111,
                        //                                   textOverflow:
                        //                                       TextOverflow
                        //                                           .ellipsis,
                        //                                 ),
                        //                                 Text_Widget(
                        //                                   text:
                        //                                       item.productName,
                        //                                   fontSize:
                        //                                       width / 34.45,
                        //                                   fontweight:
                        //                                       FontWeight.w400,
                        //                                   color: const Color(
                        //                                       0xff1C526A),
                        //                                   textOverflow:
                        //                                       TextOverflow
                        //                                           .ellipsis,
                        //                                 ),
                        //                                 RichText(
                        //                                   text: TextSpan(
                        //                                     children: [
                        //                                       TextSpan(
                        //                                         text:
                        //                                             '${item.offerPrice.toString()} AED',
                        //                                         style:
                        //                                             const TextStyle(
                        //                                           fontSize: 18,
                        //                                           fontWeight:
                        //                                               FontWeight
                        //                                                   .w800,
                        //                                           color:
                        //                                               black1111,
                        //                                         ),
                        //                                       ),
                        //                                       const TextSpan(
                        //                                         text:
                        //                                             "425 AED ",
                        //                                         style:
                        //                                             TextStyle(
                        //                                           fontSize: 12,
                        //                                           fontWeight:
                        //                                               FontWeight
                        //                                                   .w400,
                        //                                           color:
                        //                                               black1111,
                        //                                           decoration:
                        //                                               TextDecoration
                        //                                                   .lineThrough,
                        //                                         ),
                        //                                       ),
                        //                                     ],
                        //                                   ),
                        //                                 ),
                        //                                 const SizedBox(
                        //                                     height: 10),
                        //                                 Consumer<
                        //                                         CustomerProvider>(
                        //                                     builder: (context,
                        //                                         custPro, _) {
                        //                                   return Align(
                        //                                     alignment: Alignment
                        //                                         .centerRight,
                        //                                     child: InkWell(
                        //                                       onTap: () async {
                        //                                         SharedPreferences
                        //                                             prefs =
                        //                                             await SharedPreferences
                        //                                                 .getInstance();
                        //                                         String? custId =
                        //                                             prefs.getString(
                        //                                                 "customerId");
                        //                                         String? registerType =  prefs.getString("registerType");
                        //                                         String? region = prefs.getString("region");
                        //
                        //                                         if(custPro.similarFiveGallonLoader){
                        //                                           return;
                        //                                         }
                        //                                         custPro.fetchSimilarFiveGallon(region!,item.productId);
                        //                                         callNextReplacement(BestOfferScreenForFiveGallon(accessoryData: item,), context);
                        //
                        //                                         // if (custId ==
                        //                                         //         null ||
                        //                                         //     custId
                        //                                         //         .isEmpty) {
                        //                                         //   custPro
                        //                                         //       .getAllRegions();
                        //                                         //   callNext(
                        //                                         //       RegistrationscreenForCA(),
                        //                                         //       context);
                        //                                         // } else {
                        //                                         //   if (registerType == "TRUE") {
                        //                                         //     custPro.addEnquiry(
                        //                                         //       context,
                        //                                         //       fromWhere: 'products',
                        //                                         //       productName: item.productName,
                        //                                         //       offerPrice: double.parse(
                        //                                         //           item.offerPrice.toString()),
                        //                                         //       productCategory: item.productCategory,
                        //                                         //       productId: item.productId,
                        //                                         //       productPrice: double.parse(item.price.toString()),
                        //                                         //     );
                        //                                         //   } else {
                        //                                         //     custPro.addCustomerPhoneOrder(
                        //                                         //       context,
                        //                                         //       productPrice:item.price,
                        //                                         //       productId: item.productId,
                        //                                         //       productCategory: item.productCategory,
                        //                                         //       offerPrice: item.offerPrice,
                        //                                         //       productName: item.productName,
                        //                                         //     );
                        //                                             // callNext(
                        //                                             //     const PaymentpageGuestApp(), context);
                        //                                         //   }
                        //                                         // }
                        //                                       },
                        //                                       child: Container(
                        //                                         height:
                        //                                             height / 22,
                        //                                         decoration:
                        //                                             BoxDecoration(
                        //                                           color:
                        //                                               blue2C3F,
                        //                                           borderRadius:
                        //                                               BorderRadius
                        //                                                   .circular(
                        //                                                       50),
                        //                                         ),
                        //                                         child:
                        //                                              const Center(
                        //                                           child: Text(
                        //                                             'Buy Now',
                        //                                             style:
                        //                                                 TextStyle(
                        //                                               color: Colors
                        //                                                   .white,
                        //                                               fontSize:
                        //                                                   16,
                        //                                               fontWeight:
                        //                                                   FontWeight
                        //                                                       .bold,
                        //                                             ),
                        //                                           ),
                        //                                         ),
                        //                                       ),
                        //                                     ),
                        //                                   );
                        //                                 }),
                        //                               ],
                        //                             ),
                        //                           ),
                        //                         ),
                        //                       ],
                        //                     ),
                        //                   ),
                        //                 );
                        //               },
                        //             );
                        // }),
                        Container(
                          height: 100,
                        )
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment
                        .spaceEvenly, // Adjust spacing between the containers
                    children: [
                      // Go to Cart Container
                      Consumer<CustomerProvider>(
                        builder: (context, custPro, child) {
                          return InkWell(
                            onTap: () async {
                              SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              String? custId = prefs.getString("customerId");

                              if (custId == null || custId.isEmpty) {
                                custPro.getAllRegions();
                                callNext(RegistrationscreenForCA(), context);
                                return;
                              } else {
                                await custPro.addToCart(
                                  productId: accessoryData.productId,
                                  productName: accessoryData.productName,
                                  productImage: accessoryData.productImage,
                                  price: accessoryData.price,
                                  offerPrice: accessoryData.offerPrice,
                                  offerPercentage:
                                      accessoryData.offerPercentage,
                                  productCategory:
                                      accessoryData.productCategory,
                                );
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
                                await Future.delayed(const Duration(seconds: 3));

                                // Close Dialog
                                Navigator.of(context).pop();
                                finish(context);
                              }
                            },
                            child: Container(
                              height: height / 14,
                              width: width / 2.1,
                              padding: const EdgeInsets.symmetric(
                                  horizontal:
                                      30), // Padding inside the container
                              decoration: BoxDecoration(
                                color: whiteFFFF, // White background
                                borderRadius: BorderRadius.circular(
                                    50), // Rounded corners
                                border: Border.all(
                                    color: whiteFFFF, width: 2), // White border
                              ),
                              child: Center(
                                child: Text_Widget(
                                  // Assuming Text_Widget exists and works properly
                                  text: custPro.buttonText,
                                  color: blue2C3F, // Blue text color
                                  fontSize: 16,
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      Consumer<CustomerProvider>(
                          builder: (context, custPro, _) {
                        return InkWell(
                            onTap: () async {
                              if(custPro.isEnquiryLoading){
                                return;
                              }
                              SharedPreferences prefs = await SharedPreferences.getInstance();
                              String? custId = prefs.getString("customerId");
                              String? registerType =  prefs.getString("registerType");


                              if (custId == null || custId.isEmpty) {
                                custPro.getAllRegions();
                                callNext(RegistrationscreenForCA(), context);
                              } else {
                                if (registerType == "TRUE") {
                                  custPro.addEnquiry(
                                    context,
                                    fromWhere: 'products',
                                    productName: accessoryData.productName,
                                    offerPrice: double.parse(
                                        accessoryData.offerPrice.toString()),
                                    productCategory: accessoryData.productCategory,
                                    productId: accessoryData.productId,
                                    productPrice: double.parse(accessoryData.price.toString()),
                                    productImage: accessoryData.productImage,
                                  );
                                } else {
                                  custPro.addCustomerPhoneOrder(
                                    context,
                                    productPrice:accessoryData.price,
                                    productId: accessoryData.productId,
                                    productCategory: accessoryData.productCategory,
                                    offerPrice: accessoryData.offerPrice,
                                    productName: accessoryData.productName,
                                    fromWhere: 'products',
                                    productImage: accessoryData.productImage,
                                  );
                                  // callNext(
                                  //     const PaymentpageGuestApp(), context);
                                }
                              }
                            },
                            child: RoundedBlueButtonWithLoader(
                                width: width / 2.1, text: "Buy Now", isLoaderOn: custPro.isEnquiryLoading,));
                      })
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class BulletPoint extends StatelessWidget {
  final String text;

  const BulletPoint({Key? key, required this.text}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 5.0), // Adjust the bullet's position
            child: Icon(
              Icons.circle,
              size: 8,
              color: blue2C3F,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w300,
                color: Colors.black, // Updated to a valid color
              ),
            ),
          ),
        ],
      ),
    );
  }
}
