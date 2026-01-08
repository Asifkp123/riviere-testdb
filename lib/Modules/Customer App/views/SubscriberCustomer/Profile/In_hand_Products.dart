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
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
                    // Stack(
                    //   children: [
                    //     Container(
                    //       decoration: BoxDecoration(
                    //         borderRadius: BorderRadius.circular(15),
                    //         gradient: LinearGradient(
                    //           colors: [
                    //             blue5BCC,
                    //             blue9CFE, // blue9CFE
                    //             blue5BCC, // blue5BCC
                    //           ],
                    //           begin: Alignment.topLeft,
                    //           end: Alignment.bottomRight,
                    //         ),
                    //       ),
                    //       height: height/8,
                    //       margin: EdgeInsets.symmetric(horizontal: 15),
                    //       child: SizedBox(
                    //         width: width * 1,
                    //         child: Stack(
                    //           children: [
                    //             Padding(
                    //               padding: const EdgeInsets.only(top: 5,left: 16),
                    //               child: Column(
                    //                 crossAxisAlignment: CrossAxisAlignment.start,
                    //                 mainAxisSize: MainAxisSize.min,
                    //                 children: [
                    //
                    //                   RichText(
                    //                     text: TextSpan(
                    //                       text: '32.5',
                    //                       style: TextStyle(
                    //                         fontSize: 61,
                    //                         color: whiteFFFF,
                    //                         fontWeight: wt700,
                    //                       ),
                    //                       children: <TextSpan>[
                    //                         TextSpan(
                    //                           text: 'AED ',
                    //                           style: TextStyle(
                    //                             fontSize: 32,
                    //                             color: whiteFFFF,
                    //                             fontWeight: wt700,
                    //                           ),
                    //                         ),
                    //                       ],
                    //                     ),
                    //                   ),
                    //
                    //                   Padding(
                    //                     padding: const EdgeInsets.only(left: 8.0),
                    //                     child: Text_Widget(
                    //                       text: "Deposit Amount",
                    //                       fontSize: font10,
                    //                       fontweight: wt400,
                    //                       color: whiteFFFF,
                    //                     ),
                    //                   ),
                    //                   sizedBoxHT15,
                    //                 ],
                    //               ),
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //     ),
                    //     Positioned(
                    //         left: 320,
                    //         bottom: 78,
                    //         child: Image.asset("assets/Riviere logo arabic.png",scale: 4,)),
                    //     Positioned(
                    //       left: 320,
                    //       bottom: 25,
                    //       child: const Stack(
                    //         children: [
                    //           SizedBox(
                    //             width: 70,
                    //             child: Icon(
                    //               Icons.circle,
                    //               size: 23,
                    //               color: blue7BD7,
                    //             ),
                    //           ),
                    //           Positioned(
                    //             right: 12,
                    //             child: Icon(
                    //               Icons.circle,
                    //               size: 23,
                    //               color: blueCEF3,
                    //             ),
                    //           ),
                    //         ],
                    //       ),
                    //     ),
                    //   ],
                    // ),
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
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: InHandProductsSection(customerId: customerId),
                    ),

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

        return InHandProductForCustomer();
      },
    );
  }
}

