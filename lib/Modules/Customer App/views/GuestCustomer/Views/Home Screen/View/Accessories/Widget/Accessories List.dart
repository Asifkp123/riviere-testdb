import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../../Constants/myColors.dart';
import '../../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../../Login Screen/registrationScreen.dart';
import '../../bestOfferScreen.dart';

// List<bool> isItemAdded = [false, false, false, false]; // Track clicked status.

Widget AccessoriesListWidget(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;
  return Consumer<CustomerProvider>(builder: (context1, custPro, _) {
    return custPro.productAccessoriesLoader
        ? SizedBox(
            height: context.height / 2,
            child: Center(child: const CircularProgressIndicator()))
        : custPro.productAccessoriesList.isEmpty
            ? const Text("No Accessories Available")
            : GridView.builder(
                shrinkWrap: true,
                physics: ScrollPhysics(),
                scrollDirection: Axis.vertical,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 300,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: custPro.productAccessoriesList.length,
                itemBuilder: (context, index) {
                  var accessory = custPro.productAccessoriesList[index];
                  final isInCart =
                      custPro.cartProductIds.contains(accessory.productId);

                  return StatefulBuilder(builder: (context, setState) {
                    return InkWell(
                      onTap: () async {
                        SharedPreferences prefs =
                            await SharedPreferences.getInstance();
                        String? region = prefs.getString("region");
                        custPro.fetchSimilarAccessories(accessory.productId);
                        callNext(
                            BestOfferScreenForAccessories(
                              accessoryData: accessory,
                            ),
                            context);
                      },
                      child: Container(
                        margin:
                            EdgeInsets.symmetric(vertical: 8, horizontal: 3),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Image at the top
                            Expanded(
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: CachedNetworkImage(
                                      imageUrl: accessory.productImage,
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
                                            productId: accessory.productId,
                                            productName: accessory.productName,
                                            productImage: accessory.productImage,
                                            price: accessory.price,
                                            offerPrice: accessory.offerPrice,
                                            offerPercentage:
                                                accessory.offerPercentage,
                                            productCategory:
                                                accessory.productCategory,
                                            productPrice: accessory.productPrice,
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
                                            await Future.delayed(
                                                const Duration(seconds: 3));

                                            // Close Dialog
                                            if (context.mounted) {
                                              Navigator.of(context).pop();
                                            }
                                          }

                                          // Change the Icon
                                          // setState(() {
                                          //   isItemAdded[index] = true;
                                          // });
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.white,
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.black
                                                    .withOpacity(0.10),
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
                              padding: EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    accessory.productName,
                                    style: GoogleFonts.poppins(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  sizedBoxHT5,
                                  Text(
                                    accessory.productDescription,
                                    style: GoogleFonts.inter(
                                      fontSize: width / 34.34,
                                      fontWeight: wt400,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  sizedBoxHT5,
                                  // Price, MRP, and Offer
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "${accessory.offerPrice.toString()} AED",
                                        style: GoogleFonts.inter(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ),
                                      Text(
                                        "${accessory.price.toString()} AED",
                                        style: GoogleFonts.inter(
                                          fontSize: width / 34.34,
                                          fontWeight: wt400,
                                          color: Colors.grey,
                                          decoration:
                                              TextDecoration.lineThrough,
                                        ),
                                      ),
                                      Flexible(
                                        child: Text(
                                          "#${accessory.offerPercentage}% off",
                                          style: GoogleFonts.poppins(
                                            fontSize: 10,
                                            fontWeight: wt600,
                                            color: Colors.red,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8),
                                  // "Buy Now" Button
                                  Center(
                                    child: Consumer<CustomerProvider>(
                                        builder: (context, custPro, _) {
                                      return SizedBox(
                                        width: double.infinity,
                                        child: OutlinedButton(
                                          onPressed: () async {
                                            if (custPro.isEnquiryLoading) {
                                              return;
                                            }
                                            // callNext(PaymentpageGuestApp(), context);
                                            SharedPreferences prefs =
                                                await SharedPreferences
                                                    .getInstance();
                                            String? custId =
                                                prefs.getString("customerId");
                                            String? registerType =
                                                prefs.getString("registerType");

                                            if (custId == null ||
                                                custId.isEmpty) {
                                              custPro.getAllRegions();
                                              callNext(
                                                  RegistrationscreenForCA(),
                                                  context);
                                            } else {
                                              if (registerType == "TRUE") {
                                                custPro.addEnquiry(
                                                  context,
                                                  fromWhere: 'specific',
                                                  productName:
                                                      accessory.productName,
                                                  offerPrice: double.parse(
                                                      accessory.offerPrice
                                                          .toString()),
                                                  productCategory:
                                                      accessory.productCategory,
                                                  productId:
                                                      accessory.productId,
                                                  productPrice: double.parse(
                                                      accessory.price
                                                          .toString()),
                                                  productImage:
                                                      accessory.productImage,
                                                );
                                              } else {
                                                custPro.addCustomerPhoneOrder(
                                                  context,
                                                  productPrice: accessory.price,
                                                  productId:
                                                      accessory.productId,
                                                  productCategory:
                                                      accessory.productCategory,
                                                  offerPrice:
                                                      accessory.offerPrice,
                                                  productName:
                                                      accessory.productName,
                                                  fromWhere: 'specific',
                                                  productImage:
                                                      accessory.productImage,
                                                );
                                              }
                                              // else {
                                              // callNext(
                                              //     const PaymentpageGuestApp(), context);
                                              // }
                                            }
                                          },
                                          style: OutlinedButton.styleFrom(
                                            backgroundColor: Colors.white,
                                            side: BorderSide(
                                                color: Colors.grey
                                                    .withOpacity(0.20)),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(28),
                                            ),
                                          ),
                                          child: custPro.isCouponLoading(
                                                  accessory.productId)
                                              ? const SizedBox(
                                                  height: 20,
                                                  width: 20,
                                                  child:
                                                      CircularProgressIndicator(
                                                          strokeWidth: 2,
                                                          color: blue3F9D))
                                              : Text(
                                                  "Buy Now",
                                                  style: GoogleFonts.poppins(
                                                    fontSize: width / 30.45,
                                                    fontWeight: wt600,
                                                    color: blue3F9D,
                                                  ),
                                                ),
                                        ),
                                      );
                                    }),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  });
                },
              );
  });
}
