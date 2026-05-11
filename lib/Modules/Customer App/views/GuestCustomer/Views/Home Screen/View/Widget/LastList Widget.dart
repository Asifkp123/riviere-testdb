import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';

import '../../../../../Login Screen/registrationScreen.dart';
import '../Accessories/Accessories Page.dart';
import '../bestOfferScreen.dart';
import '../hotCoolDispenser.dart';
import '../riviere1.5LtrBittleScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../smallBottle/smallBottleScreen.dart';

// Lists for different price details

final List<String> lastListNames = [
  "Hot & Cool Dispenser",
  "1.5 Litter x 12 Pieces",
];

final List<String> actualPrices = [
  "365",
  "275",
];

final List<String> originalPrices = [
  "400",
  "300",
];

final List<String> offerPercentages = [
  "8.75% off",
  "8.33% off",
];

final List<String> image = [
  "assets/hot_and_cool_dispenser[1].png",
  "assets/emptybottleHo.png",
];
List<Widget> page = [
  HotCoolDispenserScreen(),
  BottleProductDetailsScreenGuestCA(),
];

Widget LastList() {
  return Consumer<CustomerProvider>(
    builder: (context, custPro, _) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          return SizedBox(
            height: width * 0.85,
            child: ListView.builder(
              itemCount: custPro.productPetBottlesAndAccessoriesList.length,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(
                  horizontal: width * 0.02, vertical: width * 0.01),
              itemBuilder: (context, index) {
                var item = custPro.productPetBottlesAndAccessoriesList[index];
                final isInCart = custPro.cartProductIds.contains(item.productId);

                return Container(
                  width: width * 0.48,
                  margin: EdgeInsets.only(right: width * 0.03),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    // borderRadius: BorderRadius.circular(width * 0.03),
                    // boxShadow: [
                    //   BoxShadow(
                    //     color: Colors.black.withOpacity(0.07),
                    //     blurRadius: 10,
                    //     offset: Offset(0, 2),
                    //   ),
                    // ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Cart Icon top-right
                      Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: EdgeInsets.all(width * 0.02),
                          child: InkWell(
                            onTap: () async {
                              if(custPro.addToCartLoader)return;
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
                                    child: Image.asset(
                                        "assets/gif/cartLoading.gif"),
                                  );
                                },
                              );
                              // Wait for 2 seconds
                              await Future.delayed(
                                  const Duration(seconds: 3));

                              if (context.mounted) Navigator.of(context).pop();
                              }
                            },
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
                      // Product Image
                      Expanded(
                        child: Center(
                          child: Padding(
                            padding:
                                EdgeInsets.symmetric(horizontal: width * 0.04),
                            child: Image.network(
                              item.productImage,
                              fit: BoxFit.contain,
                              errorBuilder: (c, e, s) => Image.asset(
                                "assets/galonBottle For Grid.png",
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Product Details
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Product Name
                            Text(
                              item.productName,
                              style: GoogleFonts.poppins(
                                fontSize: width / 28.34,
                                fontWeight: wt400,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: width * 0.01),
                            Text(
                              item.productDescription,
                              style: GoogleFonts.poppins(
                                fontSize: width / 28.34,
                                fontWeight: wt400,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: width * 0.01),
                            // Price Row with dirham icon
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/CustomerApp/dirhamIcon.png',
                                  scale: 4.8,
                                  color: Color(0xff2C3F9D),
                                ),
                                SizedBox(width: 2),
                                Text(
                                  item.offerPrice.toStringAsFixed(2),
                                  style: GoogleFonts.poppins(
                                    fontSize: width * 0.038,
                                    fontWeight: wt600,
                                    color: Color(0xff2C3F9D),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: width * 0.02),
                            // Buy Now Button
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () async {
                                  // SharedPreferences prefs =
                                  //     await SharedPreferences.getInstance();
                                  // String? region = prefs.getString("region");
                                  // custPro.fetchCartProducts();
                                  // if (item.productCategory == "Pet Bottles") {
                                  //   if (custPro.productPetBottlesLoader) return;
                                  //   custPro.fetchPetBottles();
                                  //   callNext(SmallBottleScreen(), context);
                                  // } else {
                                  //   if (custPro.productAccessoriesLoader)
                                  //     return;
                                  //   custPro.fetchAccessories();
                                  //   callNext(AccessoriesPage(), context);
                                  // }
                                  if (item.productCategory == "Pet Bottles") {
                                    custPro.fetchSimilarPetBottles(item.productId);
                                    callNext(
                                        BestOfferScreenForPetBottles(
                                          petBottleData: item,
                                        ),
                                        context);
                                  } else if (item.productCategory == "Others") {
                                    custPro.fetchSimilarOtherProducts(item.productId);
                                    callNext(
                                        BestOfferScreenForOthers(
                                          otherData: item,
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
                                  side: BorderSide(
                                      color: Colors.grey.withOpacity(0.2),
                                      width: 1),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(width * 0.02),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                      vertical: width * 0.02),
                                ),
                                child: Text(
                                  "Buy Now",
                                  style: GoogleFonts.poppins(
                                    fontSize: width * 0.033,
                                    fontWeight: wt600,
                                    color: Color(0xff2C3F9D),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: width * 0.02),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      );
    },
  );
}