// class InHandProductsList extends StatelessWidget {
//   final Map<String, dynamic> data;
//
//   const InHandProductsList({
//     Key? key,
//     required this.data,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//
//     final List<Map<String, dynamic>> products = _buildProducts(data);
//
//     if (products.isEmpty) {
//       return const SizedBox();
//     }
//
//     return ListView.builder(
//       physics: const NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       itemCount: products.length,
//       itemBuilder: (context, index) {
//         return InHandProductForCustomer();
//       },
//     );
//   }
//
//
//   /// ---------- DATA NORMALIZER ----------
//   List<Map<String, dynamic>> _buildProducts(Map<String, dynamic> data) {
//     List<Map<String, dynamic>> list = [];
//
//     /// Five Gallon Bottle
//     if (data.containsKey('fiveGallonBottle')) {
//       final bottle = data['fiveGallonBottle'];
//
//       list.add({
//         "name": "Five Gallon Bottle",
//         "image": "assets/Bottle.png",
//         "facility": bottle['facility'] ?? {},
//         "secondRow": bottle['deposit'] ?? {},
//         "secondLabel": "Deposit",
//         "total": (bottle['total'] ?? 0).toDouble(),
//         "isNetwork": false,
//       });
//     }
//
//     /// Accessories Products
//     if (data.containsKey('products')) {
//       data['products'].forEach((_, product) {
//         list.add({
//           "name": product['name'] ?? "",
//           "image": product['image'] ?? "",
//           "facility": product['facility'] ?? {},
//           "secondRow": product['sale'] ?? {},
//           "secondLabel": "Sale",
//           "total": (product['total'] ?? 0).toDouble(),
//           "isNetwork": true,
//         });
//       });
//     }
//
//     return list;
//   }
// }
class InHandProductForCustomer extends StatelessWidget {
  const InHandProductForCustomer({super.key});
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    return Consumer<CustomerProvider>(
                  builder: (context54,customerPro,child) {
                    return customerPro.inHandProductIsLoading?
                    Container(
                        height: height/2,
                        alignment: Alignment.center,
                        child: const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(color: blue0DED,)),
                      ):
                    customerPro.inHandProductData.isNotEmpty? Column(
                      children: [
                        if (customerPro.inHandProductData.containsKey('fiveGallonBottle'))
                          Consumer<CustomerProvider>(
                            builder: (context,custPro,_) {
                              return InkWell(
                                onTap: () async {
                                  SharedPreferences prefs = await SharedPreferences.getInstance();
                                  String? custId = prefs.getString("customerId");
                                  custPro.fetchLast3ConsumptionHistory(custId!);
                                  custPro.getCustomerDetails(custId!).then((
                                      customerDetailsModel) async {
                                    callNext(bottleConsumption(customerData: customerDetailsModel!,),context);
                                  });                                },
                                child: FiveGallonDisplayWidget(
                                  productName: "Five Gallon Bottle",
                                  imageAsset: "assets/Bottle.png",
                                  facilityData: customerPro.inHandProductData['fiveGallonBottle']['facility'],
                                  secondRowData: customerPro.inHandProductData['fiveGallonBottle']['deposit'],
                                  secondRowLabel: "Deposit",
                                  total: customerPro.inHandProductData['fiveGallonBottle']['total'].toDouble(),
                                  fromWhere: 'Five Gallon Bottle',
                                ),
                              );
                            }
                          ),

                        sizedBoxHT5,

                        // Display all other products
                        if (customerPro.inHandProductData.containsKey('products'))
                          ...customerPro.inHandProductData['products'].entries.map((entry) {
                            final productId = entry.key;
                            final product = entry.value;
                            return Consumer<CustomerProvider>(
                                builder: (context,custPro,_) {
                                return InkWell(
                                  onTap: () async {
                                    SharedPreferences prefs = await SharedPreferences.getInstance();
                                    String? custId = prefs.getString("customerId");
                                    custPro.fetchLast3ConsumptionHistory(custId!);
                                    custPro.getCustomerDetails(custId!).then((
                                        customerDetailsModel) async {
                                      callNext(bottleConsumption(customerData: customerDetailsModel!,),context);
                                    });                                  },
                                  child: ProductDisplayWidget(
                                    productName: product['name'],
                                    // imageAsset: getProductImage(product['name']),
                                    imageAsset: product['image'],
                                    facilityData: product['facility'],
                                    secondRowData: product['sale'],
                                    secondRowLabel: "Sale",
                                    total: product['total'].toDouble(), fromWhere: 'Product',
                                  ),
                                );
                              }
                            );
                          }).toList(),
                      ],
                    ):Container(
                      height: height/2,
                      alignment: Alignment.center,
                      child: Text("No data found",style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600),),
                    );
                  }
              );
  }
}

class FiveGallonDisplayWidget extends StatelessWidget {
  final String productName;
  final String imageAsset;
  final Map<String, dynamic> facilityData;
  final Map<String, dynamic> secondRowData;
  final String secondRowLabel;
  final double total;
  final String fromWhere;

  const FiveGallonDisplayWidget({
    Key? key,
    required this.productName,
    required this.imageAsset,
    required this.facilityData,
    required this.secondRowData,
    required this.secondRowLabel,
    required this.total,
    required this.fromWhere,
  }) : super(key: key);

