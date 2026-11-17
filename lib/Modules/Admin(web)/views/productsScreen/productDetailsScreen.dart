import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/productEditScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/productsScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';
import '../../models/adminModels.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';
import '../homeScreen/home_screen.dart';
import 'Widget/AbuDhabiTextFieldGroup.dart';
import 'Widget/AjmanTextFieldGroup.dart';
import 'Widget/AlAlinTextfieldGroup.dart';
import 'Widget/DubaiTextFieldFroup.dart';
import 'Widget/SharjaTextFieldGroup.dart';

class ProductDetailsScreen extends StatelessWidget {
  final String productId;
  final String docId;
  final String productImage;
  final String productName;
  final String productCategoryName;
  final Map<String, dynamic> productPrice;

  const ProductDetailsScreen({
    super.key,
    required this.productId,
    required this.docId,
    required this.productImage,
    required this.productName,
    required this.productCategoryName,
    required this.productPrice,
  });

  @override
  Widget build(BuildContext context) {
    print(productCategoryName +
        productPrice.toString() +
        "ssssssssssssssssssssseeeeeeeeeeeeeeeeessssssssss");
    final functionProvider = Provider.of<AdminProvider>(context, listen: false);
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   functionProvider.selectedCategoryForProducts = productCategoryName;
    //   functionProvider.setSelectedCategory(productCategoryName);
    //
    //   // Check if allRegionsPrice exists and is not empty
    //   if (productPrice.isNotEmpty && productPrice['allRegionsPrice'] != null) {
    //     List<dynamic> allRegionsPrice = productPrice['allRegionsPrice'];
    //     print("All Regions Price: $allRegionsPrice");
    //
    //     // Iterate over regionsList to match with allRegionsPrice
    //     functionProvider.regionsList.asMap().forEach((index, region) {
    //       if (index < allRegionsPrice.length) {
    //         var priceData = allRegionsPrice[index];
    //         String regionId = region.regionId;
    //
    //         print("Mapping region ${region.regionName} to $regionId");
    //
    //         functionProvider.getDiscountController(regionId).text =
    //             (priceData['offPrice'] ?? 0.0).toString();
    //         functionProvider.getPriceController(regionId).text =
    //             (priceData['price'] ?? 0.0).toString();
    //         functionProvider.getOfferPriceController(regionId).text =
    //             (priceData['offerPrice'] ?? 0.0).toString();
    //
    //         print("Price for $regionId: ${functionProvider.getPriceController(regionId).text}");
    //       }
    //     });
    //     functionProvider.notifyListeners(); // Trigger UI rebuild
    //   }
    // });
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      functionProvider.selectedCategoryForProducts = productCategoryName;
      functionProvider.setSelectedCategory(productCategoryName);

      if (productPrice.isNotEmpty && productPrice['allRegionsPrice'] != null) {
        List<dynamic> allRegionsPrice = productPrice['allRegionsPrice'];

        print("🔍 allRegionsPrice count: ${allRegionsPrice.length}");
        print("🔍 allRegionsPrice: $allRegionsPrice");

        for (var region in functionProvider.regionsList) {

          final match = allRegionsPrice
              .where((p) => p['region'] == region.regionName)
              .firstOrNull;

          if (match != null) {
            functionProvider.getDiscountController(region.regionId).text =
                (match['offPrice'] ?? 0.0).toString();
            functionProvider.getPriceController(region.regionId).text =
                (match['price'] ?? 0.0).toString();
            functionProvider.getOfferPriceController(region.regionId).text =
                (match['offerPrice'] ?? 0.0).toString();
            print("✅ ${region.regionName}: price=${match['price']}");
          } else {
            functionProvider.getDiscountController(region.regionId).text =
                "0.0";
            functionProvider.getPriceController(region.regionId).text = "0.0";
            functionProvider.getOfferPriceController(region.regionId).text =
                "0.0";
            print("❌ No match: ${region.regionName}");
          }
        }

        // Water price
        if (productCategoryName == "Five Gallon Bottle" &&
            productName == "Filled Five Gallon Bottle") {
          for (var region in functionProvider.regionsList) {
            try {
              final doc = await functionProvider.db
                  .collection("FIVE_GALLON_BOTTLE")
                  .doc(region.regionName)
                  .get();
              if (doc.exists) {
                final data = doc.data() as Map<String, dynamic>?;
                functionProvider.getWaterPriceController(region.regionId).text =
                    (data?["WATER_PRICE"] ?? 0.0).toString();
              } else {
                functionProvider.getWaterPriceController(region.regionId).text =
                    "0.0";
              }
            } catch (e) {
              functionProvider.getWaterPriceController(region.regionId).text =
                  "0.0";
            }
          }
        }

        functionProvider.notifyListeners();
      } else {
        print("❌ productPrice empty or allRegionsPrice null");
        print("productPrice keys: ${productPrice.keys.toList()}");
        print("allRegionsPrice value: ${productPrice['allRegionsPrice']}");
      }
    });

    final regions = functionProvider.regionsList;

    return Consumer<AdminProvider>(builder: (context1, value, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        appBar: Appbar_Widget(
          title: 'Product Details',
          onBackPressed: () {
            back(context);
          },
          fontSize: 16,
          fontWeight: wt600,
        ),
        body: Container(
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          height: 250,
                          width: 250,
                          decoration: BoxDecoration(
                            color: whiteF4F4,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: productImage.isNotEmpty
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
                          // child: productImage.isNotEmpty
                          //     ? Image.memory(
                          //   base64Decode(productImage),
                          //   fit: BoxFit.contain,
                          //   errorBuilder: (context, error, stackTrace) {
                          //     return Icon(
                          //       Icons.image_not_supported,
                          //       size: 50,
                          //       color: Colors.grey,
                          //     );
                          //   },
                          // )
                          //     : Icon(
                          //   Icons.image_not_supported,
                          //   size: 50,
                          //   color: Colors.grey,
                          // ),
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
                              buildTextField(
                                  'Product Name',
                                  'Riviere 500ml Bottle',
                                  270,
                                  null,
                                  null,
                                  value.productNameController,
                                  redOnly: true),
                              sizedBoxHT10,
                              buildTextField(
                                  'Description',
                                  'Riviere 500ml Bottle',
                                  270,
                                  73,
                                  3,
                                  value.productDescriptionController,
                                  redOnly: true),
                              sizedBoxHT10,
                              buildTextField(
                                  'Item Code',
                                  'Item Code',
                                  270,
                                  null,
                                  null,
                                  value.itemCodeController,
                                  redOnly: true),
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
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: '  • Format: JPG, PNG',
                              fontSize: 12,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            // Edit Container
                            SizedBox(
                              width: 200,
                            ),
                            if (value.canEdit('products'))
                              InkWell(
                                onTap: () {
                                  value.selectedProductImage = null;
                                  print("productidddddddddddd"+productId);
                                  callNext(
                                      ProductEditPage(
                                        productPrice: productPrice,
                                        productImage: productImage,
                                        productName: productName,
                                        productId: productId,
                                        productCategoryName: productCategoryName,
                                        docId: docId,
                                      ),
                                      context);
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.white, // Fill color white
                                    borderRadius: BorderRadius.circular(30),
                                    border: Border.all(color: Color(0xFF2C3F9D)),
                                  ),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        "assets/editIcons.png",
                                        scale: 5,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            if (value.canEdit('products') && value.canDelete('products'))
                              sizedBoxWT10,
                            if (value.canDelete('products'))
                              InkWell(
                                onTap: () {
                                  showDeleteConfirmationDialoggg(
                                    context,
                                    sub:
                                        "Are you sure you want to delete the product?",
                                    cancelText: "Cancel",
                                    okText: "Delete",
                                    onOkPressed: () {
                                      value.deletedProducts(productId, context);
                                    },
                                  );
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: red04700),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.delete_outline_outlined,
                                        color: Colors.red,
                                        size: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                          ],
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
                                ? Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: Color(0xffF4F4F4),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12.0,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Water Price ',
                                          style: TextStyle(
                                              fontSize: 13,
                                              color: Color(0xff545454)),
                                        ),
                                        TextFormField(
                                          controller: functionProvider
                                              .getWaterPriceController(
                                                  region.regionId),
                                          keyboardType: TextInputType.number,
                                          decoration: InputDecoration(
                                            contentPadding:
                                                EdgeInsets.only(left: 0),
                                            hintText: " ",
                                            hintStyle:
                                                TextStyle(color: Colors.grey),
                                            border: OutlineInputBorder(
                                                borderSide: BorderSide.none),
                                          ),
                                          readOnly: true,
                                          style: TextStyle(fontSize: 16),
                                          onChanged: (value) {
                                            final priceText = functionProvider
                                                .getPriceController(
                                                    region.regionId)
                                                .text
                                                .trim();
                                            final discountText = value.trim();

                                            // if (priceText.isNotEmpty && discountText.isNotEmpty) {
                                            //   functionProvider.calculateOfferPrice(region.regionId);
                                            // }
                                          },
                                          validator: (value) {
                                            if (value == null ||
                                                value.trim().isEmpty) {
                                              return 'Please enter a offPrice';
                                            }
                                            return null;
                                          },
                                        ),
                                      ],
                                    ),
                                  )
                                : SizedBox(),
                            sizedBoxHT15,
                            // Off % field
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
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none),
                                    ),
                                    style: TextStyle(fontSize: 16),
                                    onChanged: (value) {
                                      // functionProvider.calculateOfferPrice(region.regionId);
                                    },
                                    readOnly: true,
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
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none),
                                    ),
                                    style: TextStyle(fontSize: 16),
                                    onChanged: (value) {
                                      functionProvider
                                          .calculateOfferPrice(region.regionId);
                                    },
                                    readOnly: true,
                                  ),
                                ],
                              ),
                            ),
                            // this my detail page map.............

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
                                    enabled: false,
                                  ),
                                ],
                              ),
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
                //           textFieldGroup = buildTextFieldGroup_Dubai(region.regionName,);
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
                // Row(
                //   children: [
                //     Expanded(
                //         child: SecondaryButton_Widget(
                //             text: 'Cancel', onPressed: () {})),
                //     sizedBoxWT15,
                //     Expanded(
                //         child: PrimaryButton_Widget(text: 'Save', onPressed: () {}))
                //   ],
                // )
              ],
            ),
          ),
        ),
      );
    });
  }
}

