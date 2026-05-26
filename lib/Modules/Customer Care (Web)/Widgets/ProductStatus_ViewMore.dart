import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Salesman/controllers/customerDetailScreenController.dart';

class ProductStatus_ViewMore extends StatefulWidget {
  const ProductStatus_ViewMore({super.key});

  @override
  State<ProductStatus_ViewMore> createState() => _ProductStatus_ViewMoreState();
}

class _ProductStatus_ViewMoreState extends State<ProductStatus_ViewMore> {
  bool _isDropdownVisible = false;

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 5, bottom: 5),
      child: Column(
        children: [
          _isDropdownVisible
              ?
              //  sizedBoxHT25,
              // if (_isDropdownVisible)

              Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Product Status",
                          fontSize: font12,
                          fontweight: wt600,
                          color: black1111,
                        ),
                        InkWell(
                          onTap: _toggleDropdown,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _isDropdownVisible
                                  ? Row(
                                      children: [
                                        Text_Widget(
                                          text: "View Less",
                                          fontSize: font9,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        const Icon(
                                          Icons.keyboard_arrow_up,
                                          color: blue3F9D,
                                          size: 10,
                                        ),
                                      ],
                                    )
                                  : Row(
                                      children: [
                                        Text_Widget(
                                          text: "View More",
                                          fontSize: font9,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        const Icon(
                                          Icons.keyboard_arrow_down,
                                          color: blue3F9D,
                                          size: 10,
                                        ),
                                      ],
                                    ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    //1st Row
                    Consumer<CustomerDetailsProvider>(
                        builder: (context32, customerPro, child) {
                      return ProductGridView(
                        inHandProductData: customerPro.inHandProductData,
                      );
                    })
                  ],
                )
              : Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                          text: "Product Status",
                          fontSize: font12,
                          fontweight: wt600,
                          color: black1111,
                        ),
                        InkWell(
                          onTap: _toggleDropdown,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _isDropdownVisible
                                  ? Row(
                                      children: [
                                        Text_Widget(
                                          text: "View Less",
                                          fontSize: font9,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_up,
                                          color: blue3F9D,
                                          size: 10,
                                        ),
                                      ],
                                    )
                                  : Row(
                                      children: [
                                        Text_Widget(
                                          text: "View More",
                                          fontSize: font9,
                                          fontweight: wt500,
                                          color: blue3F9D,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_down,
                                          color: blue3F9D,
                                          size: 10,
                                        ),
                                      ],
                                    ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    //                 Padding(
                    //                   padding: const EdgeInsets.symmetric(horizontal: 20),
                    //                   child: Row(
                    //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //                     children: [
                    //
                    //
                    //
                    // ],
                    //                   ),
                    //                 ),

                    Consumer<CustomerDetailsProvider>(
                      builder: (context2, customerPro, child) {
                        final inHandData = customerPro.inHandProductData;

                        if (inHandData == null || inHandData.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Center(
                              child: Text_Widget(
                                text: "No products available",
                                fontSize: font14,
                                color: black1111,
                                fontweight: wt400,
                              ),
                            ),
                          );
                        }

                        List<Widget> productColumns = [];

                        try {
                          // Add Five Gallon Bottle if it exists and has count > 0
                          final fiveGallonData = inHandData['fiveGallonBottle'];
                          if (fiveGallonData != null) {
                            final depositData = fiveGallonData['deposit'];
                            final facilityData = fiveGallonData['facility'];

                            final depositNet = (depositData is Map &&
                                    depositData.containsKey('net'))
                                ? (depositData['net'] ?? 0.0).toDouble()
                                : 0.0;
                            final facilityNet = (facilityData is Map &&
                                    facilityData.containsKey('net'))
                                ? (facilityData['net'] ?? 0.0).toDouble()
                                : 0.0;
                            final totalCount =
                                (depositNet + facilityNet).toInt();

                            if (totalCount > 0) {
                              productColumns.add(
                                _buildProductColumn(
                                    imagePath: "assets/bottle_Img.png",
                                    count:
                                        totalCount.toString().padLeft(2, '0'),
                                    name: "Five Gallon",
                                    scale: 3.0,
                                    isNetworkImage: false),
                              );
                            }
                          }

                          // Add Products from database
                          final products = inHandData['products'];
                          if (products != null && products is Map) {
                            products.forEach((productId, productData) {
                              if (productData is Map) {
                                final productName =
                                    productData['name']?.toString() ??
                                        'Unknown Product';
                                final imageUrl =
                                    productData['image']?.toString() ?? '';
                                final totalCount =
                                    (productData['totalCount'] ?? 0.0).toInt();

                                if (totalCount > 0) {
                                  // Use network image if available, otherwise use a default asset
                                  // String imagePath = imageUrl.isNotEmpty ? imageUrl : getProductImage(productName);
                                  // String imagePath = getProductImage(productName);
                                  // String imagePath = imageUrl;
                                  // ? imageUrl
                                  // : getProductImage(productName);
                                  // bool isNetworkImage = imageUrl.isNotEmpty;

                                  productColumns.add(
                                    _buildProductColumn(
                                      imagePath: imageUrl,
                                      count:
                                          totalCount.toString().padLeft(2, '0'),
                                      name: productName,
                                      scale: 5,
                                      isNetworkImage: true,
                                    ),
                                  );
                                }
                              }
                            });
                          }
                        } catch (e) {
                          debugPrint(
                              'Error processing in-hand products data: $e');
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Center(
                              child: Text_Widget(
                                text: "Error loading products",
                                fontSize: font14,
                                color: Colors.red,
                                fontweight: wt400,
                              ),
                            ),
                          );
                        }

                        if (productColumns.isEmpty) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Center(
                              child: Text_Widget(
                                text: "No products in hand",
                                fontSize: font14,
                                color: black1111,
                                fontweight: wt400,
                              ),
                            ),
                          );
                        }

                        // If there are too many products for a single row, use a wrap or scrollable row
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: productColumns.length <= 6
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: productColumns,
                                )
                              : SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: productColumns
                                        .map((column) => Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 15),
                                              child: column,
                                            ))
                                        .toList(),
                                  ),
                                ),
                        );
                      },
                    ),
                  ],
                )
        ],
      ),
    );
  }
}