  // Widget buildDataRow(String label, Map<String, dynamic> data) {
  //   return Padding(
  //     padding: const EdgeInsets.only(left: 10, top: 5),
  //     child: Row(
  //       children: [
  //         SizedBox(
  //           width: 50,
  //           child: Text_Widget(
  //             text: label,
  //             fontSize: 12,
  //             color: black5454,
  //             fontweight: wt400,
  //           ),
  //         ),
  //         ...['issued', 'return', 'net'].map(
  //               (key) => Padding(
  //             padding: const EdgeInsets.symmetric(horizontal: 5),
  //             child: Container(
  //               padding: const EdgeInsets.symmetric(horizontal: 10),
  //               height: 22,
  //               constraints: const BoxConstraints(
  //                 minWidth: 25,
  //                 maxWidth: 42,
  //                 minHeight: 17,
  //               ),
  //               decoration: BoxDecoration(
  //                 color: Colors.white,
  //                 borderRadius: BorderRadius.circular(5),
  //                 border: Border.all(
  //                   color: CupertinoColors.inactiveGray.withOpacity(0.56),
  //                   width: 0.45,
  //                 ),
  //               ),
  //               child: Center(
  //                 child: Text_Widget(
  //                   // text: "${data[key]}",
  //                   text: ((data[key]) as num).toInt().toString(),
  //                   fontSize: 12,
  //                   color: Colors.black,
  //                   fontweight: wt400,
  //                 ),
  //               ),
  //             ),
  //           ),
  //         )
  //       ],
  //     ),
  //   );
  // }
  // Widget buildHeadRow(String label,BuildContext context) {
  //   return Padding(
  //     padding: const EdgeInsets.only(left: 5, top: 10),
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         SizedBox(
  //           width: context.width * 0.06,
  //         ),
  //         ...['issued', 'return', 'net'].map(
  //               (key) => Padding(
  //                 padding:  EdgeInsets.symmetric(horizontal:key=="return"? 19:0),
  //                 child: Text_Widget(
  //                   text:key,
  //                   fontSize: 12,
  //                   color: Colors.black,
  //                   fontweight: wt400,
  //                 ),
  //               ),
  //         )
  //       ],
  //     ),
  //   );
  // }
  Widget buildHeadRow(BuildContext context) {
    return Table(
      columnWidths: commonColumnWidths(context),
      children: [
        TableRow(
          children: [
            const SizedBox(),
            _headerCell('Issued'),
            _headerCell('Return'),
            _headerCell('Net'),
          ],
        ),
      ],
    );
  }

  Widget _headerCell(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text_Widget(
        text: text.toLowerCase(),
        fontSize: 12,
        color: Colors.black,
        fontweight: wt400,
        textAlign: TextAlign.center,
      ),
    );
  }

