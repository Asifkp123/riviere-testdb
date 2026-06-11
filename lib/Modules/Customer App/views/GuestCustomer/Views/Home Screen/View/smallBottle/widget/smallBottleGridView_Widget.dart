import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../../Login Screen/registrationScreen.dart';
import '../../bestOfferScreen.dart';

List<String> BottleName = [
  "Riviere 1.5 Ltr x 12 Psc",
  "Riviere 200 ml",
  "Riviere 330 ml",
  "Riviere 500 ml",
];
List<String> BottleCount = [
  "Riviere 1.5 Ltr x 12 Psc",
  "Riviere 200ml x 1 Psc ",
  "Riviere 330ml x 24 Psc ",
  "Riviere 500 ml x 24 pcs ",
];

List<String> Bottleimage = [
  "assets/images/1_5ltr[1] (1).png",
  "assets/images/1_5ltr[1] (1).png",
  "assets/images/1_5ltr[1] (1).png",
  "assets/images/1_5ltr[1] (1).png",
];

List<String> BottlePrice = [
  "10 AED",
  "1 AED",
  "10 AED",
  "310 AED",
];
List<String> BottleOffer = [
  "25% off",
  "20% off",
  "25% off",
  "20% off",
];
List<String> BottleMrp = [
  "11 AED",
  "1.1 AED",
  "12 AED",
  "12 AED",
];
// List<bool> isItemAdded = [false, false, false, false]; // Track clicked status.

Widget SmallBottleViewWidget(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;
  return Consumer<CustomerProvider>(builder: (context, custPro, _) {
    return custPro.productPetBottlesLoader
        ? SizedBox(
            height: context.height / 2,
            child: Center(child: const CircularProgressIndicator()))
        : custPro.productPetBottlesList.isEmpty
            ? const Text("No Small Bottles Available")
            : GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 326,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: custPro.productPetBottlesList.length,
                itemBuilder: (context, index) {
                  var petBottle = custPro.productPetBottlesList[index];
                  final isInCart =
                      custPro.cartProductIds.contains(petBottle.productId);

                  return StatefulBuilder(builder: (context, setState) {
                    return InkWell(
                      onTap: () async {
                        SharedPreferences prefs =
                            await SharedPreferences.getInstance();
                        String? region = prefs.getString("region");
                        if (custPro.similarPetBottlesLoader) {
                          return;
                        }
                        custPro.fetchSimilarPetBottles(petBottle.productId);
                        callNext(
                            BestOfferScreenForPetBottles(
                              petBottleData: petBottle,
                            ),
                            context);
                      },
                      child: Container(
                        margin:
                            EdgeInsets.symmetric(vertical: 4, horizontal: 3),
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
                            sizedBoxHT5,
                            // Image at the top
                            SizedBox(
                              height: height / 5.56,
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: CachedNetworkImage(
                                      imageUrl: petBottle.productImage,
                                      imageBuilder: (context, imageProvider) => Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          image: DecorationImage(
                                            image: imageProvider,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      placeholder: (context, url) => Shimmer.fromColors(
                                        baseColor: Colors.grey.shade300,
                                        highlightColor: Colors.grey.shade100,
                                        child: Container(
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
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
                                          if (custPro.isEnquiryLoading) {
                                            return;
                                          } else {
                                            if (custPro.addToCartLoader) return;
                                            final added = await custPro.addToCart(
                                              context: context,
                                              productId: petBottle.productId,
                                              productName: petBottle.productName,
                                              productImage: petBottle.productImage,
                                              price: petBottle.price,
                                              offerPrice: petBottle.offerPrice,
                                              offerPercentage:
                                                  petBottle.offerPercentage,
                                              productCategory:
                                                  petBottle.productCategory,
                                              productPrice: petBottle.productPrice,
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
                                          }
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
                                  Text_Widget(
                                    text: petBottle.productName,
                                    fontSize: font14,
                                  ),
                                  sizedBoxHT4,
                                  // Text_Widget(text: "Riviere 1.5 Ltr x 12 Psc", fontSize: font12,color: grey5454,),
                                  // sizedBoxHT4,
                                  Text_Widget(
                                    text: petBottle.productDescription,
                                    fontSize: font12,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT4,
                                  // Price, MRP, and Offer
                                  sizedBoxHT4,
                                  FittedBox(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                            child: Row(
                                          children: [
                                            Text_Widget(
                                              text:
                                                  "${petBottle.offerPrice.toString()} AED",
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                            sizedBoxWT3,
                                            Text(
                                              "${petBottle.price.toString()} AED",
                                              style: GoogleFonts.poppins(
                                                  textStyle: TextStyle(
                                                      color: grey9B9B,
                                                      fontSize: 10,
                                                      decoration: TextDecoration
                                                          .lineThrough)),
                                            )
                                          ],
                                        )),
                                        SizedBox(
                                          width: width / 12.45,
                                        ),
                                        SizedBox(
                                            child: Row(
                                          children: [
                                            Text_Widget(
                                              text:
                                                  "${petBottle.offerPercentage.toString()}% off",
                                              fontSize: font13,
                                              color: greenC759,
                                              textOverflow:
                                                  TextOverflow.ellipsis,
                                            ),
                                          ],
                                        )),
                                      ],
                                    ),
                                  ),
                                  // "Buy Now" Button
                                  sizedBoxHT8,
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
                                                      petBottle.productName,
                                                  offerPrice: double.parse(
                                                      petBottle.offerPrice
                                                          .toString()),
                                                  productCategory:
                                                      petBottle.productCategory,
                                                  productId:
                                                      petBottle.productId,
                                                  productPrice: double.parse(
                                                      petBottle.price
                                                          .toString()),
                                                  productImage:
                                                      petBottle.productImage,
                                                );
                                              } else {
                                                custPro.addCustomerPhoneOrder(
                                                  context,
                                                  productPrice: petBottle.price,
                                                  productId:
                                                      petBottle.productId,
                                                  productCategory:
                                                      petBottle.productCategory,
                                                  offerPrice:
                                                      petBottle.offerPrice,
                                                  productName:
                                                      petBottle.productName,
                                                  fromWhere: 'specific',
                                                  productImage:
                                                      petBottle.productImage,
                                                );
                                              }
                                              // else {
                                              //   callNext(
                                              //       const PaymentpageGuestApp(), context);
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
                                                  petBottle.productId)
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
