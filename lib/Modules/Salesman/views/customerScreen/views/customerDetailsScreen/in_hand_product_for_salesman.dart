import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../controllers/customerDetailScreenController.dart';

class InHandProductForSalesman extends StatelessWidget {
  const InHandProductForSalesman({super.key});
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
   return Scaffold(
     backgroundColor: whiteF4F4,
     appBar: Appbar_Widget(
       title: 'In Hand Products',
       onBackPressed: () {
         Navigator.pop(context);
       },
     ),
     body: SafeArea(
       child: Padding(
         padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 14),
         child: SingleChildScrollView(
           child:Consumer<CustomerDetailsProvider>(
               builder: (context54,customerPro,child) {
                 return customerPro.inHandProductIsLoading? Container(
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
                        FiveGallonDisplayWidget(
                          productName: "Five Gallon Bottle",
                          imageAsset: "assets/Bottle.png",
                          facilityData: customerPro.inHandProductData['fiveGallonBottle']['facility'] ?? const {'issued': 0.0, 'return': 0.0, 'net': 0.0},
                          secondRowData: customerPro.inHandProductData['fiveGallonBottle']['deposit'] ?? const {'issued': 0.0, 'return': 0.0, 'net': 0.0},
                          focData: customerPro.inHandProductData['fiveGallonBottle']['foc'] ?? const {'issued': 0.0, 'return': 0.0, 'net': 0.0},
                          mfocData: customerPro.inHandProductData['fiveGallonBottle']['mfoc'] ?? const {'issued': 0.0, 'return': 0.0, 'net': 0.0},
                          secondRowLabel: "Deposit",
                          total: (customerPro.inHandProductData['fiveGallonBottle']['total'] ?? 0.0).toDouble(),
                          fromWhere: 'Five Gallon Bottle',
                        ),
       
                     sizedBoxHT5,
       
                     // Display all other products
                     if (customerPro.inHandProductData.containsKey('products'))
                       ...customerPro.inHandProductData['products'].entries
                           .where((entry) => entry.value['name'] != "Service Cooler")
                           .map((entry) {
                         final productId = entry.key;
                         final product = entry.value;
                         return ProductDisplayWidget(
                           productName: product['name'],
                           // imageAsset: getProductImage(product['name']),
                           imageAsset: product['image'],
                           facilityData: product['facility'],
                           secondRowData: product['sale'],
                           secondRowLabel: "Sale",
                           total: product['total'].toDouble(), fromWhere: 'Product',
                         );
                       }).toList(),
                   ],
                 ):Container(
                   height: height/2,
                   alignment: Alignment.center,
                   child: Text("No data found",style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600),),
                 );
               }
           )
         ),
       ),
     ),
   );
  }
}

class FiveGallonDisplayWidget extends StatelessWidget {
  final String productName;
  final String imageAsset;
  final Map<String, dynamic> facilityData;
  final Map<String, dynamic> secondRowData;
  final String secondRowLabel;
  final Map<String, dynamic> focData;
  final Map<String, dynamic> mfocData;
  final double total;
  final String fromWhere;