  Map<int, TableColumnWidth> commonColumnWidths(BuildContext context) {
    return {
      0: const FixedColumnWidth(60),
      1: const FixedColumnWidth(50),
      2: const FixedColumnWidth(50),
      3: const FixedColumnWidth(50),
    };
  }
  Widget buildDataRow(String label, Map<String, dynamic> data,BuildContext context) {
    return Table(
      columnWidths: commonColumnWidths(context),
      children: [
        TableRow(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 6,top: 3),
              child: Text_Widget(
                text: label,
                fontSize: 12,
                color: black5454,
                fontweight: wt400,
              ),
            ),
            _dataCell(data['issued']),
            _dataCell(data['return']),
            _dataCell(data['net']),
          ],
        ),
      ],
    );
  }

  Widget _dataCell(dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Container(
        height: 22,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: CupertinoColors.inactiveGray.withOpacity(0.56),
            width: 0.45,
          ),
        ),
        child: Center(
          child: Text_Widget(
            text: ((value as num).toInt()).toString(),
            fontSize: 12,
            color: Colors.black,
            fontweight: wt400,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: const Color(0xffFAFAFA),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Avatar
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,

                          border: Border.all(
                            color: Colors.grey.withOpacity(0.23),
                            width: 1,
                          ),
                        ),
                        child: CircleAvatar(
                          backgroundColor: whiteFFFF,
                          radius: 20,
                          child: fromWhere=="Product"?
                          Image.network(imageAsset,width: 22,height: 22,):
                          Image.asset(
                            imageAsset,
                            scale: 7,
                          ),
                        ),
                      ),
                    ),

                    sizedBoxHT3,

                    Expanded(
                      flex:4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sizedBoxHT8,
                          buildHeadRow(context),
                          sizedBoxHT3,
                          buildDataRow(secondRowLabel, secondRowData,context),
                          sizedBoxHT3,
                          buildDataRow("Facility", facilityData,context),
                        ],
                      ),
                    ),


                    // Total Column
                    if(fromWhere == 'Five Gallon Bottle') // Only show if total is greater than 0
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: "Deposit",
                              fontSize: 11,
                              color: black5454,
                              fontweight: wt500,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text: "$total",
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: wt600,
                            ),
                            Text_Widget(
                              text: "AED",
                              fontSize: 10,
                              color: blue3F9D,
                              fontweight: wt600,
                            ),
                            sizedBoxHT10,
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // Positioned Product Name
        Positioned(
          left: 23,
          child: Container(
            height: 40,
            width: context.width * 0.4,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Container(
                height: 35,
                width: context.width * 0.38,
                padding: const EdgeInsets.all(3.5),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text_Widget(
                    text: productName,
                    fontSize: font11,
                    fontweight: wt600,
                    color: black1111,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class ProductDisplayWidget extends StatelessWidget {
  final String productName;
  final String imageAsset;
  final Map<String, dynamic> facilityData;
  final Map<String, dynamic> secondRowData;
  final String secondRowLabel;
  final double total;
  final String fromWhere;

  const ProductDisplayWidget({
    super.key,
    required this.productName,
    required this.imageAsset,
    required this.facilityData,
    required this.secondRowData,
    required this.secondRowLabel,
    required this.total,
    required this.fromWhere,
  });

  Widget buildDataRow(String label, Map<String, dynamic> data,BuildContext context) {

    return Padding(
      padding: const EdgeInsets.only(left: 10, top: 5),
      child: Row(
        children: [
          // SizedBox(
          SizedBox(
            // width: 50,
            width: context.width * 0.19, // Adjust width based on screen size
            child: Text_Widget(
              text: label,
              fontSize: 12,
              color: black5454,
              fontweight: wt400,
            ),
          ),
          ...['issued', 'return', 'net'].map(
                (key) => Padding(
              padding: const EdgeInsets.only(left: 13),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                height: 22,
                constraints: const BoxConstraints(
                  minWidth: 25,
                  maxWidth: 42,
                  minHeight: 17,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5),
                  border: Border.all(
                    color: CupertinoColors.inactiveGray.withOpacity(0.56),
                    width: 0.45,
                  ),
                ),
                child: Center(
                  child: Text_Widget(
                    // text: "${data[key]}",
                    text: ((data[key]) as num).toInt().toString(),
                    fontSize: 12,
                    color: Colors.black,
                    fontweight: wt400,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
  Widget buildProductHeadRow(String label,BuildContext context){
    return Padding(
      padding: const EdgeInsets.only(left: 5, top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: context.width * 0.106,
          ),
          ...['issued', 'return', 'net'].map(
                (key) => Padding(
              padding:  EdgeInsets.symmetric(horizontal:key=="return"? 19:0),
              child: Text_Widget(
                text:key,
                fontSize: 12,
                color: Colors.black,
                fontweight: wt400,
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                decoration: BoxDecoration(
                  color: const Color(0xffFAFAFA),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Avatar
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,

                          border: Border.all(
                            color: Colors.grey.withOpacity(0.23),
                            width: 1,
                          ),
                        ),
                        child:
                        CircleAvatar(
                          backgroundColor: whiteFFFF,
                          radius: 20,
                          child: fromWhere=="Product"?
                          Image.network(imageAsset,width: 22,height: 22,):
                          Image.asset(
                            imageAsset,
                            scale: 7,
                          ),
                        ),
                      ),
                    ),

                    sizedBoxHT3,                    // Main Info Column

                    Expanded(
                      flex:4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sizedBoxHT6,
                          buildProductHeadRow('',context),
                          sizedBoxHT3,
                          buildDataRow(secondRowLabel, secondRowData,context),
                          sizedBoxHT3,
                          buildDataRow("Facility", facilityData,context),
                        ],
                      ),
                    ),


                    // Total Column
                    if(fromWhere == 'Five Gallon Bottle') // Only show if total is greater than 0
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text_Widget(
                              text: "Deposit",
                              fontSize: 11,
                              color: black5454,
                              fontweight: wt500,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text: "$total",
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: wt600,
                            ),
                            Text_Widget(
                              text: "AED",
                              fontSize: 10,
                              color: blue3F9D,
                              fontweight: wt600,
                            ),
                            sizedBoxHT10,
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),

        // Positioned Product Name
        Positioned(
          left: 20,
          child: Container(
            height: 45,
            width: context.width * 0.4, // Adjust width based on screen size
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Container(
                height: 37,
                // width: 145,
                width: context.width * 0.38,
                padding: const EdgeInsets.all(3.5),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text_Widget(
                    maxLine: 2,
                    text: productName,
                    fontSize: font11,
                    fontweight: wt600,
                    color: black1111,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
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
      return ''; // Return empty string if no match
  }
}



