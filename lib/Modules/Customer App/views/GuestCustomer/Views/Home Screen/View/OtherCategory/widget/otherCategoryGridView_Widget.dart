import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../../../Login Screen/registrationScreen.dart';
import '../../bestOfferScreen.dart';

Widget OtherCategoryViewWidget(BuildContext context) {
  double width = MediaQuery.of(context).size.width;
  double height = MediaQuery.of(context).size.height;
  return Consumer<CustomerProvider>(builder: (context, custPro, _) {
    return custPro.otherProductsLoader
        ? SizedBox(
            height: context.height / 2,
            child: Center(child: const CircularProgressIndicator()))
        : custPro.otherProductsList.isEmpty
            ? const Center(child: Text("No Products Available"))
            : GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 326,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: custPro.otherProductsList.length,
                itemBuilder: (context, index) {
                  var item = custPro.otherProductsList[index];
                  final isInCart =
                      custPro.cartProductIds.contains(item.productId);

                  return StatefulBuilder(builder: (context, setState) {
                    return InkWell(
                      onTap: () async {
                        if (custPro.similarOtherProductsLoader) {
                          return;
                        }
                        custPro.fetchSimilarOtherProducts(item.productId);
                        callNext(
                            BestOfferScreenForOthers(
                              otherData: item,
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
                                      imageUrl: item.productImage,
                                      imageBuilder: (context, imageProvider) =>
                                          Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          image: DecorationImage(
                                            image: imageProvider,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      placeholder: (context, url) =>
                                          Shimmer.fromColors(
                                        baseColor: Colors.grey.shade300,
                                        highlightColor: Colors.grey.shade100,
                                        child: Container(
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          const Center(
                                        child: Icon(Icons.error,
                                            color: Colors.grey),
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
                                            final added =
                                                await custPro.addToCart(
                                              context: context,
                                              productId: item.productId,
                                              productName: item.productName,
                                              productImage: item.productImage,
                                              price: item.price,
                                              offerPrice: item.offerPrice,
                                              offerPercentage:
                                                  item.offerPercentage,
                                              productCategory:
                                                  item.productCategory,
                                              productPrice: item.productPrice,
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
                                              // Wait for 3 seconds
                                              await Future.delayed(
                                                  const Duration(seconds: 3));

                                              // Close Dialog
                                              if (context.mounted) {
                                                Navigator.of(context).pop();
                                              }
                                            }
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
                                                    Icons
                                                        .shopping_cart_outlined,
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
                                    text: item.productName,
                                    fontSize: font14,
                                  ),
                                  sizedBoxHT4,
                                  Text_Widget(
                                    text: item.productDescription,
                                    fontSize: font12,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT4,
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
                                                  "${item.offerPrice.toString()} AED",
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                            sizedBoxWT3,
                                            Text(
                                              "${item.price.toString()} AED",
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
                                                  "${item.offerPercentage.toStringAsFixed(0)}% off",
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
                                                  productName: item.productName,
                                                  offerPrice: double.parse(item
                                                      .offerPrice
                                                      .toString()),
                                                  productCategory:
                                                      item.productCategory,
                                                  productId: item.productId,
                                                  productPrice: double.parse(
                                                      item.price.toString()),
                                                  productImage:
                                                      item.productImage,
                                                );
                                              } else {
                                                custPro.addCustomerPhoneOrder(
                                                  context,
                                                  productPrice: item.price,
                                                  productId: item.productId,
                                                  productCategory:
                                                      item.productCategory,
                                                  offerPrice: item.offerPrice,
                                                  productName: item.productName,
                                                  fromWhere: 'specific',
                                                  productImage:
                                                      item.productImage,
                                                );
                                              }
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
                                          child: custPro.isEnquiryLoading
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
