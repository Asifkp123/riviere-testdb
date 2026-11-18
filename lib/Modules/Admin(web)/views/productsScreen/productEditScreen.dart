import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';
import '../../models/adminModels.dart';
import '../homeScreen/home_screen.dart';
import 'Widget/AbuDhabiTextFieldGroup.dart';
import 'Widget/AjmanTextFieldGroup.dart';
import 'Widget/AlAlinTextfieldGroup.dart';
import 'Widget/DubaiTextFieldFroup.dart';
import 'Widget/SharjaTextFieldGroup.dart';
import 'dart:convert';
import 'dart:typed_data';

class ProductEditPage extends StatelessWidget {
  final String productId;
  final String docId;
  final String productImage;
  final String productName;
  final String productCategoryName;
  final Map<String,dynamic> productPrice;
  const ProductEditPage({super.key,
  required this.productId,
  required this.docId,
  required this.productImage,
    required this.productName,
    required this.productCategoryName,
    required this.productPrice,
  });

  @override
  Widget build(BuildContext context) {
    final functionProvider = Provider.of<AdminProvider>(context, listen: false);
    final _formKey = GlobalKey<FormState>();
    // Initialize controllers with product data and price data
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      functionProvider.selectedCategoryForProducts = productCategoryName;
      functionProvider.setSelectedCategory(productCategoryName);
      functionProvider.productNameController.text = productName;

      // Fetch full product details from Firestore if available
      final targetDoc = docId.isNotEmpty ? docId : productId;
      if (targetDoc.isNotEmpty) {
        try {
          final prodDoc = await functionProvider.db.collection("PRODUCTS").doc(targetDoc).get();
          if (prodDoc.exists) {
            final data = prodDoc.data() as Map<String, dynamic>?;
            if (data != null) {
              functionProvider.productNameController.text = data['PRODUCT_NAME'] ?? productName;
              functionProvider.productDescriptionController.text = data['PRODUCT_DESCRIPTION'] ?? '';
              functionProvider.itemCodeController.text = data['ITEM_CODE'] ?? '';
              final catName = data['PRODUCT_CATEGORY_NAME']?.toString() ?? '';
              if (catName.isNotEmpty) {
                functionProvider.selectedCategoryForProducts = catName;
                functionProvider.setSelectedCategory(catName);
              }
            }
          }
        } catch (e) {
          print('Error fetching product details in edit: $e');
        }
      }

      // Ensure regions are loaded
      if (functionProvider.regionsList.isEmpty) {
        await functionProvider.getRegion();
      }

      // Parse regional prices from allRegionsPrice or PRODUCT_PRICE
      List<dynamic> allRegionsPrice = [];
      Map<String, dynamic> regionPriceMap = {};

      if (productPrice.isNotEmpty) {
        if (productPrice['allRegionsPrice'] != null && productPrice['allRegionsPrice'] is List) {
          allRegionsPrice = productPrice['allRegionsPrice'];
        } else if (productPrice['PRODUCT_PRICE'] != null && productPrice['PRODUCT_PRICE'] is Map) {
          regionPriceMap = Map<String, dynamic>.from(productPrice['PRODUCT_PRICE']);
        } else {
          regionPriceMap = Map<String, dynamic>.from(productPrice);
        }
      }

      for (var region in functionProvider.regionsList) {
        double offPrice = 0.0;
        double price = 0.0;
        double offerPrice = 0.0;

        if (allRegionsPrice.isNotEmpty) {
          final match = allRegionsPrice
              .where((p) => p['region'] == region.regionName)
              .firstOrNull;
          if (match != null) {
            offPrice = double.tryParse(match['offPrice']?.toString() ?? '') ?? 0.0;
            price = double.tryParse(match['price']?.toString() ?? '') ?? 0.0;
            offerPrice = double.tryParse(match['offerPrice']?.toString() ?? '') ?? 0.0;
          }
        } else if (regionPriceMap.isNotEmpty) {
          final priceData = regionPriceMap[region.regionName];
          if (priceData != null && priceData is Map) {
            offPrice = double.tryParse((priceData['OFF_PRICE'] ?? priceData['offPrice'])?.toString() ?? '') ?? 0.0;
            price = double.tryParse((priceData['PRICE'] ?? priceData['price'])?.toString() ?? '') ?? 0.0;
            offerPrice = double.tryParse((priceData['OFFER_PRICE'] ?? priceData['offerPrice'])?.toString() ?? '') ?? 0.0;
          }
        }

        functionProvider.getDiscountController(region.regionId).text = offPrice.toString();
        functionProvider.getPriceController(region.regionId).text = price.toString();
        functionProvider.getOfferPriceController(region.regionId).text = offerPrice.toString();
      }
      
      // Fetch WATER_PRICE and DEPOSIT_PRICES from FIVE_GALLON_BOTTLE collection
      if (productCategoryName == "Five Gallon Bottle" && productName == "Filled Five Gallon Bottle") {
        for (var region in functionProvider.regionsList) {
          try {
            final regionDoc = await functionProvider.db
                .collection("FIVE_GALLON_BOTTLE")
                .doc(region.regionName)
                .get();
            
            if (regionDoc.exists) {
              final data = regionDoc.data() as Map<String, dynamic>?;
              final waterPrice = (data?["WATER_PRICE"] ?? 0.0).toDouble();
              functionProvider.getWaterPriceController(region.regionId).text = waterPrice.toString();
              List<dynamic> depositPrices = data?["DEPOSIT_PRICES"] ?? [];
              functionProvider.setDepositPriceOptions(region.regionId, depositPrices);
            } else {
              functionProvider.getWaterPriceController(region.regionId).text = "0.0";
              functionProvider.setDepositPriceOptions(region.regionId, []);
            }
          } catch (e) {
            print('Error fetching water price for ${region.regionName}: $e');
            functionProvider.getWaterPriceController(region.regionId).text = "0.0";
            functionProvider.setDepositPriceOptions(region.regionId, []);
          }
        }
      }
      functionProvider.notifyListeners();
    });
    final regions = functionProvider.regionsList;
    return Consumer<AdminProvider>(
      builder: (context1,value,child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          appBar: Appbar_Widget(
            title: 'Edit Product',
            onBackPressed: () {
              back(context);
            },
            fontSize: 16,
            fontWeight: wt600,
          ),
          body: Form(
          key: _formKey,
            child: Container(
              padding: EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () {
                                value.pickProductImage(context);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 10),
                                height: 250,
                                width: 250,
                                decoration: BoxDecoration(
                                  color: whiteF4F4,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: value.selectedProductImage != null
                                    ? Image.memory(
                                  value.selectedProductImage!,
                                  fit: BoxFit.contain,
                                )
                                    : productImage.isNotEmpty
                                    ? Image.network(
                                  productImage.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', ''),
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(
                                      Icons.image_not_supported,
                                      size: 50,
                                      color: Colors.grey,
                                    );
                                  },
                                )
                                    : Icon(
                                  Icons.image_not_supported,
                                  size: 50,
                                  color: Colors.grey,
                                ),

                                // child: value.selectedProductImage != null
                                //     ? Image.memory(
                                //   value.selectedProductImage!,
                                //   fit: BoxFit.contain,
                                // )
                                //     : productImage.isNotEmpty
                                //     ? Builder(
                                //   builder: (context) {
                                //     try {
                                //       if (productImage.isNotEmpty) {
                                //         Uint8List imageBytes = base64Decode(productImage);
                                //
                                //         return Image.memory(
                                //           imageBytes,
                                //           fit: BoxFit.contain,
                                //           errorBuilder: (context, error, stackTrace) {
                                //             return Icon(
                                //               Icons.image_not_supported,
                                //               size: 50,
                                //               color: Colors.grey,
                                //             );
                                //           },
                                //         );
                                //       } else {
                                //         return Icon(
                                //           Icons.image_not_supported,
                                //           size: 50,
                                //           color: Colors.grey,
                                //         );
                                //       }
                                //     } catch (e) {
                                //       return Icon(
                                //         Icons.broken_image,
                                //         size: 50,
                                //         color: Colors.red,
                                //       );
                                //     }
                                //   },
                                // )
                                //     : Icon(
                                //   Icons.image_not_supported,
                                //   size: 50,
                                //   color: Colors.grey,
                                // ),
                              ),

                            ),

                            sizedBoxHT10,
                            Text_Widget(
                              text: '  • Dimensions: 1200px × 800px ',
                              fontSize: 12,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: '  • Maximum File Size: 2 MB',
                              fontSize: 12,
                              fontweight: wt400,
                              color: grey5454,
                            )
                          ],
                        ),
                        sizedBoxWT15,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 270,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CategoryDropDown(),
                                  sizedBoxHT10,
                                  buildTextField('Product Name', 'Riviere 500ml Bottle',
                                      270, null, null,value.productNameController,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Please enter a product name';
                                      }
                                      return null;
                                    },
                                  ),
                                  sizedBoxHT10,
                                  buildTextField('Description', 'Riviere 500ml Bottle',
                                      270, 73, 3,value.productDescriptionController,
                                    validator: (value) {
                                      if (value == null || value.trim().isEmpty) {
                                        return 'Please enter a product description';
                                      }
                                      return null;
                                    },
                                  ),
                                  sizedBoxHT10,
                                  buildTextField('Item Code', 'Item Code',
                                      270, null, null,value.itemCodeController,
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT10,
                            Text_Widget(
                              text: '  • Minimum Size: 800px × 800px ',
                              fontSize: 12,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: '  • Format: JPG, PNG',
                              fontSize: 12,
                              fontweight: wt400,
                              color: grey5454,
                            )
                          ],
                        )
                      ],
                    ),
                    sizedBoxHT15,
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: regions.map((region) {
                          return Container(
                            width: 200,
                            margin: EdgeInsets.only(right: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Region name header
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Text(
                                    region.regionName,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                functionProvider.selectedCategoryForProducts ==
                                            "Five Gallon Bottle" &&
                                        value.productNameController.text ==
                                            "Filled Five Gallon Bottle"
                                    ? Column(
                                         crossAxisAlignment:
                                             CrossAxisAlignment.start,
                                         children: [
                                           Container(
                                             decoration: BoxDecoration(
                                               borderRadius:
                                                   BorderRadius.circular(14),
                                               color: const Color(0xffF4F4F4),
                                             ),
                                             padding: const EdgeInsets.symmetric(
                                               horizontal: 12.0,
                                             ),
                                             child: Column(
                                               crossAxisAlignment:
                                                   CrossAxisAlignment.start,
                                               children: [
                                                 const Text(
                                                   'Water Price ',
                                                   style: TextStyle(
                                                       fontSize: 13,
                                                       color: Color(0xff545454)),
                                                 ),
                                                 TextFormField(
                                                   controller: functionProvider
                                                       .getWaterPriceController(
                                                           region.regionId),
                                                   keyboardType:
                                                       TextInputType.number,
                                                   decoration:
                                                       const InputDecoration(
                                                     contentPadding:
                                                         EdgeInsets.only(
                                                             left: 0),
                                                     hintText: " ",
                                                     hintStyle: TextStyle(
                                                         color: Colors.grey),
                                                     border: OutlineInputBorder(
                                                         borderSide:
                                                             BorderSide.none),
                                                   ),
                                                   style: const TextStyle(
                                                       fontSize: 16),
                                                   validator: (val) {
                                                     if (val == null ||
                                                         val.trim().isEmpty) {
                                                       return 'Please enter Water Price';
                                                     }
                                                     return null;
                                                   },
                                                 ),
                                               ],
                                             ),
                                           ),
                                           sizedBoxHT15,
                                           Row(
                                             mainAxisAlignment:
                                                 MainAxisAlignment.spaceBetween,
                                             children: [
                                               const Text(
                                                 'Deposit Prices',
                                                 style: TextStyle(
                                                     fontSize: 13,
                                                     fontWeight:
                                                         FontWeight.w600,
                                                     color: Color(0xff545454)),
                                               ),
                                               InkWell(
                                                 onTap: () {
                                                   functionProvider
                                                       .addDepositPriceOption(
                                                           region.regionId, '');
                                                 },
                                                 child: Row(
                                                   children: const [
                                                     Icon(
                                                         Icons.add_circle_outline,
                                                         size: 16,
                                                         color:
                                                             Color(0xFF2C3F9D)),
                                                     SizedBox(width: 4),
                                                     Text(
                                                       'Add Option',
                                                       style: TextStyle(
                                                           fontSize: 12,
                                                           fontWeight:
                                                               FontWeight.w600,
                                                           color:
                                                               Color(0xFF2C3F9D)),
                                                     ),
                                                   ],
                                                 ),
                                               ),
                                             ],
                                           ),
                                           sizedBoxHT10,
                                           ...functionProvider
                                               .getDepositPriceControllers(
                                                   region.regionId)
                                               .asMap()
                                               .entries
                                               .map((entry) {
                                             final idx = entry.key;
                                             final controller = entry.value;
                                             return Container(
                                               margin: const EdgeInsets.only(
                                                   bottom: 8),
                                               decoration: BoxDecoration(
                                                 borderRadius:
                                                     BorderRadius.circular(14),
                                                 color: const Color(0xffF4F4F4),
                                               ),
                                               padding: const EdgeInsets
                                                   .symmetric(
                                                   horizontal: 12.0,
                                                   vertical: 4),
                                               child: Row(
                                                 children: [
                                                   Expanded(
                                                     child: TextFormField(
                                                       controller: controller,
                                                       keyboardType:
                                                           TextInputType.number,
                                                       decoration:
                                                           const InputDecoration(
                                                         contentPadding:
                                                             EdgeInsets.only(
                                                                 left: 0),
                                                         hintText: "15 AED",
                                                         hintStyle: TextStyle(
                                                             color:
                                                                 Colors.grey),
                                                         border:
                                                             OutlineInputBorder(
                                                                 borderSide:
                                                                     BorderSide
                                                                         .none),
                                                       ),
                                                       style: const TextStyle(
                                                           fontSize: 16),
                                                       validator: (val) {
                                                         if (val == null ||
                                                             val
                                                                 .trim()
                                                                 .isEmpty) {
                                                           return 'Enter deposit price';
                                                         }
                                                         return null;
                                                       },
                                                     ),
                                                   ),
                                                   IconButton(
                                                     icon: const Icon(
                                                         Icons.delete_outline,
                                                         color: Colors.red,
                                                         size: 20),
                                                     onPressed: () {
                                                       functionProvider
                                                           .removeDepositPriceOption(
                                                               region.regionId,
                                                               idx);
                                                     },
                                                   ),
                                                 ],
                                               ),
                                             );
                                           }).toList(),
                                         ],
                                       )
                                     : Column(
                                         crossAxisAlignment:
                                             CrossAxisAlignment.start,
                                         children: [Container(
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(14),
                                              color: Color(0xffF4F4F4),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12.0,
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Off %',
                                                  style: TextStyle(
                                                      fontSize: 13, color: Color(0xff545454)),
                                                ),
                                                TextFormField(
                                                  controller: functionProvider
                                                      .getDiscountController(region.regionId),
                                                  keyboardType: TextInputType.number,
                                                  decoration: InputDecoration(
                                                    contentPadding: EdgeInsets.only(left: 0),
                                                    hintText: "5 ",
                                                    hintStyle: TextStyle(color: Colors.grey),
                                                    border: OutlineInputBorder(
                                                        borderSide: BorderSide.none),
                                                  ),
                                                  style: TextStyle(fontSize: 16),
                                                  validator: (val) {
                                                    if (val == null || val.trim().isEmpty) {
                                                      return 'Please enter offPrice';
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),

                                          sizedBoxHT15,

                                          // Price field
                                          Container(
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(14),
                                              color: Color(0xffF4F4F4),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12.0,
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Offer Price',
                                                  style: TextStyle(
                                                      fontSize: 13, color: Color(0xff545454)),
                                                ),
                                                TextFormField(
                                                  controller: functionProvider
                                                      .getPriceController(region.regionId),
                                                  keyboardType: TextInputType.number,
                                                  decoration: InputDecoration(
                                                    contentPadding: EdgeInsets.only(left: 0),
                                                    hintText: "10 AED",
                                                    hintStyle: TextStyle(color: Colors.grey),
                                                    border: OutlineInputBorder(
                                                        borderSide: BorderSide.none),
                                                  ),
                                                  style: TextStyle(fontSize: 16),
                                                  validator: (val) {
                                                    if (val == null || val.trim().isEmpty) {
                                                      return 'Please enter a price';
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),

                                          sizedBoxHT15,

                                          Container(
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(14),
                                              color: Color(0xffF4F4F4),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12.0,
                                            ),
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Price',
                                                  style: TextStyle(
                                                      fontSize: 13, color: Color(0xff545454)),
                                                ),
                                                TextFormField(
                                                  controller: functionProvider
                                                      .getOfferPriceController(
                                                          region.regionId),
                                                  keyboardType: TextInputType.number,
                                                  decoration: InputDecoration(
                                                    contentPadding: EdgeInsets.only(left: 0),
                                                    hintText: "9 AED",
                                                    border: OutlineInputBorder(
                                                        borderSide: BorderSide.none),
                                                  ),
                                                  style: TextStyle(
                                                      fontSize: 16, color: Colors.black),
                                                  enabled: true,
                                                  validator: (val) {
                                                    if (val == null || val.trim().isEmpty) {
                                                      return 'Please enter an offerPrice';
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    // Container(
                    //   height: 270,
                    //   child: ListView.builder(
                    //     scrollDirection: Axis.horizontal,
                    //     itemCount: functionProvider.regionsList.length,
                    //     itemBuilder: (context, index) {
                    //       RegionModel region = functionProvider.regionsList[index];
                    //       Widget textFieldGroup;
                    //       switch(region.regionName.toLowerCase()) {
                    //         case 'dubai':
                    //           textFieldGroup = buildTextFieldGroup_Dubai(region.regionName);
                    //           break;
                    //         case 'abu dhabi':
                    //           textFieldGroup = buildTextFieldGroup_AbuDhabi(region.regionName);
                    //           break;
                    //         case 'al ain':
                    //           textFieldGroup = buildTextFieldGroup_AlAin(region.regionName);
                    //           break;
                    //         case 'sharjah':
                    //           textFieldGroup = buildTextFieldGroup_Sharja(region.regionName);
                    //           break;
                    //         case 'ajman':
                    //           textFieldGroup = buildTextFieldGroup_Ajman(region.regionName);
                    //           break;
                    //         default:
                    //         // Fallback case if region name doesn't match any cases
                    //           textFieldGroup = buildTextFieldGroup_Dubai(region.regionName);
                    //           break;
                    //       }
                    //
                    //       return Container(
                    //         width: 230,
                    //         margin: EdgeInsets.only(right: 10),
                    //         child: textFieldGroup,
                    //       );
                    //     },
                    //   ),
                    // ),
                    sizedBoxHT20,
                    Row(
                      children: [
                        Expanded(
                            child: SecondaryButton_Widget(
                                text: 'Cancel', onPressed: () {
                                  back(context);
                            })),
                        sizedBoxWT15,
                        Expanded(
                          child: PrimaryButton_Widget(
                            text: 'Update',
                            child:   value.isUpdating
                            ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                              : null,
                          onPressed: value.isUpdating
                              ? null // Disable button during loading
                              : ()  async{
                              if (!_formKey.currentState!.validate()) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please fill all required fields!'),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                                return;
                              }

                              if (functionProvider.selectedCategoryForProducts == 'Select Category') {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Please select a category!'),
                                    backgroundColor: Colors.red,
                                    behavior: SnackBarBehavior.floating,
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                                return;
                              }

                              final targetDocId = docId.isNotEmpty ? docId : productId;
                              await value.updateProductImage(targetDocId);
                              await value.editProductDetails(productId, targetDocId, context1);
                            },
                          ),
                        ),

                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }

}

// Widget buildTextFieldGroup(String location) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text_Widget(
//         text: location,
//         fontSize: 16,
//         fontweight: wt400,
//       ),
//       SizedBox(height: 10),
//       buildTextField('Off %', '5', null, null, null),
//       SizedBox(height: 10),
//       buildTextField('Price', '10 AED', null, null, null),
//       SizedBox(height: 10),
//       buildTextField('Offer Price', '9 AED', null, null, null),
//     ],
//   );
// }

Widget buildTextField(
    String label,
    String hint,
    double? width,
    double? height,
    int? maxline,
    TextEditingController controller,
    {bool redOnly=false,String? Function(String?)? validator,}) {
  return Container(
    width: width ?? double.infinity,
    margin: EdgeInsets.symmetric(horizontal: 4),
    padding: EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 1,
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        SizedBox(
          height: height ?? 30,
          child: TextField(
            readOnly: redOnly,
            controller: controller,
            maxLines: maxline ?? 1,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 0),
              hintText: hint,
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            onChanged: (text) {
              // Handle the text input
              print('Input: $text');
            },
          ),
        )
      ],
    ),
  );
}


class CategoryDropDown extends StatelessWidget {
  CategoryDropDown({super.key});
  final List<String> categories = [
    'Select Category',
    'Pet Bottles',
    'Five Gallon Bottle',
    'Accessories',
    'Spare Parts',
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 6,
        horizontal: 11,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Category',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
          SizedBox(
            height: 30,
            width: 250,
            child: Consumer<AdminProvider>(
              builder: (context, categoryProvider, child) {
                // Make sure value exists in items list
                String currentValue = categories.contains(categoryProvider.selectedCategoryForProducts)
                    ? categoryProvider.selectedCategoryForProducts
                    : 'Select Category';

                return DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: currentValue,
                    items: categories.map((category) {
                      return DropdownMenuItem<String>(
                        value: category,
                        child: Text(
                          category,
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        categoryProvider.updateCategoryForProducts(value);
                      }
                    },
                    icon: Icon(Icons.keyboard_arrow_down_outlined,
                        color: Colors.black),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
