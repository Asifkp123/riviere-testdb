import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ProductScreen extends StatelessWidget {
  ProductScreen({super.key});
  List<String> offerList = [
    'assets/adminImages/offercard1.png',
    'assets/adminImages/offercard2.png',
    'assets/adminImages/offercard3.png',
    'assets/adminImages/offercard4.png',
    'assets/adminImages/offercard5.png',
    'assets/adminImages/offercard6.png',
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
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
                Spacer(),
                Container(
                  width: 200,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(30.0),
                    ),
                    // color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 2,
                        offset:
                            const Offset(0, 1), // changes position of shadow
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      fillColor: whiteFFFF,
                      filled: true,
                      hintText: 'Search Here...',
                      prefixIcon: Padding(
                        padding: EdgeInsets.only(left: 10.0),
                        child: Icon(Icons.search),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: grey5454),
                        borderRadius: BorderRadius.all(
                          Radius.circular(30.0),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(30.0)),
                      ),
                    ),
                  ),
                ),
                sizedBoxWT15,
                PrimaryButton_Widget(
                  text: 'Add Product',
                  fontSize: 19,
                  fontweight: wt500,
                  onPressed: () {},
                  height: 50,
                )
              ],
            ),
          ),
          sizedBoxHT15,
          ProductCard(
              actualPrize: 30,
              offerPrize: 26.5,
              offerPercent: 10,
              productName: '5 Gallon Bottle',
              productImage: 'assets/adminImages/fivegallon.png'),
          Row(
            children: [
              ProductCard(
                  actualPrize: 30,
                  offerPrize: 26.5,
                  offerPercent: 10,
                  productName: '5 Gallon Bottle',
                  productImage: 'assets/adminImages/fivegallon.png'),
              ProductCard(
                  actualPrize: 30,
                  offerPrize: 26.5,
                  offerPercent: 10,
                  productName: '5 Gallon Bottle',
                  productImage: 'assets/adminImages/fivegallon.png'),
              ProductCard(
                  actualPrize: 30,
                  offerPrize: 26.5,
                  offerPercent: 10,
                  productName: '5 Gallon Bottle',
                  productImage: 'assets/adminImages/fivegallon.png')
            ],
          ),
          Row(
            children: [
              ProductCard(
                  actualPrize: 30,
                  offerPrize: 26.5,
                  offerPercent: 10,
                  productName: '5 Gallon Bottle',
                  productImage: 'assets/adminImages/fivegallon.png'),
              ProductCard(
                  actualPrize: 30,
                  offerPrize: 26.5,
                  offerPercent: 10,
                  productName: '5 Gallon Bottle',
                  productImage: 'assets/adminImages/fivegallon.png'),
              ProductCard(
                  actualPrize: 30,
                  offerPrize: 26.5,
                  offerPercent: 10,
                  productName: '5 Gallon Bottle',
                  productImage: 'assets/adminImages/fivegallon.png')
            ],
          )
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final double actualPrize;
  final double offerPrize;
  final double offerPercent;
  final String productName;
  final String productImage;

  const ProductCard(
      {super.key,
      required this.actualPrize,
      required this.offerPrize,
      required this.offerPercent,
      required this.productName,
      required this.productImage});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section
          Center(
            child: Image.asset(
              '$productImage', // Replace with your image URL

              scale: 4,
            ),
          ),
          SizedBox(height: 12),
          // Product Name
          Text(
            '$productName',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 4),
          // Pricing Section
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${offerPrize.toString()} AED',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 8),
              Text(
                '${actualPrize.toString()} AED',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  decoration: TextDecoration.lineThrough,
                ),
              ),
              SizedBox(width: 8),
              Text(
                '${offerPrize.toString()}% off',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          // Discount Section
        ],
      ),
    );
  }
}
