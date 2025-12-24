import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import 'bottleConsumption.dart';
import 'package:provider/provider.dart';
class In_hand_Products extends StatelessWidget {
  String customerId;
  In_hand_Products({super.key,required this.customerId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,

      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              scrolledUnderElevation: 0,
              leading: IconButton(
                onPressed: () {
                  back(context);
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                ),
              ),
              centerTitle: true,
              title: Text(
                'In Hand Products',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: wt500,
                  fontSize: width / 22.83,
                ),
              ),
              backgroundColor:Colors.grey.withOpacity(0.10),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: LinearGradient(
                              colors: [
                                blue5BCC,
                                blue9CFE, // blue9CFE
                                blue5BCC, // blue5BCC
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          height: height/8,
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          child: SizedBox(
                            width: width * 1,
                            child: Stack(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 5,left: 16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
              
                                      RichText(
                                        text: TextSpan(
                                          text: '32.5',
                                          style: TextStyle(
                                            fontSize: 61,
                                            color: whiteFFFF,
                                            fontWeight: wt700,
                                          ),
                                          children: <TextSpan>[
                                            TextSpan(
                                              text: 'AED ',
                                              style: TextStyle(
                                                fontSize: 32,
                                                color: whiteFFFF,
                                                fontWeight: wt700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
              
                                      Padding(
                                        padding: const EdgeInsets.only(left: 8.0),
                                        child: Text_Widget(
                                          text: "Deposit Amount",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: whiteFFFF,
                                        ),
                                      ),
                                      sizedBoxHT15,
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                            left: 320,
                            bottom: 78,
                            child: Image.asset("assets/Riviere logo arabic.png",scale: 4,)),
                        Positioned(
                          left: 320,
                          bottom: 25,
                          child: const Stack(
                            children: [
                              SizedBox(
                                width: 70,
                                child: Icon(
                                  Icons.circle,
                                  size: 23,
                                  color: blue7BD7,
                                ),
                              ),
                              Positioned(
                                right: 12,
                                child: Icon(
                                  Icons.circle,
                                  size: 23,
                                  color: blueCEF3,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT15,
                    // ListView.builder(
                    //   physics: NeverScrollableScrollPhysics(),
                    //   itemCount: 6,
                    //   shrinkWrap: true,
                    //   itemBuilder: (BuildContext context, int index) {
                    //
                    //     // Names List
                    //     List<String> names = [
                    //       "Five Gallon Bottle",
                    //       "Mini Water Dispenser",
                    //       "Hot & Cool Dispenser ",
                    //       "Manual Pump",
                    //       "Rak",
                    //       "Others"
                    //     ];
                    //
                    //     // Images List
                    //     List<String> images = [
                    //       "assets/Bottle.png",
                    //       "assets/icons/miniwaterdispenser.png",
                    //       "assets/hot&Cool Dispenser.png",
                    //       "assets/manual pump.png",
                    //       "assets/bottleRak.png",
                    //       ""
                    //     ];
                    //
                    //     return InkWell(
                    //       onTap: (){
                    //         callNext(bottleConsumption(), context);
                    //       },
                    //       child: Padding(
                    //         padding: const EdgeInsets.all(8.0),
                    //         child: Stack(
                    //           children: [
                    //             Container(
                    //               padding: EdgeInsets.only(top: 20),
                    //               child: Container(
                    //                 margin: EdgeInsets.symmetric(horizontal: 15),
                    //                 height: height / 7,
                    //                 width: width / 1,
                    //                 decoration: BoxDecoration(
                    //                     color: whiteF4F4,
                    //                     borderRadius: BorderRadius.circular(15)),
                    //                 child: Padding(
                    //                   padding: const EdgeInsets.symmetric(
                    //                       horizontal: 15, vertical: 15),
                    //                   child: Row(
                    //                     mainAxisAlignment:
                    //                     MainAxisAlignment.spaceBetween,
                    //                     children: [
                    //                       Padding(
                    //                         padding: const EdgeInsets.only(top: 15),
                    //                         child: CircleAvatar(
                    //                           backgroundColor: whiteFFFF,
                    //                           radius: 35,
                    //                           child: Image.asset(
                    //                             images[index],
                    //                             scale: 4,
                    //                           ),
                    //                         ),
                    //                       ),
                    //                       Padding(
                    //                         padding: EdgeInsets.only(top: 12),
                    //                         child: Column(
                    //                           children: [
                    //                             Column(
                    //                               crossAxisAlignment:
                    //                               CrossAxisAlignment.start,
                    //                               children: [
                    //
                    //                                 Row(
                    //                                   children: [
                    //                                     sizedBoxWT58,
                    //                                     Text_Widget(
                    //                                       text: "Issued",
                    //                                       fontSize: font10,
                    //                                       color: grey5454,
                    //                                       fontweight: wt400,
                    //                                     ),
                    //                                     sizedBoxWT10,
                    //                                     Text_Widget(
                    //                                       text: "Return",
                    //                                       fontSize: font10,
                    //                                       color: grey5454,
                    //                                       fontweight: wt400,
                    //                                     ),
                    //                                     sizedBoxWT10,
                    //                                     Text_Widget(
                    //                                       text: "Net",
                    //                                       fontSize: font10,
                    //                                       color: grey5454,
                    //                                       fontweight: wt400,
                    //                                     )
                    //                                   ],
                    //                                 ),
                    //                                 sizedBoxHT8,
                    //                                 Row(
                    //                                   children: [
                    //                                     Text_Widget(
                    //                                       text: "Deposit",
                    //                                       fontSize: font12,
                    //                                       color: grey5454,
                    //                                       fontweight: wt400,
                    //                                     ),
                    //                                     sizedBoxWT10,
                    //                                     Container(
                    //                                       width: width / 12,
                    //                                       decoration: BoxDecoration(
                    //                                           color: whiteFFFF),
                    //                                       child: Center(
                    //                                         child: Text_Widget(
                    //                                           text: "5",
                    //                                           fontSize: font12,
                    //                                           color: black0000,
                    //                                           fontweight: wt400,
                    //                                         ),
                    //                                       ),
                    //                                     ),
                    //                                     sizedBoxWT8,
                    //                                     Container(
                    //                                       width: width / 12,
                    //                                       decoration: BoxDecoration(
                    //                                           color: whiteFFFF),
                    //                                       child: Center(
                    //                                         child: Text_Widget(
                    //                                           text: "0",
                    //                                           fontSize: font12,
                    //                                           color: black0000,
                    //                                           fontweight: wt400,
                    //                                         ),
                    //                                       ),
                    //                                     ),
                    //                                     sizedBoxWT8,
                    //                                     Container(
                    //                                       width: width / 12,
                    //                                       decoration: BoxDecoration(
                    //                                           color: whiteFFFF),
                    //                                       child: Center(
                    //                                         child: Text_Widget(
                    //                                           text: "5",
                    //                                           fontSize: font12,
                    //                                           color: grey5454,
                    //                                           fontweight: wt500,
                    //                                         ),
                    //                                       ),
                    //                                     ),
                    //                                   ],
                    //                                 ),
                    //                                 sizedBoxHT8,
                    //                                 Row(
                    //                                   children: [
                    //                                     Text_Widget(
                    //                                       text: "Facility",
                    //                                       fontSize: font12,
                    //                                       color: grey5454,
                    //                                       fontweight: wt400,
                    //                                     ),
                    //                                     sizedBoxWT14,
                    //                                     Container(
                    //                                       width: width / 12,
                    //                                       decoration: BoxDecoration(
                    //                                           color: whiteFFFF),
                    //                                       child: Center(
                    //                                         child: Text_Widget(
                    //                                           text: "5",
                    //                                           fontSize: font12,
                    //                                           color: black0000,
                    //                                           fontweight: wt400,
                    //                                         ),
                    //                                       ),
                    //                                     ),
                    //                                     sizedBoxWT8,
                    //                                     Container(
                    //                                       width: width / 12,
                    //                                       decoration: BoxDecoration(
                    //                                           color: whiteFFFF),
                    //                                       child: Center(
                    //                                         child: Text_Widget(
                    //                                           text: "0",
                    //                                           fontSize: font12,
                    //                                           color: black0000,
                    //                                           fontweight: wt400,
                    //                                         ),
                    //                                       ),
                    //                                     ),
                    //                                     sizedBoxWT8,
                    //                                     Container(
                    //                                       width: width / 12,
                    //                                       decoration: BoxDecoration(
                    //                                           color: whiteFFFF),
                    //                                       child: Center(
                    //                                         child: Text_Widget(
                    //                                           text: "5",
                    //                                           fontSize: font12,
                    //                                           color: black0000,
                    //                                           fontweight: wt400,
                    //                                         ),
                    //                                       ),
                    //                                     ),
                    //                                   ],
                    //                                 ),
                    //                               ],
                    //                             ),
                    //                           ],
                    //                         ),
                    //                       ),
                    //                       Padding(
                    //                         padding: EdgeInsets.only(top: 12),
                    //                         child: Column(
                    //                           children: [
                    //
                    //                             Text_Widget(
                    //                               text: "Total",
                    //                               fontSize: font10,
                    //                               color: grey5454,
                    //                               fontweight: wt400,
                    //                             ),
                    //                             sizedBoxHT5,
                    //                             Text_Widget(
                    //                               text: "32.5\nAED",
                    //                               fontSize: font15,
                    //                               color: blue3F9D,
                    //                               fontweight: wt600,
                    //                             ),
                    //                           ],
                    //                         ),
                    //                       ),
                    //
                    //                     ],
                    //                   ),
                    //
                    //                 ),
                    //               ),
                    //             ),
                    //
                    //             Positioned(
                    //               left: width / 12,
                    //               top: height/355,
                    //               child: Container(
                    //                 padding: EdgeInsets.symmetric(horizontal: 15,vertical: 8),
                    //                 // height: height / 30,
                    //                 // width: width / 2.5,
                    //                 decoration: BoxDecoration(
                    //                     color: blueF3FF,
                    //                     borderRadius: BorderRadius.circular(15)),
                    //                 child: Center(
                    //                   child: Text_Widget(
                    //                     text: names[index],
                    //                     fontSize: font14,
                    //                     fontweight: wt500,
                    //                     color: black1111,
                    //                   ),
                    //                 ),
                    //               ),
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //     );
                    //   },
                    // )
                    InHandProductsSection(customerId: customerId),

        ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InHandProductsSection extends StatelessWidget {
  final String customerId;

  const InHandProductsSection({
    Key? key,
    required this.customerId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerProvider>(
      builder: (context, provider, child) {

        /// Load once
        if (!provider.inHandProductIsLoading &&
            provider.inHandProductData.isEmpty) {
          provider.loadInHandProductData(customerId);
        }

        if (provider.inHandProductIsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return InHandProductsList(
          data: provider.inHandProductData,
        );
      },
    );
  }
}

class InHandProductsList extends StatelessWidget {
  final Map<String, dynamic> data;

  const InHandProductsList({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final List<Map<String, dynamic>> products = _buildProducts(data);

    if (products.isEmpty) {
      return const SizedBox();
    }

    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: products.length,
      itemBuilder: (context, index) {
        return InHandProductCard(
          product: products[index],
          width: width,
        );
      },
    );
  }

  /// ---------- DATA NORMALIZER ----------
  List<Map<String, dynamic>> _buildProducts(Map<String, dynamic> data) {
    List<Map<String, dynamic>> list = [];

    /// Five Gallon Bottle
    if (data.containsKey('fiveGallonBottle')) {
      final bottle = data['fiveGallonBottle'];

      list.add({
        "name": "Five Gallon Bottle",
        "image": "assets/Bottle.png",
        "facility": bottle['facility'] ?? {},
        "secondRow": bottle['deposit'] ?? {},
        "secondLabel": "Deposit",
        "total": (bottle['total'] ?? 0).toDouble(),
        "isNetwork": false,
      });
    }

    /// Accessories Products
    if (data.containsKey('products')) {
      data['products'].forEach((_, product) {
        list.add({
          "name": product['name'] ?? "",
          "image": product['image'] ?? "",
          "facility": product['facility'] ?? {},
          "secondRow": product['sale'] ?? {},
          "secondLabel": "Sale",
          "total": (product['total'] ?? 0).toDouble(),
          "isNetwork": true,
        });
      });
    }

    return list;
  }
}

class InHandProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final double width;

  const InHandProductCard({
    Key? key,
    required this.product,
    required this.width,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    final facility = product['facility'] as Map<String, dynamic>;
    final secondRow = product['secondRow'] as Map<String, dynamic>;

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Stack(
        children: [
          Container(
            padding: const EdgeInsets.only(top: 20),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              height: height / 7,
              width: width,
              decoration: BoxDecoration(
                color: whiteF4F4,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    /// IMAGE
                    CircleAvatar(
                      backgroundColor: whiteFFFF,
                      radius: 25,
                      child: product['isNetwork']
                          ? Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: Image.network(
                                                    product['image'],
                                                    fit: BoxFit.contain,
                                                    errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.image_not_supported);
                                                    },
                                                  ),
                          )
                          : Image.asset(product['image'], scale: 4),
                    ),

                    /// DATA
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _headerRow(),
                        const SizedBox(height: 3),

                        if (product['secondLabel'] != "Deposit")
                          _dataRow("Facility", facility, ),

                        if (product['secondLabel'] != "Deposit")
                          const SizedBox(height: 3),

                        _dataRow(
                            product['secondLabel'], secondRow, ),

                        if (product['secondLabel'] == "Deposit")
                          const SizedBox(height: 3),

                        if (product['secondLabel'] == "Deposit")
                          _dataRow("Facility", facility, ),
                      ],
                    ),

                    /// TOTAL
                    Column(
                      children: [
                        Text_Widget(
                          text: product['name'] == "Five Gallon Bottle"
                              ? "Deposit"
                              : "Total",
                          fontSize: font10,
                          color: grey5454,
                        ),
                        const SizedBox(height: 5),
                        Text_Widget(
                          text:
                          "${product['total'].toStringAsFixed(0)}\nAED",
                          fontSize: font15,
                          color: blue3F9D,
                          fontweight: wt600,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// NAME TAG
          Positioned(
            left: width / 12,
            top: height / 355,
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              decoration: BoxDecoration(
                color: blueF3FF,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text_Widget(
                text: product['name'],
                fontSize: font14,
                fontweight: wt500,
              ),
            ),
          ),
        ],
      ),
    );
  }

}

double _labelWidth = 20;
double _boxWidth = 20;
double _boxHeight = 10;

Widget _headerRow() {
  return Row(
    children:  [
      SizedBox(width: _labelWidth),
      _HeaderText("Issued"),
      SizedBox(width: 8),
      _HeaderText("Return"),
      SizedBox(width: 8),
      _HeaderText("Net"),
    ],
  );
}

class _HeaderText extends StatelessWidget {
  final String text;
  const _HeaderText(this.text);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: _boxWidth,
      child: Center(
        child: Text_Widget(
          text: text,
          fontSize: font10,
        ),
      ),
    );
  }
}


Widget _dataRow(String label, Map<String, dynamic> data) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      SizedBox(
        width: _labelWidth,
        child: Text_Widget(
          text: label,
          fontSize: font12,
        ),
      ),
      _valueBox(data['issued']),
      const SizedBox(width: 8),
      _valueBox(data['return']),
      const SizedBox(width: 8),
      _valueBox(data['net']),
    ],
  );
}

Widget _valueBox(dynamic value) {
  return SizedBox(
    width: _boxWidth,
    height: _boxHeight,
    child: DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: clFFFFFF,
      ),
      child: Center(
        child: Text_Widget(
          text: value.toString(),
          fontSize: font12,
        ),
      ),
    ),
  );
}



