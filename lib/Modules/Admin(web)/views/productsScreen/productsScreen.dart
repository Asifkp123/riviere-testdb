import 'dart:developer';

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
import 'dart:typed_data';
import 'dart:convert';
import '../../controllers/dashboardScreenControllerForAdmin.dart';
import 'addProductScreen.dart';

class ProductScreen extends StatelessWidget {
  String addedByid;
  String addedBynum;
  String addedBy;

  ProductScreen(
      {super.key,
      required this.addedByid,
      required this.addedBynum,
      required this.addedBy});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Consumer<AdminProvider>(builder: (context1, proValue, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
                          ...proValue.spareList,
                          ...proValue.othersList,
                        ];

                        return allProductsList.where((ProductClass option) {
                          return option.productName
                              .toLowerCase()
                              .contains(textEditingValue.text.toLowerCase());
                        });
                      },
                      displayStringForOption: (ProductClass option) =>
                          option.productName,
                      fieldViewBuilder: (context, fieldController, focusNode,
                          onFieldSubmitted) {
                        return Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Container(
                            width: 180,
                            decoration: BoxDecoration(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(30.0)),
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
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                hintText: 'Search Product',
                                prefixIcon: const Padding(
                                  padding: EdgeInsets.only(left: 10.0),
                                  child: Icon(Icons.search),
                                ),
                                suffixIcon: fieldController.text.isNotEmpty
                                    ? IconButton(
                                        icon: Icon(Icons.clear),
                                        onPressed: () {
                                          fieldController.clear();
                                          focusNode.unfocus();
                                        },
                                      )
                                    : null,
                                border: const OutlineInputBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(30.0)),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      // onSelected: (ProductClass selectedProduct) {
                      //   // Update the category based on selected product
                      //   proValue.updateCategory(
                      //       selectedProduct.productCategoryName);
                      //
                      //   // Update the product name and description
                      //   proValue.productNameController.text =
                      //       selectedProduct.productName;
                      //   proValue.productDescriptionController.text =
                      //       selectedProduct.productDescription;
                      //
                      //   // Get the correct prices based on product category
                      //   LocationPrices prices;
                      //   int productIndex;
                      //
                      //   switch (selectedProduct.productCategoryName) {
                      //     case 'Accessories':
                      //       productIndex = proValue.accessoriesList.indexWhere(
                      //           (p) =>
                      //               p.productId == selectedProduct.productId);
                      //       prices = proValue
                      //           .accessoriesLocationPrices[productIndex];
                      //       break;
                      //     case 'Pet Bottles':
                      //       productIndex = proValue.petBottlesList.indexWhere(
                      //           (p) =>
                      //               p.productId == selectedProduct.productId);
                      //       prices =
                      //           proValue.petBottlesLocationPrices[productIndex];
                      //       break;
                      //     default: // Five Gallon Bottle......
                      //       productIndex = proValue.fiveGallonList.indexWhere(
                      //           (p) =>
                      //               p.productId == selectedProduct.productId);
                      //       prices =
                      //           proValue.fiveGallonLocationPrices[productIndex];
                      //       break;
                      //   }
                      //
                      //   // Create price map for all regions..........
                      //   final List<String> regions = proValue.regions;
                      //
                      //   // Create price map for all regions dynamically
                      //   Map<String, dynamic> allRegionPrices = {
                      //     "currentRegionPrice": {
                      //       "price": prices.dubai?.price ?? 0.0,
                      //       "offerPrice": prices.dubai?.offerPrice ?? 0.0,
                      //       "offPrice": prices.dubai?.offPrice ?? 0.0,
                      //     },
                      //     "allRegionsPrice": regions.map((region) {
                      //       final regionPrice = selectedProduct.getPriceForRegion(region);
                      //       return {
                      //         "region": region,
                      //         "price": regionPrice?.price ?? 0.0,
                      //         "offerPrice": regionPrice?.offerPrice ?? 0.0,
                      //         "offPrice": regionPrice?.offPrice ?? 0.0,
                      //       };
                      //     }).toList(),
                      //   };
                      //
                      //   Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => ProductDetailsScreen(
                      //         productName: selectedProduct.productName,
                      //         productPrice: allRegionPrices,
                      //         productCategoryName:
                      //             selectedProduct.productCategoryName,
                      //         productId: selectedProduct.productId,
                      //         productImage: selectedProduct.productImage,
                      //       ),
                      //     ),
                      //   );
                      // },
                      // onSelected: (ProductClass selectedProduct) {
                      //   proValue.updateCategory(
                      //       selectedProduct.productCategoryName);
                      //   proValue.productNameController.text =
                      //       selectedProduct.productName;
                      //   proValue.productDescriptionController.text =
                      //       selectedProduct.productDescription;

                      //   final dubaiPrices =
                      //       selectedProduct.getPriceForRegion("Dubai");
                      //   final List<String> regions = proValue.regions;

                      //   Map<String, dynamic> allRegionPrices = {
                      //     "currentRegionPrice": {
                      //       "price": dubaiPrices?.price ?? 0.0,
                      //       "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                      //       "offPrice": dubaiPrices?.offPrice ?? 0.0,
                      //     },
                      //     "allRegionsPrice": regions.map((region) {
                      //       final regionPrice =
                      //           selectedProduct.getPriceForRegion(region);
                      //       return {
                      //         "region": region,
                      //         "price": regionPrice?.price ?? 0.0,
                      //         "offerPrice": regionPrice?.offerPrice ?? 0.0,
                      //         "offPrice": regionPrice?.offPrice ?? 0.0,
                      //       };
                      //     }).toList(),
                      //   };

                      //   Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (context) => ProductDetailsScreen(
                      //         productName: selectedProduct.productName,
                      //         productPrice: allRegionPrices,
                      //         productCategoryName:
                      //             selectedProduct.productCategoryName,
                      //         productId: selectedProduct.productId,
                      //         productImage: selectedProduct.productImage,
                      //         docId: selectedProduct.docId,
                      //       ),
                      //     ),
                      //   );
                      // },

                      onSelected: (ProductClass selectedProduct) {
                        proValue.updateCategory(
                            selectedProduct.productCategoryName);
                        proValue.productNameController.text =
                            selectedProduct.productName;
                        proValue.productDescriptionController.text =
                            selectedProduct.productDescription;
                        proValue.itemCodeController.text =
                            selectedProduct.itemCode;

                        final dubaiPrices =
                            selectedProduct.getPriceForRegion("Dubai");

                        Map<String, dynamic> allRegionPrices = {
                          "currentRegionPrice": {
                            "price": dubaiPrices?.price ?? 0.0,
                            "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                            "offPrice": dubaiPrices?.offPrice ?? 0.0,
                          },
                          "allRegionsPrice":
                              selectedProduct.regionalPrices.entries
                                  .map((entry) => {
                                        "region": entry.key,
                                        "price": entry.value.price,
                                        "offerPrice": entry.value.offerPrice,
                                        "offPrice": entry.value.offPrice,
                                      })
                                  .toList(),
                        };

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProductDetailsScreen(
                              productName: selectedProduct.productName,
                              productPrice: allRegionPrices,
                              productCategoryName:
                                  selectedProduct.productCategoryName,
                              productId: selectedProduct.productId,
                              productImage: selectedProduct.productImage,
                              docId: selectedProduct.docId,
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
                                  List<ProductClass> optionsList =
                                      options.toList();
                                  return ListTile(
                                    title: Text(
                                      optionsList[index].productName,
                                      style:
                                          const TextStyle(color: Colors.black),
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
                    if (proValue.hasPermission('products', 'add'))
                      PrimaryButton_Widget(
                        text: 'Add Product',
                        fontSize: 19,
                        fontweight: wt500,
                        onPressed: () {
                          proValue.showAddProductScreen();
                          proValue.clearProductForm();
                          callNext(
                              AddProductScreen(
                                addedById: addedByid,
                                addedBy: addedBy,
                                addedbyNum: addedBynum,
                              ),
                              context);
                        },
                        height: 50,
                      )
                  ],
                ),
              ),

              sizedBoxHT16,
              Text_Widget(
                text: 'Five Gallon Bottle',
                fontSize: 17,
                fontweight: wt500,
                color: Colors.black,
              ),
              sizedBoxHT10,
              Builder(
                builder: (context) {
                  final filteredFiveGallonList = proValue.fiveGallonList
                      .where((p) => p.productId != "1747818651623")
                      .toList();
                  return filteredFiveGallonList.isNotEmpty
                      ? GridView.builder(
                          itemCount: filteredFiveGallonList.length,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 5,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemBuilder: (context, index) {
                            final product = filteredFiveGallonList[index];
                            final dubaiPrices =
                                product.getPriceForRegion("Dubai");

                            log("Product id : ${product.productId}, Product Name : ${product.productName}, Dubai Price: ${dubaiPrices?.price ?? "0.0"}");

                            return InkWell(
                              // onTap: () {
                              //   proValue.getProductsPriceByCategory();
                              //   proValue.updateCategory('Five Gallon Bottle');
                              //   proValue.productNameController.text = product.productName;
                              //   proValue.productDescriptionController.text = product.productDescription;

                              //   final List<String> regions = proValue.regions;
                              //   Map<String, dynamic> allRegionPricesAccessories = {
                              //     "currentRegionPrice": {
                              //       "price": dubaiPrices?.price ?? 0.0,
                              //       "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                              //       "offPrice": dubaiPrices?.offPrice ?? 0.0,
                              //     },
                              //     "allRegionsPrice": regions.map((region) {
                              //       final regionPrice = product.getPriceForRegion(region);
                              //       return {
                              //         "region": region,
                              //         "price": regionPrice?.price ?? 0.0,
                              //         "offerPrice": regionPrice?.offerPrice ?? 0.0,
                              //         "offPrice": regionPrice?.offPrice ?? 0.0,
                              //       };
                              //     }).toList(),
                              //   };

                              //   print("${product.getPriceForRegion("Dubai")?.price ?? "0.0"}testtttt");
                              //   callNext(
                              //       ProductDetailsScreen(
                              //         productCategoryName: 'Five Gallon Bottle',
                              //         productId: product.productId,
                              //         productImage: product.productImage,
                              //         productName: product.productName,
                              //         productPrice: allRegionPricesAccessories,
                              //         docId: product.docId,
                              //       ),
                      //       context);
                              // },

                              onTap: () {
                                proValue.updateCategory('Five Gallon Bottle');
                                proValue.productNameController.text =
                                    product.productName;
                                proValue.productDescriptionController.text =
                                    product.productDescription;
                                proValue.itemCodeController.text =
                                    product.itemCode;

                                Map<String, dynamic> allRegionPrices = {
                                  "currentRegionPrice": {
                                    "price": product
                                            .getPriceForRegion("Dubai")
                                            ?.price ??
                                        0.0,
                                    "offerPrice": product
                                            .getPriceForRegion("Dubai")
                                            ?.offerPrice ??
                                        0.0,
                                    "offPrice": product
                                            .getPriceForRegion("Dubai")
                                            ?.offPrice ??
                                        0.0,
                                  },
                                  "allRegionsPrice": product
                                      .regionalPrices.entries
                                      .map((entry) => {
                                            "region": entry.key,
                                            "price": entry.value.price,
                                            "offerPrice":
                                                entry.value.offerPrice,
                                            "offPrice": entry.value.offPrice,
                                          })
                                      .toList(),
                                };

                                print(
                                    "✅ allRegionsPrice: ${allRegionPrices['allRegionsPrice']}");

                                callNext(
                                  ProductDetailsScreen(
                                    productCategoryName: 'Five Gallon Bottle',
                                    productId: product.productId,
                                    productImage: product.productImage,
                                    productName: product.productName,
                                    productPrice: allRegionPrices,
                                    docId: product.docId,
                                  ),
                                  context,
                                );
                              },
                              child: Productcard(
                                actualPrize:
                                    (dubaiPrices?.price ?? 0.0).toString(),
                                offerPrize:
                                    (dubaiPrices?.offerPrice ?? 0.0).toString(),
                                offerPercent:
                                    (dubaiPrices?.offPrice ?? 0.0).toString(),
                                productName: product.productName,
                                productImage: product.productImage,
                              ),
                            );
                          },
                        )
                      : Center(child: Text("No data"));
                },
              ),

              sizedBoxHT20,
              Text_Widget(
                text: 'Pet Bottle',
                fontSize: 17,
                fontweight: wt500,
                color: Colors.black,
              ),
              sizedBoxHT10,
              proValue.petBottlesList.isNotEmpty
                  ? GridView.builder(
                      itemCount: proValue.petBottlesList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (context, index) {
                        final product = proValue.petBottlesList[index];
                        final dubaiPrices = product.getPriceForRegion("Dubai");

                        return InkWell(
                          // onTap: () {
                          //   proValue.getProductsPriceByCategory();
                          //   proValue.updateCategory('Pet Bottles');
                          //   proValue.productNameController.text =
                          //       product.productName;
                          //   proValue.productDescriptionController.text =
                          //       product.productDescription;

                          //   final List<String> regions = proValue.regions;
                          //   Map<String, dynamic> allRegionPricesAccessories = {
                          //     "currentRegionPrice": {
                          //       "price": dubaiPrices?.price ?? 0.0,
                          //       "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                          //       "offPrice": dubaiPrices?.offPrice ?? 0.0,
                          //     },
                          //     "allRegionsPrice": regions.map((region) {
                          //       final regionPrice =
                          //           product.getPriceForRegion(region);
                          //       return {
                          //         "region": region,
                          //         "price": regionPrice?.price ?? 0.0,
                          //         "offerPrice": regionPrice?.offerPrice ?? 0.0,
                          //         "offPrice": regionPrice?.offPrice ?? 0.0,
                          //       };
                          //     }).toList(),
                          //   };

                          //   print(
                          //       "${product.getPriceForRegion("Dubai")?.price ?? "0.0"}testtttt");
                          //   callNext(
                          //       ProductDetailsScreen(
                          //         productCategoryName: 'Pet Bottles',
                          //         productId: product.productId,
                          //         productImage: product.productImage,
                          //         productName: product.productName,
                          //         productPrice: allRegionPricesAccessories,
                          //         docId: product.docId,
                          //       ),
                          //       context);
                          // },

                          onTap: () {
                            proValue.updateCategory('Pet Bottles');
                            proValue.productNameController.text =
                                product.productName;
                            proValue.productDescriptionController.text =
                                product.productDescription;
                            proValue.itemCodeController.text =
                                product.itemCode;

                            Map<String, dynamic> allRegionPricesAccessories = {
                              "currentRegionPrice": {
                                "price": dubaiPrices?.price ?? 0.0,
                                "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                                "offPrice": dubaiPrices?.offPrice ?? 0.0,
                              },
                              "allRegionsPrice": product.regionalPrices.entries
                                  .map((entry) => {
                                        "region": entry.key,
                                        "price": entry.value.price,
                                        "offerPrice": entry.value.offerPrice,
                                        "offPrice": entry.value.offPrice,
                                      })
                                  .toList(),
                            };

                            callNext(
                              ProductDetailsScreen(
                                productCategoryName: 'Pet Bottles',
                                productId: product.productId,
                                productImage: product.productImage,
                                productName: product.productName,
                                productPrice: allRegionPricesAccessories,
                                docId: product.docId,
                              ),
                              context,
                            );
                          },
                          child: Productcard(
                            actualPrize: (dubaiPrices?.price ?? 0.0).toString(),
                            offerPrize:
                                (dubaiPrices?.offerPrice ?? 0.0).toString(),
                            offerPercent:
                                (dubaiPrices?.offPrice ?? 0.0).toString(),
                            productName: product.productName,
                            productImage: product.productImage,
                          ),
                        );
                      },
                    )
                  : Center(child: Text("No data")),

              sizedBoxHT20,
              Text_Widget(
                text: 'Accessories',
                fontSize: 17,
                fontweight: wt500,
                color: Colors.black,
              ),
              sizedBoxHT10,
              proValue.accessoriesList.isNotEmpty
                  ? GridView.builder(
                      itemCount: proValue.accessoriesList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (context, index) {
                        final product = proValue.accessoriesList[index];
                        final dubaiPrices = product.getPriceForRegion("Dubai");

                        return InkWell(
                          // onTap: () {
                          //   proValue.getProductsPriceByCategory();
                          //   proValue.updateCategory('Accessories');
                          //   proValue.productNameController.text =
                          //       product.productName;
                          //   proValue.productDescriptionController.text =
                          //       product.productDescription;

                          //   final List<String> regions = proValue.regions;
                          //   Map<String, dynamic> allRegionPricesAccessories = {
                          //     "currentRegionPrice": {
                          //       "price": dubaiPrices?.price ?? 0.0,
                          //       "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                          //       "offPrice": dubaiPrices?.offPrice ?? 0.0,
                          //     },
                          //     "allRegionsPrice": regions.map((region) {
                          //       final regionPrice =
                          //           product.getPriceForRegion(region);
                          //       return {
                          //         "region": region,
                          //         "price": regionPrice?.price ?? 0.0,
                          //         "offerPrice": regionPrice?.offerPrice ?? 0.0,
                          //         "offPrice": regionPrice?.offPrice ?? 0.0,
                          //       };
                          //     }).toList(),
                          //   };

                          //   callNext(
                          //       ProductDetailsScreen(
                          //         productCategoryName: 'Accessories',
                          //         productId: product.productId,
                          //         productImage: product.productImage,
                          //         productName: product.productName,
                          //         productPrice: allRegionPricesAccessories,
                          //         docId: product.docId,
                          //       ),
                          //       context);
                          // },

                          onTap: () {
                            proValue.updateCategory('Accessories');
                            proValue.productNameController.text =
                                product.productName;
                            proValue.productDescriptionController.text =
                                product.productDescription;
                            proValue.itemCodeController.text =
                                product.itemCode;

                            Map<String, dynamic> allRegionPricesAccessories = {
                              "currentRegionPrice": {
                                "price": dubaiPrices?.price ?? 0.0,
                                "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                                "offPrice": dubaiPrices?.offPrice ?? 0.0,
                              },
                              "allRegionsPrice": product.regionalPrices.entries
                                  .map((entry) => {
                                        "region": entry.key,
                                        "price": entry.value.price,
                                        "offerPrice": entry.value.offerPrice,
                                        "offPrice": entry.value.offPrice,
                                      })
                                  .toList(),
                            };

                            callNext(
                              ProductDetailsScreen(
                                productCategoryName: 'Accessories',
                                productId: product.productId,
                                productImage: product.productImage,
                                productName: product.productName,
                                productPrice: allRegionPricesAccessories,
                                docId: product.docId,
                              ),
                              context,
                            );
                          },
                          child: Productcard(
                            actualPrize: (dubaiPrices?.price ?? 0.0).toString(),
                            offerPrize:
                                (dubaiPrices?.offerPrice ?? 0.0).toString(),
                            offerPercent:
                                (dubaiPrices?.offPrice ?? 0.0).toString(),
                            productName: product.productName,
                            productImage: product.productImage,
                          ),
                        );
                      },
                    )
                  : Center(child: Text("No data")),
              sizedBoxHT20,
              Text_Widget(
                text: 'Spare Parts',
                fontSize: 17,
                fontweight: wt500,
                color: Colors.black,
              ),
              sizedBoxHT10,
              proValue.spareList.isNotEmpty
                  ? GridView.builder(
                      itemCount: proValue.spareList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (context, index) {
                        final product = proValue.spareList[index];
                        final dubaiPrices = product.getPriceForRegion("Dubai");

                        return InkWell(
                          // onTap: () {
                          //   proValue.getProductsPriceByCategory();
                          //   proValue.updateCategory('Spare Parts');
                          //   proValue.productNameController.text =
                          //       product.productName;
                          //   proValue.productDescriptionController.text =
                          //       product.productDescription;

                          //   final List<String> regions = proValue.regions;
                          //   Map<String, dynamic> allRegionPricesAccessories = {
                          //     "currentRegionPrice": {
                          //       "price": dubaiPrices?.price ?? 0.0,
                          //       "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                          //       "offPrice": dubaiPrices?.offPrice ?? 0.0,
                          //     },
                          //     "allRegionsPrice": regions.map((region) {
                          //       final regionPrice =
                          //           product.getPriceForRegion(region);
                          //       return {
                          //         "region": region,
                          //         "price": regionPrice?.price ?? 0.0,
                          //         "offerPrice": regionPrice?.offerPrice ?? 0.0,
                          //         "offPrice": regionPrice?.offPrice ?? 0.0,
                          //       };
                          //     }).toList(),
                          //   };

                          //   callNext(
                          //       ProductDetailsScreen(
                          //         productCategoryName: 'Spare Parts',
                          //         productId: product.productId,
                          //         productImage: product.productImage,
                          //         productName: product.productName,
                          //         productPrice: allRegionPricesAccessories,
                          //         docId: product.docId,
                          //       ),
                          //       context);
                          // },

                          onTap: () {
                            proValue.updateCategory('Spare Parts');
                            proValue.productNameController.text =
                                product.productName;
                            proValue.productDescriptionController.text =
                                product.productDescription;
                            proValue.itemCodeController.text =
                                product.itemCode;

                            Map<String, dynamic> allRegionPricesAccessories = {
                              "currentRegionPrice": {
                                "price": dubaiPrices?.price ?? 0.0,
                                "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                                "offPrice": dubaiPrices?.offPrice ?? 0.0,
                              },
                              "allRegionsPrice": product.regionalPrices.entries
                                  .map((entry) => {
                                        "region": entry.key,
                                        "price": entry.value.price,
                                        "offerPrice": entry.value.offerPrice,
                                        "offPrice": entry.value.offPrice,
                                      })
                                  .toList(),
                            };

                            callNext(
                              ProductDetailsScreen(
                                productCategoryName: 'Spare Parts',
                                productId: product.productId,
                                productImage: product.productImage,
                                productName: product.productName,
                                productPrice: allRegionPricesAccessories,
                                docId: product.docId,
                              ),
                              context,
                            );
                          },
                          child: Productcard(
                            actualPrize: (dubaiPrices?.price ?? 0.0).toString(),
                            offerPrize:
                                (dubaiPrices?.offerPrice ?? 0.0).toString(),
                            offerPercent:
                                (dubaiPrices?.offPrice ?? 0.0).toString(),
                            productName: product.productName,
                            productImage: product.productImage,
                          ),
                        );
                      },
                    )
                  : Center(child: Text("No data")),
              sizedBoxHT20,
              Text_Widget(
                text: 'Others',
                fontSize: 17,
                fontweight: wt500,
                color: Colors.black,
              ),
              sizedBoxHT10,
              proValue.othersList.isNotEmpty
                  ? GridView.builder(
                      itemCount: proValue.othersList.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 5,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemBuilder: (context, index) {
                        final product = proValue.othersList[index];
                        final dubaiPrices = product.getPriceForRegion("Dubai");

                        return InkWell(
                          // onTap: () {
                          //   proValue.getProductsPriceByCategory();
                          //   proValue.updateCategory('Others');
                          //   proValue.productNameController.text =
                          //       product.productName;
                          //   proValue.productDescriptionController.text =
                          //       product.productDescription;

                          //   final List<String> regions = proValue.regions;
                          //   Map<String, dynamic> allRegionPricesAccessories = {
                          //     "currentRegionPrice": {
                          //       "price": dubaiPrices?.price ?? 0.0,
                          //       "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                          //       "offPrice": dubaiPrices?.offPrice ?? 0.0,
                          //     },
                          //     "allRegionsPrice": regions.map((region) {
                          //       final regionPrice =
                          //           product.getPriceForRegion(region);
                          //       return {
                          //         "region": region,
                          //         "price": regionPrice?.price ?? 0.0,
                          //         "offerPrice": regionPrice?.offerPrice ?? 0.0,
                          //         "offPrice": regionPrice?.offPrice ?? 0.0,
                          //       };
                          //     }).toList(),
                          //   };

                          //   callNext(
                          //       ProductDetailsScreen(
                          //         productCategoryName: 'Others',
                          //         productId: product.productId,
                          //         productImage: product.productImage,
                          //         productName: product.productName,
                          //         productPrice: allRegionPricesAccessories,
                          //         docId: product.docId,
                          //       ),
                          //       context);
                          // },

                          onTap: () {
                            proValue.updateCategory('Others');
                            proValue.productNameController.text =
                                product.productName;
                            proValue.productDescriptionController.text =
                                product.productDescription;
                            proValue.itemCodeController.text =
                                product.itemCode;

                            Map<String, dynamic> allRegionPricesAccessories = {
                              "currentRegionPrice": {
                                "price": dubaiPrices?.price ?? 0.0,
                                "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
                                "offPrice": dubaiPrices?.offPrice ?? 0.0,
                              },
                              "allRegionsPrice": product.regionalPrices.entries
                                  .map((entry) => {
                                        "region": entry.key,
                                        "price": entry.value.price,
                                        "offerPrice": entry.value.offerPrice,
                                        "offPrice": entry.value.offPrice,
                                      })
                                  .toList(),
                            };

                            callNext(
                              ProductDetailsScreen(
                                productCategoryName: 'Others',
                                productId: product.productId,
                                productImage: product.productImage,
                                productName: product.productName,
                                productPrice: allRegionPricesAccessories,
                                docId: product.docId,
                              ),
                              context,
                            );
                          },
                          child: Productcard(
                            actualPrize: (dubaiPrices?.price ?? 0.0).toString(),
                            offerPrize:
                                (dubaiPrices?.offerPrice ?? 0.0).toString(),
                            offerPercent:
                                (dubaiPrices?.offPrice ?? 0.0).toString(),
                            productName: product.productName,
                            productImage: product.productImage,
                          ),
                        );
                      },
                    )
                  : Center(child: Text("No data")),

              // sizedBoxHT16,
              // Text_Widget(
              //   text: 'Five Gallon Bottle',
              //   fontSize: 16,
              //   fontweight: wt400,
              //   color: Colors.black,
              // ),
              // sizedBoxHT8,
              // SizedBox(
              //     height: 220,
              //     child:
              //     proValue.fiveGallonList.isNotEmpty
              //         ? ListView.separated(
              //             itemCount: proValue.fiveGallonList.length,
              //             shrinkWrap: true,
              //             scrollDirection: Axis.horizontal,
              //             itemBuilder: (context, index) {
              //               final product = proValue.fiveGallonList[index];
              //               // Get Dubai prices (or current location)
              //               final dubaiPrices =
              //                   product.getPriceForRegion("Dubai");
              //               print("tehhdghgdhdhgdhgdhdh");
              //
              //               print(dubaiPrices);
              //               return InkWell(
              //                 onTap: () {
              //                   proValue.getProductsPriceByCategory();
              //                   proValue.updateCategory('Five Gallon Bottle');
              //                   proValue.productNameController.text =
              //                       product.productName;
              //                   proValue.productDescriptionController.text =
              //                       product.productDescription;
              //
              //                   // Create price details map
              //                   // Map<String, dynamic> allRegionPricesAccessories = {
              //                   //   "currentRegionPrice": {
              //                   //     "price": dubaiPrices?.price ?? 0.0,
              //                   //     "offerPrice": dubaiPrices?.offerPrice ?? 0.0,
              //                   //     "offPrice": dubaiPrices?.offPrice ?? 0.0,
              //                   //   },
              //                   //   "allRegionsPrice": [
              //                   //     {
              //                   //       "price": product.getPriceForRegion("Quwain")?.price ?? 0.0,
              //                   //       "offerPrice": product.getPriceForRegion("Quwain")?.offerPrice ?? 0.0,
              //                   //       "offPrice": product.getPriceForRegion("Quwain")?.offPrice ?? 0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product.getPriceForRegion("Emirate")?.price ?? 0.0,
              //                   //       "offerPrice": product.getPriceForRegion("Emirate")?.offerPrice ?? 0.0,
              //                   //       "offPrice": product.getPriceForRegion("Emirate")?.offPrice ?? 0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product.getPriceForRegion("RasalKaima")?.price ?? 0.0,
              //                   //       "offerPrice": product.getPriceForRegion("RasalKaima")?.offerPrice ?? 0.0,
              //                   //       "offPrice": product.getPriceForRegion("RasalKaima")?.offPrice ?? 0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product.getPriceForRegion("Ajman")?.price ?? 0.0,
              //                   //       "offerPrice": product.getPriceForRegion("Ajman")?.offerPrice ?? 0.0,
              //                   //       "offPrice": product.getPriceForRegion("Ajman")?.offPrice ?? 0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product.getPriceForRegion("Sharjah")?.price ?? 0.0,
              //                   //       "offerPrice": product.getPriceForRegion("Sharjah")?.offerPrice ?? 0.0,
              //                   //       "offPrice": product.getPriceForRegion("Sharjah")?.offPrice ?? 0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product.getPriceForRegion("Al Ain")?.price ?? 0.0,
              //                   //       "offerPrice": product.getPriceForRegion("Al Ain")?.offerPrice ?? 0.0,
              //                   //       "offPrice": product.getPriceForRegion("Al Ain")?.offPrice ?? 0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product.getPriceForRegion("Abu Dhabi")?.price ?? 0.0,
              //                   //       "offerPrice": product.getPriceForRegion("Abu Dhabi")?.offerPrice ?? 0.0,
              //                   //       "offPrice": product.getPriceForRegion("Abu Dhabi")?.offPrice ?? 0.0,
              //                   //     },
              //                   //
              //                   //     {
              //                   //       "price": product.getPriceForRegion("Dubai")?.price ?? 0.0,
              //                   //       "offerPrice": product.getPriceForRegion("Dubai")?.offerPrice ?? 0.0,
              //                   //       "offPrice": product.getPriceForRegion("Dubai")?.offPrice ?? 0.0,
              //                   //     },
              //                   //
              //                   //   ]
              //                   final List<String> regions =
              //                       proValue.regions;
              //                   Map<String, dynamic>
              //                       allRegionPricesAccessories = {
              //                     "currentRegionPrice": {
              //                       "price": dubaiPrices?.price ?? 0.0,
              //                       "offerPrice":
              //                           dubaiPrices?.offerPrice ?? 0.0,
              //                       "offPrice": dubaiPrices?.offPrice ?? 0.0,
              //                     },
              //                     "allRegionsPrice": regions.map((region) {
              //                       final regionPrice =
              //                           product.getPriceForRegion(region);
              //                       return {
              //                         "region": region,
              //                         // Optional: include region name for clarity
              //                         "price": regionPrice?.price ?? 0.0,
              //                         "offerPrice":
              //                             regionPrice?.offerPrice ?? 0.0,
              //                         "offPrice": regionPrice?.offPrice ?? 0.0,
              //                       };
              //                     }).toList(),
              //                   };
              //
              //                   print(
              //                       "${product.getPriceForRegion("Dubai")?.price ?? "0.0"}testtttt");
              //                   callNext(
              //                       ProductDetailsScreen(
              //                         productCategoryName: 'Five Gallon Bottle',
              //                         productId: product.productId,
              //                         productImage: product.productImage,
              //                         productName: product.productName,
              //                         productPrice: allRegionPricesAccessories,
              //                       ),
              //                       context);
              //                 },
              //                 child: Productcard(
              //                   actualPrize:
              //                       (dubaiPrices?.price ?? 0.0).toString(),
              //                   offerPrize:
              //                       (dubaiPrices?.offerPrice ?? 0.0).toString(),
              //                   offerPercent:
              //                       (dubaiPrices?.offPrice ?? 0.0).toString(),
              //                   productName: product.productName,
              //                   productImage: product.productImage,
              //                 ),
              //               );
              //             },
              //             separatorBuilder: (context, index) => SizedBox(
              //               width: 16,
              //             ),
              //           )
              //         : Center(child: Text("No data"))),
              // sizedBoxHT16,
              // Text_Widget(
              //   text: 'Pet Bottle',
              //   fontSize: 16,
              //   fontweight: wt400,
              //   color: Colors.black,
              // ),
              // sizedBoxHT8,
              // SizedBox(
              //     height: 220,
              //     child:proValue.petBottlesList.isNotEmpty
              //         ? ListView.separated(
              //             itemCount: proValue.petBottlesList.length,
              //             shrinkWrap: true,
              //             scrollDirection: Axis.horizontal,
              //             itemBuilder: (context, index) {
              //               final product = proValue.petBottlesList[index];
              //               // Get Dubai prices (or current location)
              //               final dubaiPrices =
              //                   product.getPriceForRegion("Dubai");
              //
              //               return InkWell(
              //                 onTap: () {
              //                   proValue.getProductsPriceByCategory();
              //                   proValue.updateCategory('Pet Bottles');
              //                   proValue.productNameController.text =
              //                       product.productName;
              //                   proValue.productDescriptionController.text =
              //                       product.productDescription;
              //
              //                   // Create price details map
              //                   final List<String> regions =
              //                       proValue.regions;
              //                   Map<String, dynamic>
              //                   allRegionPricesAccessories = {
              //                     "currentRegionPrice": {
              //                       "price": dubaiPrices?.price ?? 0.0,
              //                       "offerPrice":
              //                       dubaiPrices?.offerPrice ?? 0.0,
              //                       "offPrice": dubaiPrices?.offPrice ?? 0.0,
              //                     },
              //                     "allRegionsPrice": regions.map((region) {
              //                       final regionPrice =
              //                       product.getPriceForRegion(region);
              //                       return {
              //                         "region": region,
              //                         // Optional: include region name for clarity
              //                         "price": regionPrice?.price ?? 0.0,
              //                         "offerPrice":
              //                         regionPrice?.offerPrice ?? 0.0,
              //                         "offPrice": regionPrice?.offPrice ?? 0.0,
              //                       };
              //                     }).toList(),
              //                   };
              //
              //                   print(
              //                       "${product.getPriceForRegion("Dubai")?.price ?? "0.0"}testtttt");
              //
              //                   callNext(
              //                       ProductDetailsScreen(
              //                         productCategoryName: 'Pet Bottles',
              //                         productId: product.productId,
              //                         productImage: product.productImage,
              //                         productName: product.productName,
              //                         productPrice: allRegionPricesAccessories,
              //                       ),
              //                       context);
              //                 },
              //                 child: Productcard(
              //                   actualPrize:
              //                       (dubaiPrices?.price ?? 0.0).toString(),
              //                   offerPrize:
              //                       (dubaiPrices?.offerPrice ?? 0.0).toString(),
              //                   offerPercent:
              //                       (dubaiPrices?.offPrice ?? 0.0).toString(),
              //                   productName: product.productName,
              //                   productImage: product.productImage,
              //                 ),
              //               );
              //             },
              //             separatorBuilder: (context, index) => SizedBox(
              //               width: 16,
              //             ),
              //           )
              //         : Center(child: Text("No data"))),
              // sizedBoxHT16,
              // Text_Widget(
              //   text: 'Accessories',
              //   fontSize: 16,
              //   fontweight: wt400,
              //   color: Colors.black,
              // ),
              // sizedBoxHT8,
              // SizedBox(
              //     height: 220,
              //     child: proValue.accessoriesList.isNotEmpty
              //         ? ListView.separated(
              //             itemCount: proValue.accessoriesList.length,
              //             shrinkWrap: true,
              //             scrollDirection: Axis.horizontal,
              //             itemBuilder: (context, index) {
              //               final product = proValue.accessoriesList[index];
              //               // Get Dubai prices (or current location)
              //               final dubaiPrices =
              //                   product.getPriceForRegion("Dubai");
              //
              //               return InkWell(
              //                 onTap: () {
              //                   proValue.getProductsPriceByCategory();
              //                   proValue.updateCategory('Accessories');
              //                   proValue.productNameController.text =
              //                       product.productName;
              //                   proValue.productDescriptionController.text =
              //                       product.productDescription;
              //
              //                   // Create price details map
              //                   // Map<String, dynamic>
              //                   //     allRegionPricesAccessories = {
              //                   //   "currentRegionPrice": {
              //                   //     "price": dubaiPrices?.price ?? 0.0,
              //                   //     "offerPrice":
              //                   //         dubaiPrices?.offerPrice ?? 0.0,
              //                   //     "offPrice": dubaiPrices?.offPrice ?? 0.0,
              //                   //   },
              //                   //   "allRegionsPrice": [
              //                   //     {
              //                   //       "price": product
              //                   //               .getPriceForRegion("Quwain")
              //                   //               ?.price ??
              //                   //           0.0,
              //                   //       "offerPrice": product
              //                   //               .getPriceForRegion("Quwain")
              //                   //               ?.offerPrice ??
              //                   //           0.0,
              //                   //       "offPrice": product
              //                   //               .getPriceForRegion("Quwain")
              //                   //               ?.offPrice ??
              //                   //           0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product
              //                   //               .getPriceForRegion("Emirate")
              //                   //               ?.price ??
              //                   //           0.0,
              //                   //       "offerPrice": product
              //                   //               .getPriceForRegion("Emirate")
              //                   //               ?.offerPrice ??
              //                   //           0.0,
              //                   //       "offPrice": product
              //                   //               .getPriceForRegion("Emirate")
              //                   //               ?.offPrice ??
              //                   //           0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product
              //                   //               .getPriceForRegion("RasalKaima")
              //                   //               ?.price ??
              //                   //           0.0,
              //                   //       "offerPrice": product
              //                   //               .getPriceForRegion("RasalKaima")
              //                   //               ?.offerPrice ??
              //                   //           0.0,
              //                   //       "offPrice": product
              //                   //               .getPriceForRegion("RasalKaima")
              //                   //               ?.offPrice ??
              //                   //           0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product
              //                   //               .getPriceForRegion("Ajman")
              //                   //               ?.price ??
              //                   //           0.0,
              //                   //       "offerPrice": product
              //                   //               .getPriceForRegion("Ajman")
              //                   //               ?.offerPrice ??
              //                   //           0.0,
              //                   //       "offPrice": product
              //                   //               .getPriceForRegion("Ajman")
              //                   //               ?.offPrice ??
              //                   //           0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product
              //                   //               .getPriceForRegion("Sharjah")
              //                   //               ?.price ??
              //                   //           0.0,
              //                   //       "offerPrice": product
              //                   //               .getPriceForRegion("Sharjah")
              //                   //               ?.offerPrice ??
              //                   //           0.0,
              //                   //       "offPrice": product
              //                   //               .getPriceForRegion("Sharjah")
              //                   //               ?.offPrice ??
              //                   //           0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product
              //                   //               .getPriceForRegion("Al Ain")
              //                   //               ?.price ??
              //                   //           0.0,
              //                   //       "offerPrice": product
              //                   //               .getPriceForRegion("Al Ain")
              //                   //               ?.offerPrice ??
              //                   //           0.0,
              //                   //       "offPrice": product
              //                   //               .getPriceForRegion("Al Ain")
              //                   //               ?.offPrice ??
              //                   //           0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product
              //                   //               .getPriceForRegion("Abu Dhabi")
              //                   //               ?.price ??
              //                   //           0.0,
              //                   //       "offerPrice": product
              //                   //               .getPriceForRegion("Abu Dhabi")
              //                   //               ?.offerPrice ??
              //                   //           0.0,
              //                   //       "offPrice": product
              //                   //               .getPriceForRegion("Abu Dhabi")
              //                   //               ?.offPrice ??
              //                   //           0.0,
              //                   //     },
              //                   //     {
              //                   //       "price": product
              //                   //               .getPriceForRegion("Dubai")
              //                   //               ?.price ??
              //                   //           0.0,
              //                   //       "offerPrice": product
              //                   //               .getPriceForRegion("Dubai")
              //                   //               ?.offerPrice ??
              //                   //           0.0,
              //                   //       "offPrice": product
              //                   //               .getPriceForRegion("Dubai")
              //                   //               ?.offPrice ??
              //                   //           0.0,
              //                   //     },
              //                   //   ]
              //                   // };
              //                   final List<String> regions =
              //                       proValue.regions;
              //                   Map<String, dynamic>
              //                   allRegionPricesAccessories = {
              //                     "currentRegionPrice": {
              //                       "price": dubaiPrices?.price ?? 0.0,
              //                       "offerPrice":
              //                       dubaiPrices?.offerPrice ?? 0.0,
              //                       "offPrice": dubaiPrices?.offPrice ?? 0.0,
              //                     },
              //                     "allRegionsPrice": regions.map((region) {
              //                       final regionPrice =
              //                       product.getPriceForRegion(region);
              //                       return {
              //                         "region": region,
              //                         // Optional: include region name for clarity
              //                         "price": regionPrice?.price ?? 0.0,
              //                         "offerPrice":
              //                         regionPrice?.offerPrice ?? 0.0,
              //                         "offPrice": regionPrice?.offPrice ?? 0.0,
              //                       };
              //                     }).toList(),
              //                   };
              //
              //                   callNext(
              //                       ProductDetailsScreen(
              //                         productCategoryName: 'Accessories',
              //                         productId: product.productId,
              //                         productImage: product.productImage,
              //                         productName: product.productName,
              //                         productPrice: allRegionPricesAccessories,
              //                       ),
              //                       context);
              //                 },
              //                 child: Productcard(
              //                   actualPrize:
              //                       (dubaiPrices?.price ?? 0.0).toString(),
              //                   offerPrize:
              //                       (dubaiPrices?.offerPrice ?? 0.0).toString(),
              //                   offerPercent:
              //                       (dubaiPrices?.offPrice ?? 0.0).toString(),
              //                   productName: product.productName,
              //                   productImage: product.productImage,
              //                 ),
              //               );
              //             },
              //             separatorBuilder: (context, index) => SizedBox(
              //               width: 16,
              //             ),
              //           )
              //         : Center(child: Text("No data"))),

              // Row(
              //   children: [
              //     Text_Widget(
              //       text: "Products",
              //       fontSize: 22,
              //       fontweight: wt500,
              //     ),
              //     const Spacer(),
              //     Consumer<AdminProvider>(
              //       builder: (context, proValue, child) {
              //         return DropdownButton<String>(
              //           value: proValue.selectedSubCategory,
              //           hint: const Text('Select Sub Category'),
              //           items: const [
              //             DropdownMenuItem(
              //               value: 'petBottle',
              //               child: Text('petBottle'),
              //             ),
              //             DropdownMenuItem(
              //               value: 'Hot&CoolDispenser',
              //               child: Text('Hot&CoolDispenser'),
              //             ),
              //             DropdownMenuItem(
              //               value: 'MiniWaterDispenser',
              //               child: Text('MiniWaterDispenser'),
              //             ),
              //             DropdownMenuItem(
              //               value: 'ManualPump',
              //               child: Text('ManualPump'),
              //             ),
              //             DropdownMenuItem(
              //               value: 'BottleRack',
              //               child: Text('BottleRack'),
              //             ),  DropdownMenuItem(
              //               value: 'Others',
              //               child: Text('Others'),
              //             ), DropdownMenuItem(
              //               value: 'Five GallonFilledDamageBottle',
              //               child: Text('Five GallonFilledDamageBottle'),
              //             ),DropdownMenuItem(
              //               value: 'RiviereTissue',
              //               child: Text('RiviereTissue'),
              //             ),
              //           ],
              //           onChanged: (String? newValue) {
              //             if (newValue != null) {
              //               proValue.setSelectedSubCategory(newValue);
              //             }
              //           },
              //           dropdownColor: Colors.white,
              //           style: const TextStyle(color: Colors.black, fontSize: 16),
              //           icon: const Icon(Icons.arrow_drop_down, color: Colors.black),
              //         );
              //       },
              //     ),
              //     sizedBoxWT15,
              //     Consumer<AdminProvider>(
              //       builder: (context, proValue, child) {
              //         return PrimaryButton_Widget(
              //           text: 'Add',
              //           fontSize: 19,
              //           fontweight: wt500,
              //           onPressed: () {
              //             if (proValue.selectedSubCategory != null) {
              //               proValue.addSubCategoryToFirestore(context);
              //             } else {
              //               ScaffoldMessenger.of(context).showSnackBar(
              //                 const SnackBar(content: Text('Please select a sub-category')),
              //               );
              //             }
              //           },
              //           height: 50,
              //         );
              //       },
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      );
    });
  }
}