Widget _buildProductItem({
  required String imagePath,
  required String productName,
  required String count,
  required bool isAsset,
}) {
  return Column(
    children: [
      Row(
        children: [
          Image.asset(
            imagePath,
            scale: 3,
          ),
          Text_Widget(
            text: count,
            fontSize: font13,
            color: black1111,
            fontweight: wt600,
          )
        ],
      ),
      Text_Widget(
        text: productName,
        fontSize: font9,
        color: black1111,
        fontweight: wt400,
      )
    ],
  );
}

class ProductDisplayWidget extends StatelessWidget {
  final String productName;
  final String imageAsset;
  final Map<String, dynamic> facilityData;
  final Map<String, dynamic> secondRowData;
  final String secondRowLabel;
  final double total;
  final bool isNetworkImage;

  const ProductDisplayWidget({
    Key? key,
    required this.productName,
    required this.imageAsset,
    required this.facilityData,
    required this.secondRowData,
    required this.secondRowLabel,
    required this.total,
    required this.isNetworkImage,
  }) : super(key: key);

  Widget buildDataRow(String label, Map<String, dynamic> data, double width) {
    return Row(
      children: [
        Text_Widget(
          text: label,
          fontSize: font9,
          color: grey5454,
          fontweight: wt500,
        ),
        SizedBox(width: label == "Sale" ? 20 : 8),
        Container(
          width: width / 52,
          decoration: BoxDecoration(color: whiteFFFF),
          child: Center(
            child: Text_Widget(
              text: "${data['issued'] ?? 0}",
              fontSize: font9,
              color: grey5454,
              fontweight: wt500,
            ),
          ),
        ),
        SizedBox(width: 25),
        Container(
          width: width / 52,
          decoration: BoxDecoration(color: whiteFFFF),
          child: Center(
            child: Text_Widget(
              text: "${data['return'] ?? 0}",
              fontSize: font9,
              color: grey5454,
              fontweight: wt500,
            ),
          ),
        ),
        SizedBox(width: 25),
        Container(
          width: width / 52,
          decoration: BoxDecoration(color: whiteFFFF),
          child: Center(
            child: Text_Widget(
              text: "${data['net'] ?? 0}",
              fontSize: font9,
              color: grey5454,
              fontweight: wt500,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildHeaderRow() {
    return Row(
      children: [
        SizedBox(width: 42),
        Text_Widget(
          text: "Issued",
          fontSize: font9,
          color: grey5454,
          fontweight: wt500,
        ),
        SizedBox(width: 25),
        Text_Widget(
          text: "Return",
          fontSize: font9,
          color: grey5454,
          fontweight: wt500,
        ),
        SizedBox(width: 30),
        Text_Widget(
          text: "Net",
          fontSize: font9,
          color: grey5454,
          fontweight: wt500,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        Container(
          height: height / 9,
          width: width / 4.5,
          decoration: BoxDecoration(
            color: whiteF4F4,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Product Image
                // Padding(
                //   padding: const EdgeInsets.only(top: 15),
                //   child: CircleAvatar(
                //     backgroundColor: whiteFFFF,
                //     radius: 23,
                //     child: imageAsset.isNotEmpty
                //         ? Padding(
                //           padding: EdgeInsets.all(!isNetworkImage?0:7.0),
                //           child: Image.network(
                //             !isNetworkImage
                //             ? imageAsset
                //             : "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$imageAsset",
                //             scale: 6,),
                //         )
                //         : null,
                //   ),
                // ),

                // Data Section
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Header Row
                          buildHeaderRow(),
                          SizedBox(height: 3),

                          // Facility Row (only if secondRowLabel is not "Deposit")
                          if (secondRowLabel != "Deposit")
                            buildDataRow("facility", facilityData, width),
                          if (secondRowLabel != "Deposit") SizedBox(height: 3),

                          // Second Row (Deposit/Sale)
                          buildDataRow(secondRowLabel, secondRowData, width),

                          // Facility Row (only if secondRowLabel is "Deposit")
                          if (secondRowLabel == "Deposit") SizedBox(height: 3),
                          if (secondRowLabel == "Deposit")
                            buildDataRow("Facility ", facilityData, width),
                        ],
                      ),
                    ),
                  ],
                ),

                // Total Section
                Column(
                  children: [
                    SizedBox(height: 20),
                    Text_Widget(
                      text: productName == "Five Gallon Bottle"
                          ? "Deposit"
                          : "Total",
                      fontSize: font9,
                      color: grey5454,
                      fontweight: wt500,
                    ),
                    SizedBox(height: 5),
                    Text_Widget(
                      text:
                          "${total.toStringAsFixed(total.truncateToDouble() == total ? 0 : 1)}\nAED",
                      textAlign: TextAlign.center,
                      fontSize: font10,
                      color: blue3F9D,
                      fontweight: wt600,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Positioned Product Name
        Positioned(
          left: width / 72,
          top: width / 350,
          child: Container(
            height: height / 45,
            width: _getNameContainerWidth(width),
            decoration: BoxDecoration(
              color: blueF3FF,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text_Widget(
                text: productName,
                fontSize: font14,
                fontweight: wt500,
                color: black1111,
              ),
            ),
          ),
        ),
      ],
    );
  }

  double _getNameContainerWidth(double width) {
    // Adjust width based on product name length
    if (productName.length > 15) {
      return width / 8; // Wider for longer names
    } else if (productName.length > 10) {
      return width / 10;
    } else {
      return width / 25; // Narrower for short names like "Rak"
    }
  }
}

// Updated usage in your Column widget:
class ProductGridView extends StatelessWidget {
  final Map<String, dynamic> inHandProductData;

  const ProductGridView({Key? key, required this.inHandProductData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Widget> allProducts = [];

    // Add Five Gallon Bottle if exists
    if (inHandProductData.containsKey('fiveGallonBottle')) {
      allProducts.add(
        ProductDisplayWidget(
          productName: "Five Gallon Bottle",
          imageAsset: "assets/Bottle.png",
          // imageAsset: inHandProductData['fiveGallonBottle']['image'],
          facilityData: inHandProductData['fiveGallonBottle']['facility'],
          secondRowData: inHandProductData['fiveGallonBottle']['deposit'],
          secondRowLabel: "Deposit",
          total: inHandProductData['fiveGallonBottle']['total'].toDouble(),
          isNetworkImage: false,
        ),
      );
    }

    // Add all other products
    if (inHandProductData.containsKey('products')) {
      for (var entry in inHandProductData['products'].entries) {
        final product = entry.value;
        allProducts.add(
          ProductDisplayWidget(
            productName: product['name'],
            imageAsset: product['image'],
            facilityData: product['facility'],
            secondRowData: product['sale'],
            secondRowLabel: "Sale",
            total: product['total'].toDouble(),
            isNetworkImage: true,
          ),
        );
      }
    }

    // Create grid layout with 2 items per row
    List<Widget> rows = [];
    for (int i = 0; i < allProducts.length; i += 2) {
      List<Widget> rowChildren = [allProducts[i]];

      if (i + 1 < allProducts.length) {
        rowChildren.add(allProducts[i + 1]);
      } else {
        // Add empty space if odd number of products
        rowChildren
            .add(SizedBox(width: MediaQuery.of(context).size.width / 4.5));
      }

      rows.add(
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: rowChildren,
        ),
      );

      // Add spacing between rows except for the last one
      if (i + 2 < allProducts.length) {
        rows.add(SizedBox(height: 20));
      }
    }

    return Column(
      children: rows,
    );
  }
}

class ProductGridViewForAdmin extends StatelessWidget {
  final Map<String, dynamic> inHandProductData;

  const ProductGridViewForAdmin({Key? key, required this.inHandProductData})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Widget> allProducts = [];

    // Add Five Gallon Bottle if exists
    if (inHandProductData.containsKey('fiveGallonBottle')) {
      allProducts.add(
        ProductDisplayWidget(
          productName: "Five Gallon Bottle",
          imageAsset: "assets/Bottle.png",
          // imageAsset: inHandProductData['fiveGallonBottle']['image'],
          facilityData: inHandProductData['fiveGallonBottle']['facility'],
          secondRowData: inHandProductData['fiveGallonBottle']['deposit'],
          secondRowLabel: "Deposit",
          total: inHandProductData['fiveGallonBottle']['total'].toDouble(),
          isNetworkImage: false,
        ),
      );
    }

    // Add all other products
    if (inHandProductData.containsKey('products')) {
      for (var entry in inHandProductData['products'].entries) {
        final product = entry.value;
        allProducts.add(
          ProductDisplayWidget(
            productName: product['name'],
            imageAsset: product['image'],
            facilityData: product['facility'],
            secondRowData: product['sale'],
            secondRowLabel: "Sale",
            total: product['total'].toDouble(),
            isNetworkImage: true,
          ),
        );
      }
    }

    // Create grid layout with 2 items per row
    List<Widget> rows = [];
    for (int i = 0; i < allProducts.length; i += 2) {
      List<Widget> rowChildren = [allProducts[i]];

      if (i + 1 < allProducts.length) {
        rowChildren.add(allProducts[i + 1]);
      } else {
        // Add empty space if odd number of products
        rowChildren
            .add(SizedBox(width: MediaQuery.of(context).size.width / 4.5));
      }

      rows.add(
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: rowChildren,
        ),
      );

      // Add spacing between rows except for the last one
      if (i + 2 < allProducts.length) {
        rows.add(SizedBox(height: 20));
      }
    }

    return Column(
      children: rows,
    );
  }
}

String getProductImage(String productName) {
  switch (productName) {
    case 'Mini Water Dispenser':
      return 'assets/icons/miniwaterdispenser.png';
    case 'Hot & Cool Dispenser':
      return 'assets/hot_and_cool_dispenser.png';
    case 'Manual pump':
      return "assets/manual pump.png"; // Underscore added for consistency
    case 'Bottle Rak':
      return 'assets/bottleRak.png';
    default:
      return 'assets/bottleRak.png'; // Return empty string if no match
  }
}

Widget _buildProductColumn({
  required String imagePath,
  required String count,
  required String name,
  required double scale,
  bool isNetworkImage = false,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // SizedBox(
          //   width: 40,
          //   height: 40,
          //   child:Padding(
          //     padding: EdgeInsets.all(!isNetworkImage?0:7.0),
          //     child: Image.network(
          //       !isNetworkImage?imagePath:
          //       "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$imagePath",
          //       scale: scale,
          //       errorBuilder: (context, error, stackTrace) {
          //         return Container(
          //           width: 30,
          //           height: 30,
          //           color: Colors.grey[300],
          //           child: Icon(Icons.image_not_supported, size: 20),
          //         );
          //       },
          //     ),
          //   ),
          // ),
          // SizedBox(width: 5),
          Text_Widget(
            text: count,
            fontSize: font13,
            color: black1111,
            fontweight: wt600,
            textAlign: TextAlign.start,
          ),
        ],
      ),
      SizedBox(height: 4),
      SizedBox(
        width: 80, // Fixed width to prevent overflow
        child: Text_Widget(
          text: name,
          fontSize: font9,
          color: black1111,
          fontweight: wt400,
        ),
      ),
    ],
  );
}
