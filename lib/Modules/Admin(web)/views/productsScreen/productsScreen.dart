import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/productDetailsScreen.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../controllers/dashboardScreenControllerForAdmin.dart';
import 'addProductScreen.dart';

class ProductScreen extends StatelessWidget {
  ProductScreen({super.key});

  List<String> petBottles = [
    'assets/adminImages/petbottle.png',
    'assets/adminImages/petbottle.png',
    'assets/adminImages/petbottle.png',
    'assets/adminImages/petbottle.png',
  ];

  List<String> products = [
    'assets/adminImages/hot&cooldispenser.png',
    'assets/adminImages/miniwaterdispensere.png',
    'assets/adminImages/manualpump.png',
    'assets/adminImages/bottlerack.png',
    'assets/adminImages/tissue.png',
  ];
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Consumer<AdminProvider>(
      builder: (context1,proValue,child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset: const Offset(0, 4), // changes position of shadow
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Text_Widget(
                        text: "Products",
                        fontSize: 22,
                        fontweight: wt500,
                      ),
                      const Spacer(),

            Autocomplete<ProductClass>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text.isEmpty) {
                  return const Iterable<ProductClass>.empty();
                }

                List<ProductClass> allProductsList = [
                  ...proValue.accessoriesList,
                  ...proValue.petBottlesList,
                  ...proValue.fiveGallonList,
                ];

                return allProductsList.where((ProductClass option) {
                  return option.productName
                      .toLowerCase()
                      .contains(textEditingValue.text.toLowerCase());
                });
              },
              displayStringForOption: (ProductClass option) => option.productName,
              fieldViewBuilder: (context, fieldController, focusNode, onFieldSubmitted) {
                return Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Container(
                    width: 180,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(30.0)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: fieldController,
                      focusNode: focusNode,
                      decoration: const InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: 'Search Product',
                        prefixIcon: Padding(
                          padding: EdgeInsets.only(left: 10.0),
                          child: Icon(Icons.search),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(30.0)),
                        ),
                      ),
                    ),
                  ),
                );
              },

                onSelected: (ProductClass selectedProduct) {
                  // clear old selected item.......
                  proValue.clearAddProductField();

                  // Update the category based on selected product
                  proValue.updateCategory(selectedProduct.productCategoryName);

                  // Update the product name and description
                  proValue.productNameController.text = selectedProduct.productName;
                  proValue.productDescriptionController.text = selectedProduct.productDescription;

                  // Get the correct prices based on product category
                  LocationPrices prices;
                  int productIndex;

                  switch(selectedProduct.productCategoryName) {
                    case 'Accessories':
                      productIndex = proValue.accessoriesList.indexWhere((p) => p.productId == selectedProduct.productId);
                      prices = proValue.accessoriesLocationPrices[productIndex];
                      break;
                    case 'Pet Bottles':
                      productIndex = proValue.petBottlesList.indexWhere((p) => p.productId == selectedProduct.productId);
                      prices = proValue.petBottlesLocationPrices[productIndex];
                      break;
                    default: // Five Gallon Bottle......
                      productIndex = proValue.fiveGallonList.indexWhere((p) => p.productId == selectedProduct.productId);
                      prices = proValue.fiveGallonLocationPrices[productIndex];
                      break;
                  }

                  // Create price map for all regions..........
                  Map<String, dynamic> allRegionPrices = {
                    "currentRegionPrice": {
                      "price": prices.dubai.price,
                      "offerPrice": prices.dubai.offerPrice,
                      "offPrice": prices.dubai.offPrice,
                    },
                    "allRegionsPrice": [
                      {
                        "price": prices.dubai.price,
                        "offerPrice": prices.dubai.offerPrice,
                        "offPrice": prices.dubai.offPrice,
                      },
                      {
                        "price": prices.abuDhabi.price,
                        "offerPrice": prices.abuDhabi.offerPrice,
                        "offPrice": prices.abuDhabi.offPrice,
                      },
                      {
                        "price": prices.alAin.price,
                        "offerPrice": prices.alAin.offerPrice,
                        "offPrice": prices.alAin.offPrice,
                      },
                      {
                        "price": prices.sharjah.price,
                        "offerPrice": prices.sharjah.offerPrice,
                        "offPrice": prices.sharjah.offPrice,
                      },
                      {
                        "price": prices.ajman.price,
                        "offerPrice": prices.ajman.offerPrice,
                        "offPrice": prices.ajman.offPrice,
                      }
                    ]
                  };

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailsScreen(
                        productName: selectedProduct.productName,
                        productPrice: allRegionPrices,
                        productCategoryName: selectedProduct.productCategoryName,
                        productId: selectedProduct.productId,
                      ),
                    ),
                  );
                },

              optionsViewBuilder: (context, onSelected, options) {
                return Align(
                  alignment: Alignment.topLeft,
                  child: Material(
                    child: Container(
                      width: 300,
                      height: 140,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color: Colors.white,
                      ),
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: options.length,
                        itemBuilder: (context, index) {
                          List<ProductClass> optionsList = options.toList();
                          return ListTile(
                            title: Text(
                              optionsList[index].productName,
                              style: const TextStyle(color: Colors.black),
                            ),
                            onTap: () {
                              onSelected(optionsList[index]);
                            },
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),



            sizedBoxWT15,
                      PrimaryButton_Widget(
                        text: 'Add Product',
                        fontSize: 19,
                        fontweight: wt500,
                        onPressed: () {
                          proValue.clearAddProductField();
                          proValue.showAddProductScreen();
                          // callNext(AddProductScreen(), context);

                        },
                        height: 50,
                      )
                    ],
                  ),
                ),
                sizedBoxHT16,
                Text_Widget(
                  text: 'Five Gallon Bottle',
                  fontSize: 16,
                  fontweight: wt400,
                  color: Colors.black,
                ),
                sizedBoxHT8,
                SizedBox(
                  height: 220,
                  child: proValue.fiveGallonList.isNotEmpty?
                  ListView.separated(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: proValue.fiveGallonList.length,
                    itemBuilder: (context, index) {
                      final product = proValue.fiveGallonList[index];
                      final prices = proValue.fiveGallonLocationPrices[index];
                      return InkWell(
                        onTap: () {
                          proValue.updateCategory('Five Gallon Bottle');
                          proValue.productNameController.text = product.productName;
                          proValue.productDescriptionController.text=product.productDescription;

                          // price Details pass a map ........
                          Map<String, dynamic> allRegionPricesAccessories = {
                            "currentRegionPrice": {
                              "price": prices.dubai.price,
                              "offerPrice": prices.dubai.offerPrice,
                              "offPrice": prices.dubai.offPrice,
                            },
                            "allRegionsPrice": [
                              {
                                "price": prices.dubai.price,
                                "offerPrice": prices.dubai.offerPrice,
                                "offPrice": prices.dubai.offPrice,
                              },
                              {
                                "price": prices.abuDhabi.price,
                                "offerPrice": prices.abuDhabi.offerPrice,
                                "offPrice": prices.abuDhabi.offPrice,
                              },
                              {
                                "price": prices.alAin.price,
                                "offerPrice": prices.alAin.offerPrice,
                                "offPrice": prices.alAin.offPrice,
                              },
                              {
                                "price": prices.sharjah.price,
                                "offerPrice": prices.sharjah.offerPrice,
                                "offPrice": prices.sharjah.offPrice,
                              },
                              {
                                "price": prices.ajman.price,
                                "offerPrice": prices.ajman.offerPrice,
                                "offPrice": prices.ajman.offPrice,
                              }
                            ]
                          };

                          callNext(ProductDetailsScreen(
                            productCategoryName: 'Five Gallon Bottle',
                            productId: product.productId,
                            productName: product.productName,
                            productPrice: allRegionPricesAccessories,
                          ), context);
                        },
                        child: Productcard(
                          actualPrize: prices.dubai.price,
                          offerPrize: prices.dubai.offerPrice,
                          offerPercent: prices.dubai.offPrice,
                          productName: product.productName,
                          productImage: "assets/adminImages/fivegallon.png",
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(width: 16), // Correct placement
                  ):Text("No data"),

                ),
                sizedBoxHT16,
                Text_Widget(
                  text: 'Pet Bottle',
                  fontSize: 16,
                  fontweight: wt400,
                  color: Colors.black,
                ),
                sizedBoxHT8,
                SizedBox(
                  height: 220,
                  child: proValue.petBottlesList.isNotEmpty?
                  ListView.separated(
                    itemCount: proValue.petBottlesList.length,
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final product = proValue.petBottlesList[index];
                      final prices = proValue.petBottlesLocationPrices[index];


                      return InkWell(
                        onTap: () {
                          proValue.updateCategory('Pet Bottles',);
                          proValue.productNameController.text = product.productName;
                          proValue.productDescriptionController.text=product.productDescription;

                          // price Details pass a map ......
                          Map<String, dynamic> allRegionPricesAccessories = {
                            "currentRegionPrice": {
                              "price": prices.dubai.price,
                              "offerPrice": prices.dubai.offerPrice,
                              "offPrice": prices.dubai.offPrice,
                            },
                            "allRegionsPrice": [
                              {
                                "price": prices.dubai.price,
                                "offerPrice": prices.dubai.offerPrice,
                                "offPrice": prices.dubai.offPrice,
                              },
                              {
                                "price": prices.abuDhabi.price,
                                "offerPrice": prices.abuDhabi.offerPrice,
                                "offPrice": prices.abuDhabi.offPrice,
                              },
                              {
                                "price": prices.alAin.price,
                                "offerPrice": prices.alAin.offerPrice,
                                "offPrice": prices.alAin.offPrice,
                              },
                              {
                                "price": prices.sharjah.price,
                                "offerPrice": prices.sharjah.offerPrice,
                                "offPrice": prices.sharjah.offPrice,
                              },
                              {
                                "price": prices.ajman.price,
                                "offerPrice": prices.ajman.offerPrice,
                                "offPrice": prices.ajman.offPrice,
                              }
                            ]
                          };

                          callNext(ProductDetailsScreen(
                            productCategoryName: 'Pet Bottles',
                            productId: product.productId,
                            productName: product.productName,
                            productPrice: allRegionPricesAccessories,
                          ), context);
                        },
                        child: Productcard(
                          actualPrize: prices.dubai.price,
                          offerPrize: prices.dubai.offerPrice,
                          offerPercent: prices.dubai.offPrice,
                          productName: product.productName,
                          productImage: petBottles[index],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(
                      width: 16,
                    ),
                  ):Text("No data")

                ),
                sizedBoxHT16,
                Text_Widget(
                  text: 'Accessories',
                  fontSize: 16,
                  fontweight: wt400,
                  color: Colors.black,
                ),
                sizedBoxHT8,
                SizedBox(
                  height: 220,
                  child:proValue.accessoriesList.isNotEmpty?
                  ListView.separated(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: proValue.accessoriesList.length,
                    itemBuilder: (context, index) {

                      final product = proValue.accessoriesList[index];
                      final prices = proValue.accessoriesLocationPrices[index];

                      return InkWell(
                        onTap: () {
                          proValue.updateCategory('Accessories');
                          proValue.productNameController.text = product.productName;
                          proValue.productDescriptionController.text=product.productDescription;
                          // price Details pass a map ......
                          Map<String, dynamic> allRegionPricesAccessories = {
                            "currentRegionPrice": {
                              "price": prices.dubai.price,
                              "offerPrice": prices.dubai.offerPrice,
                              "offPrice": prices.dubai.offPrice,
                            },
                            "allRegionsPrice": [
                              {
                                "price": prices.dubai.price,
                                "offerPrice": prices.dubai.offerPrice,
                                "offPrice": prices.dubai.offPrice,
                              },
                              {
                                "price": prices.abuDhabi.price,
                                "offerPrice": prices.abuDhabi.offerPrice,
                                "offPrice": prices.abuDhabi.offPrice,
                              },
                              {
                                "price": prices.alAin.price,
                                "offerPrice": prices.alAin.offerPrice,
                                "offPrice": prices.alAin.offPrice,
                              },
                              {
                                "price": prices.sharjah.price,
                                "offerPrice": prices.sharjah.offerPrice,
                                "offPrice": prices.sharjah.offPrice,
                              },
                              {
                                "price": prices.ajman.price,
                                "offerPrice": prices.ajman.offerPrice,
                                "offPrice": prices.ajman.offPrice,
                              }
                            ]
                          };

                          callNext(ProductDetailsScreen(
                            productCategoryName: 'Accessories',
                            productId: product.productId,
                            productName: product.productName,
                           productPrice: allRegionPricesAccessories,
                          ), context);
                        },
                        child: Productcard(
                          actualPrize: prices.dubai.price,
                          offerPrize: prices.dubai.offerPrice,
                          offerPercent: prices.dubai.offPrice,
                          productName: product.productName,
                          productImage: products[index],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => SizedBox(width: 16), // Correct placement
                  ):Text("No data")
                ),
                  ],
            ),
          ),
        );
      }
    );
  }
}

// class Productcard extends StatelessWidget {
//   const Productcard(
//       {super.key,
//       required this.actualPrize,
//       required this.offerPrize,
//       required this.offerPercent,
//       required this.productName,
//       required this.productImage});
//   final double actualPrize;
//   final double offerPrize;
//   final double offerPercent;
//   final String productName;
//   final String productImage;
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 200,
//       padding: EdgeInsets.symmetric(horizontal: 15, vertical: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 6,
//             spreadRadius: 2,
//           ),
//         ],
//       ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         crossAxisAlignment: CrossAxisAlignment.center,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Image.asset(
//                 '$productImage', // Replace with your image URL
//
//                 scale: 3.5,
//               ),
//             ],
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 '$productName',
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Text(
//                     '${offerPrize.toString()} AED',
//                     style: const TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     '${actualPrize.toString()} AED',
//                     style: TextStyle(
//                       fontSize: 10,
//                       color: Colors.grey,
//                       fontWeight: wt400,
//                       decoration: TextDecoration.lineThrough,
//                     ),
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     '${offerPrize.toString()}% off',
//                     style: const TextStyle(
//                       fontSize: 10,
//                       color: Colors.green,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

class Productcard extends StatelessWidget {
  const Productcard(
      {super.key,
      required this.actualPrize,
      required this.offerPrize,
      required this.offerPercent,
      required this.productName,
      required this.productImage});
  final String actualPrize;
  final String offerPrize;
  final String offerPercent;
  final String productName;
  final String productImage;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                productImage, // Replace with your image URL

                scale: 3.5,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                productName,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    offerPrize,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    actualPrize,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                      fontWeight: wt400,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    offerPrize,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.green,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
