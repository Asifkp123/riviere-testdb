import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Salesman/controllers/customerDetailScreenController.dart';

class InhandProductsForExecutive extends StatelessWidget {
  const InhandProductsForExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Names List
    List<String> names = [
      "Five Gallon Bottle",
      "Mini Water Dispenser",
      "Hot & Cool Dispenser",
      "Manual Pump",
      "Bottle Rak",
    ];

    // Images List
    List<String> images = [
      "assets/Bottle.png",
      "assets/icons/miniwaterdispenser.png",
      "assets/hot&Cool Dispenser.png",
      "assets/manual pump.png",
      "assets/bottleRak.png",
    ];

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: 'In Hand Products',
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Padding(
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
                        ProductDisplayWidget(
                          productName: "Five Gallon Bottle",
                          imageAsset: "assets/Bottle.png",
                          facilityData: customerPro.inHandProductData['fiveGallonBottle']['facility'],
                          secondRowData: customerPro.inHandProductData['fiveGallonBottle']['deposit'],
                          secondRowLabel: "Deposit",
                          total: customerPro.inHandProductData['fiveGallonBottle']['total'].toDouble(),
                          fromWhere: 'Five Gallon Bottle',
                        ),

                      sizedBoxHT5,

                      // Display all other products
                      if (customerPro.inHandProductData.containsKey('products'))
                        ...customerPro.inHandProductData['products'].entries.map((entry) {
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
    Key? key,
    required this.productName,
    required this.imageAsset,
    required this.facilityData,
    required this.secondRowData,
    required this.secondRowLabel,
    required this.total,
    required this.fromWhere,
  }) : super(key: key);

  Widget buildDataRow(String label, Map<String, dynamic> data) {
    return Padding(
      padding: const EdgeInsets.only(left: 30, top: 5),
      child: Row(
        children: [
          SizedBox(
            width: 50,
            child: Text_Widget(
              text: label,
              fontSize: 12,
              color: black5454,
              fontweight: wt400,
            ),
          ),
          ...['issued', 'return', 'net'].map(
                (key) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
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
  Widget buildHeadRow(String label,) {
    return Padding(
      padding: const EdgeInsets.only(left: 5, top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width:fromWhere != 'Five Gallon Bottle'?0: 35,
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
    double width = MediaQuery.of(context).size.width;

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
                          Image.network(imageAsset,width: 22,height: 22,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[200],
                                child: const Icon(
                                  Icons.broken_image_outlined,
                                  color: Colors.grey,
                                  size: 32,
                                ),
                              );
                            },
                          ):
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
                          buildHeadRow('',),
                          sizedBoxHT3,
                          buildDataRow(secondRowLabel, secondRowData),
                          sizedBoxHT3,
                          buildDataRow("Facility", facilityData),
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
            height: 38,
            width: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Container(
                // height: 25
                width: 140,
                padding: EdgeInsets.all(4),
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