class Productcard extends StatelessWidget {
  const Productcard({
    super.key,
    required this.actualPrize,
    required this.offerPrize,
    required this.offerPercent,
    required this.productName,
    required this.productImage,
  });

  final String actualPrize;
  final String offerPrize;
  final String offerPercent;
  final String productName;
  final String productImage;

  @override
  Widget build(BuildContext context) {
    print(actualPrize + "Ddddddddddddddddfdfddfd");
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
              // productImage != null && productImage.isNotEmpty
              //     ? Builder(
              //         builder: (context) {
              //           try {
              //             if (productImage.isNotEmpty) {
              //               Uint8List imageBytes = base64Decode(productImage);
              //
              //               return Container(
              //                 height: 120,
              //                 width: 130,
              //                 child: Stack(
              //                   fit: StackFit.expand,
              //                   children: [
              //                     Container(
              //                         color: Colors.white), // white background
              //                     Image.memory(
              //                       imageBytes,
              //                       fit: BoxFit.contain,
              //                       errorBuilder: (context, error, stackTrace) {
              //                         return Container(
              //                           color: Colors.grey[300],
              //                           child: Icon(Icons.image_not_supported,
              //                               color: Colors.grey[600]),
              //                         );
              //                       },
              //                     ),
              //                   ],
              //                 ),
              //               );
              //             } else {
              //               return Container(
              //                 height: 100,
              //                 width: 100,
              //                 color: Colors.grey[300],
              //                 child: Icon(Icons.image_not_supported,
              //                     color: Colors.grey[600]),
              //               );
              //             }
              //           } catch (e) {
              //             return Container(
              //               height: 100,
              //               width: 100,
              //               color: Colors.grey[300],
              //               child: Icon(Icons.broken_image,
              //                   color: Colors.grey[600]),
              //             );
              //           }
              //         },
              //       )
              //     : Container(
              //         height: 100,
              //         width: 100,
              //         color: Colors.grey[300],
              //         child: Icon(Icons.image_not_supported,
              //             color: Colors.grey[600]),
              //       ),
              Container(
                height: 120,
                width: 130,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: productImage.isNotEmpty
                    ? Image.network(
                        "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$productImage",
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: Icon(Icons.image_not_supported,
                                color: Colors.grey[600]),
                          );
                        },
                      )
                    : Container(
                        color: Colors.grey[300],
                        child: Icon(Icons.image_not_supported,
                            color: Colors.grey[600]),
                      ),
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
              // Row(
              //   mainAxisSize: MainAxisSize.min,
              //   children: [
              //     Text(
              //       offerPrize,
              //       style: const TextStyle(
              //         fontSize: 14,
              //         fontWeight: FontWeight.w400,
              //       ),
              //     ),
              //     const SizedBox(width: 8),
              //     Text(
              //       actualPrize,
              //       style: TextStyle(
              //         fontSize: 10,
              //         color: Colors.grey,
              //         fontWeight: wt400,
              //         decoration: TextDecoration.lineThrough,
              //       ),
              //     ),
              //     const SizedBox(width: 8),
              //     Text(
              //       offerPercent,
              //       style: const TextStyle(
              //         fontSize: 10,
              //         color: Colors.green,
              //         fontWeight: FontWeight.w400,
              //       ),
              //     ),
              //   ],
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
