import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';

import '../Accessories/Accessories Page.dart';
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
    builder: (context,custPro,_) {
      return LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxWidth;
          return Container(
            height: width * 0.7,
            child: ListView.builder(
              itemCount: custPro.productPetBottlesAndAccessoriesList.length,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.all(width * 0.02),
              itemBuilder: (context, index) {
                var item = custPro.productPetBottlesAndAccessoriesList[index];
                return InkWell(
                  onTap: () async {
                    SharedPreferences prefs = await SharedPreferences.getInstance();
                    String? region = prefs.getString("region");
                    custPro.fetchCartProducts();
                    if(item.productCategory == "Pet Bottles"){
                    if(custPro.productPetBottlesLoader){
                      return;
                    }
                    custPro.fetchPetBottles();
                    callNext(SmallBottleScreen(), context);
                  }
                  else{
                    if(custPro.productAccessoriesLoader){
                      return;
                    }
                    custPro.fetchAccessories();
                    callNext(AccessoriesPage(), context);
                  }
                  },
                  child: Container(
                    width: width * 0.5,
                    margin: EdgeInsets.only(right: width * 0.02),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(width * 0.03),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Product Image
                        Stack(
                          children: [
                            Center(
                              child: Container(
                                height: width * 0.37,
                                margin: EdgeInsets.symmetric(
                                  vertical: width * 0.05,
                                  horizontal: width * 0.02,
                                ),
                                child: Image.network(
                                 item.productImage,
                                  scale: 4,
                                ),
                              ),
                            ),
                            Positioned(
                              left: width/89.56,
                              bottom: height / 3.80,
                              child: Image.asset(
                                "assets/gif/offer.gif",
                                width: 80,
                                height: 80,
                              ),
                            ),
                          ],
                        ),
                        // Product Details
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: width * 0.02),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Product Name
                              Text(
                                item.productName,
                                style: GoogleFonts.poppins(
                                  fontSize: width/28.34,
                                  fontWeight: wt400,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: width * 0.01),
                              // Original Price and Offer Row
                              Row(
                                children: [
                                  // Current Price
                                  Text(
                                    item.offerPrice.toStringAsFixed(2),
                                    style: GoogleFonts.poppins(
                                      fontSize: width * 0.038,
                                      fontWeight: wt600,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(width: width * 0.02),
                                  Text(
                                    item.price.toStringAsFixed(2),
                                    style: GoogleFonts.poppins(
                                      fontSize: width * 0.035,
                                      color: Colors.grey,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                  SizedBox(width: width * 0.02),
                                  Text(
                                    "${item.offerPercentage.toStringAsFixed(2)}% off",
                                    style: GoogleFonts.poppins(
                                      fontSize: width * 0.035,
                                      color: Color(0xffD64700),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      );
    }
  );
}