// Widget buildTextFieldGroup(String location) {
//   return Consumer<AdminController>(
//     builder: (context1,value2,child) {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text_Widget(
//             text: location,
//             fontSize: 16,
//             fontweight: wt400,
//           ),
//           SizedBox(height: 10),
//           buildTextField('Off %', '5', null, null, null,),
//           SizedBox(height: 10),
//           buildTextField('Price', '10 AED', null, null, null),
//           SizedBox(height: 10),
//           buildTextField('Offer Price', '9 AED', null, null, null),
//         ],
//       );
//     }
//   );
// }

Widget buildTextField(String label, String hint, double? width, double? height,
    int? maxline, TextEditingController controller,
    {bool redOnly = false}) {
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
              hintStyle: TextStyle(color: Colors.grey),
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
    'Five Gallon Bottle',
    'Pet Bottles',
    'Accessories',
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, categoryProvider, child) {
        // For debugging - print the current value
        print(
            "CURRENT CATEGORY VALUE: ${categoryProvider.selectedCategoryForProducts}");

        String currentValue = categoryProvider.selectedCategoryForProducts;

        // Don't replace with 'Select Category' unless it's empty
        if (currentValue.isEmpty) {
          currentValue = 'Select Category';
        }

        return Container(
          padding: const EdgeInsets.symmetric(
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
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    currentValue,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