  const FiveGallonDisplayWidget({
    Key? key,
    required this.productName,
    required this.imageAsset,
    required this.facilityData,
    required this.secondRowData,
    required this.secondRowLabel,
    required this.focData,
    required this.mfocData,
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
            _headerCell('Issued',context),
            _headerCell('Return',context),
            _headerCell('Net',context),
          ],
        ),
      ],
    );
  }

  Widget _headerCell(String text,BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text_Widget(
        text: text.toLowerCase(),
        fontSize:isWeb?15: 12,
        color: Colors.black,
        fontweight: wt400,
        textAlign: TextAlign.center,
      ),
    );
  }

  Map<int, TableColumnWidth> commonColumnWidths(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    return {
      0:  FixedColumnWidth(isWeb?70:60),
      1:  FixedColumnWidth(isWeb?60:50),
      2:  FixedColumnWidth(isWeb?60:50),
      3:  FixedColumnWidth(isWeb?60:50),
    };
  }
  Widget buildDataRow(String label, Map<String, dynamic> data,BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    return Table(
      columnWidths: commonColumnWidths(context),
      children: [
        TableRow(
          children: [
            Padding(
              padding:  EdgeInsets.only(left: isWeb?8:6,top: isWeb?5:3),
              child: Text_Widget(
                text: label,
                fontSize: isWeb?14:12,
                color: black5454,
                fontweight: wt400,
              ),
            ),
            _dataCell(data['issued'],context),
            _dataCell(data['return'],context),
            _dataCell(data['net'],context),
          ],
        ),
      ],
    );
  }

  Widget _dataCell(dynamic value,BuildContext context) {
  var width=MediaQuery.of(context).size.width;
  var height=MediaQuery.of(context).size.height;
  final size = MediaQuery.of(context).size;
  final isWeb = size.width > 600;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Container(
        height: isWeb?27:22,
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
            fontSize:isWeb?15: 12,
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
              padding:  const EdgeInsets.all(6),
              child: Container(
                padding:  EdgeInsets.symmetric(vertical:isWeb?22: 12, horizontal:isWeb?18: 8),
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
                          radius: isWeb?30:20,
                          child: _buildProductImage(imageAsset, productName, isWeb),
                        ),
                      ),
                    ),

                    sizedBoxHT3,                    // Main Info Column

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
                          if ((focData['issued'] ?? 0.0) != 0.0 || (focData['return'] ?? 0.0) != 0.0 || (focData['net'] ?? 0.0) != 0.0) ...[
                            sizedBoxHT3,
                            buildDataRow("FOC", focData,context),
                          ],
                          if ((mfocData['issued'] ?? 0.0) != 0.0 || (mfocData['return'] ?? 0.0) != 0.0 || (mfocData['net'] ?? 0.0) != 0.0) ...[
                            sizedBoxHT3,
                            buildDataRow("MFOC", mfocData,context),
                          ],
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
                            fontSize:isWeb?15: 11,
                            color: black5454,
                            fontweight: wt500,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: "$total",
                            fontSize: isWeb?font18:font14,
                            color: blue3F9D,
                            fontweight: wt600,
                          ),
                          Text_Widget(
                            text: "AED",
                            fontSize: isWeb?14:10,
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
          left: isWeb?33:23,
          child: Container(
            height: isWeb?50:40,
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
                    fontSize: isWeb?font15:font11,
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
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    return Padding(
      padding:  EdgeInsets.only(left: isWeb?8:6,top: isWeb?5:3),
      child: Row(
        children: [
          // SizedBox(
          SizedBox(
            width:isWeb?70:60,
            // width: context.width * 0.19, // Adjust width based on screen size
            child: Text_Widget(
              text: label,
              fontSize: isWeb?15:12,
              color: black5454,
              fontweight: wt400,
            ),
          ),
          ...['issued', 'return', 'net'].map(
                (key) => Padding(
                  padding:  EdgeInsets.symmetric(horizontal:key=="return"? 6:0),
              child: Container(
                // padding: const EdgeInsets.symmetric(horizontal: 10),
                height: isWeb?27:22,
                width: isWeb?50:42,
                // constraints:  BoxConstraints(
                //   minWidth:isWeb?50:25,
                //   maxWidth: isWeb?50:42,
                //   minHeight: 17,
                // ),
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
                    fontSize: isWeb?15: 12,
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
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    return Padding(
      padding: const EdgeInsets.only(left: 5, top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
           SizedBox(
               width: isWeb?70:60,
          ),
          ...['issued', 'return', 'net'].map(
                (key) => Padding(
                  padding:  EdgeInsets.symmetric(horizontal:key=="return"? 6:0),
                  child: SizedBox(
                    width: isWeb?50:42,
                    child: Text_Widget(
                      textAlign: TextAlign.center,
                      text:key,
                      fontSize: isWeb?15:12,
                      color: Colors.black,
                      fontweight: wt400,
                    ),
                  ),
                ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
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
                          radius: isWeb?30:20,
                          child: _buildProductImage(imageAsset, productName, isWeb),
                        ),
                      ),
                    ),

                    sizedBoxHT3,                    // Main Info Column

                    Expanded(
                      flex:4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sizedBoxHT8,
                          buildProductHeadRow('',context),
                          sizedBoxHT8,
                          buildDataRow(secondRowLabel, secondRowData,context),
                          sizedBoxHT8,
                          buildDataRow("Facility", facilityData,context),
                          sizedBoxHT8,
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
                            fontSize: isWeb?15: 11,
                            color: black5454,
                            fontweight: wt500,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: "$total",
                            fontSize: isWeb?font18:font14,
                            color: blue3F9D,
                            fontweight: wt600,
                          ),
                          Text_Widget(
                            text: "AED",
                            fontSize: isWeb?14:10,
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
          left: isWeb?33:23,
          child: Container(
            height: isWeb?50:40,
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
                    fontSize:  isWeb?font15:font11,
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
  final name = productName.toLowerCase();
  if (name.contains('mini') && name.contains('dispenser')) {
    return 'assets/icons/miniwaterdispenser.png';
  } else if (name.contains('hot') && name.contains('cool')) {
    return 'assets/hot_and_cool_dispenser.png';
  } else if (name.contains('dispenser')) {
    return 'assets/hot_and_cool_dispenser.png';
  } else if (name.contains('pump')) {
    return 'assets/manual pump.png';
  } else if (name.contains('rak') || name.contains('rack')) {
    return 'assets/bottleRak.png';
  } else if (name.contains('bottle') || name.contains('gallon')) {
    return 'assets/Bottle.png';
  }
  return 'assets/icons/water_bottle.png';
}

Widget _buildProductImage(String imageAsset, String productName, bool isWeb) {
  final fallback = getProductImage(productName);
  if (imageAsset.startsWith('http://') || imageAsset.startsWith('https://')) {
    return Image.network(
      imageAsset,
      width: isWeb ? 32 : 22,
      height: isWeb ? 32 : 22,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          fallback,
          scale: isWeb ? 3 : 7,
          fit: BoxFit.contain,
        );
      },
    );
  } else {
    final assetPath = imageAsset.isNotEmpty ? imageAsset : fallback;
    return Image.asset(
      assetPath,
      scale: isWeb ? 3 : 7,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Image.asset(
          'assets/icons/water_bottle.png',
          scale: isWeb ? 3 : 7,
          fit: BoxFit.contain,
        );
      },
    );
  }
}
