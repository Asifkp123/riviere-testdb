import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../controllers/dashboardScreenControllerForAdmin.dart';

class ProductScreen extends StatelessWidget {
  ProductScreen({super.key});

  List<String> petBottles = [
    'assets/adminImages/petbottle.png',
    'assets/adminImages/petbottle.png',
    'assets/adminImages/petbottle.png',
    'assets/adminImages/petbottle.png',
  ];
  List<String> petBottlesNames = [
    '220 ml x 1 Carton',
    '330 ml x 24 Pcs',
    '500 ml x 24 Pcs',
    '1.5 Ltr x 12 Psc',
  ];
  List<String> productsName = [
    'Hot & Cool Dispenser',
    'Mini Water Dispenser',
    'Manual Pump',
    'Bottle Rack',
    'Tissue 1x 5 150 Double',
  ];
  List<double> productOfferPrize = [
    350,
    30,
    15,
    9,
    9,
  ];
  List<double> productActualPrize = [
    380,
    35,
    20,
    11,
    11,
  ];
  List<double> productOffer = [
    25,
    16,
    20,
    16,
    16,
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
    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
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
                    onPressed: () {
                      provider.showAddProductScreen();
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
              child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => Productcard(
                      actualPrize: 30,
                      offerPrize: 26.5,
                      offerPercent: 10,
                      productName: '5 Gallon Bottle',
                      productImage: 'assets/adminImages/fivegallon.png'),
                  separatorBuilder: (context, index) => SizedBox(
                        width: 16,
                      ),
                  itemCount: 1),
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
              child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => Productcard(
                      actualPrize: 11,
                      offerPrize: 10,
                      offerPercent: 10,
                      productName: petBottlesNames[index],
                      productImage: petBottles[index]),
                  separatorBuilder: (context, index) => SizedBox(
                        width: 16,
                      ),
                  itemCount: petBottles.length),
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
              child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) => Productcard(
                      actualPrize: productActualPrize[index],
                      offerPrize: productOfferPrize[index],
                      offerPercent: productOffer[index],
                      productName: productsName[index],
                      productImage: products[index]),
                  separatorBuilder: (context, index) => SizedBox(
                        width: 16,
                      ),
                  itemCount: products.length),
            ),
          ],
        ),
      ),
    );
  }
}

class Productcard extends StatelessWidget {
  const Productcard(
      {super.key,
      required this.actualPrize,
      required this.offerPrize,
      required this.offerPercent,
      required this.productName,
      required this.productImage});
  final double actualPrize;
  final double offerPrize;
  final double offerPercent;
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
                '$productImage', // Replace with your image URL

                scale: 3.5,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$productName',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${offerPrize.toString()} AED',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${actualPrize.toString()} AED',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                      fontWeight: wt400,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${offerPrize.toString()}% off',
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
