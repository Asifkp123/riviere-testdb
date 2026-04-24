import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/views/Login%20Screen/registrationScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Models/mergedProductModel.dart';
import '../../../../SubscriberCustomer/BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';

class SubscribeDetailsScreen extends StatelessWidget {
  MergedProductModel item;

  SubscribeDetailsScreen({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: Consumer<CustomerProvider>(builder: (context1, custPro, _) {
            return IconButton(
              icon: const Icon(Icons.arrow_back_ios,
                  color: Colors.black, size: 20),
              onPressed: () async {
                if (custPro.isFromToSubscribe == true &&
                    custPro.isNewUnregisteredCustomer == true) {
                  SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  String? custId = prefs.getString("customerId");
                  String? registerType = prefs.getString("registerType");
                  String? name = prefs.getString("customerName");
                  String? regionName = prefs.getString("region");
                  String? buildingLocation =
                      prefs.getString("buildingLocation");
                  custPro.isAnyPendingOrder =
                      await custPro.hasPendingOrder(custId!);
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          BottomNavigationBarForSubscriberCustomer(
                        customerId: custId!,
                        registerType: registerType!,
                        customerName: name!,
                        buildingLocation: buildingLocation!,
                        regionName: regionName!,
                      ),
                    ),
                    (route) => false,
                  );
                } else {
                  Navigator.pop(context);
                }
              },
            );
          }),
          title: Text(
            'Subscribe',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: false,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Image.network(
                      item.productImage,
                      height: height * 0.35,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => Image.asset(
                        'assets/galonBottle For Grid.png',
                        height: height * 0.35,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '5 Gallon Bottle',
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Price Row
                      Row(
                        children: [
                          Image.asset(
                            'assets/CustomerApp/dirhamIcon.png',
                            scale: 4.2,
                            color: const Color(0xff858585),
                          ),
                          Text(
                            ' ${item.offerPrice.toStringAsFixed(2)}',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff545454),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),

                      // Deposit Row
                      Row(
                        children: [
                          Image.asset(
                            'assets/CustomerApp/dirhamIcon.png',
                            scale: 4.2,
                            color: const Color(0xff858585),
                          ),
                          Text(
                            ' 20.00 ',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff858585),
                            ),
                          ),
                          Text(
                            'Deposit amount',
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff858585),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Description
                      Text(
                        "If you're a new customer, there's a 20 AED deposit for each 5-gallon bottle, fully refundable upon return. For existing customers, a 20 AED charge will apply for bottle replacement if lost or damaged.",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          height: 1.5,
                          color: const Color(0xff545455),
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Features List
                      _buildFeatureRow('Unique Quality Of Minerals'),
                      _buildFeatureRow('BPA Free Bottles'),
                      _buildFeatureRow('Low Sodium'),
                      _buildFeatureRow('BPA Free Bottles'),
                      _buildFeatureRow('Free Home Delivery'),

                      const SizedBox(height: 100), // Space for bottom button
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Consumer<CustomerProvider>(builder: (context1, custPro, _) {
            return custPro.isNewUnregisteredCustomer == false
                ? Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        custPro.isFromToSubscribe = true;
                        callNext(RegistrationscreenForCA(from: '',), context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff2C3F9D),
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        'Register & Book',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  )
                : Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Quantity Selector
                        Container(
                          height: 55,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                                color: Colors.grey.withOpacity(0.2), width: 1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  custPro.decrement();
                                },
                                icon: const Icon(Icons.remove,
                                    color: Color(0xff2C3F9D), size: 24),
                              ),
                              Text(
                                "${custPro.quantityController}",
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  custPro.increment();
                                },
                                icon: const Icon(Icons.add,
                                    color: Color(0xff2C3F9D), size: 24),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 15),
                        // Book Now Button
                        Expanded(
                          child: GestureDetector(
                            onTap: () async {
                              SharedPreferences prefs =
                                  await SharedPreferences.getInstance();
                              String? registerType =
                                  prefs.getString("registerType");

                              if (registerType == 'TRUE') {
                                custPro.addEnquiry(
                                  context,
                                  fromWhere: 'products',
                                  productName: item.productName,
                                  offerPrice:
                                      double.parse(item.offerPrice.toString()),
                                  productCategory: item.productCategory,
                                  productId: item.productId,
                                  productPrice:
                                      double.parse(item.price.toString()),
                                  productImage: item.productImage,
                                );
                              } else {
                                custPro.addCustomerPhoneOrder(
                                  context,
                                  productPrice: double.parse(item.price.toString()),
                                  productId: item.productId,
                                  productCategory: item.productCategory,
                                  offerPrice: double.parse(item.offerPrice.toString()),
                                  productName: item.productName,
                                  fromWhere: 'products',
                                  productImage: item.productImage,
                                );
                              }
                            },
                            child: Container(
                              height: 55,
                              decoration: BoxDecoration(
                                color: const Color(0xff2C3F9D),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: custPro.isEnquiryLoading
                                  ? SizedBox(
                                      height: 54,
                                      width: 65,
                                      child: Center(
                                          child:
                                              const CircularProgressIndicator(
                                        color: clFFFFFF,
                                      )))
                                  : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/CustomerApp/dirhamIcon.png',
                                          scale: 4,
                                          color: Colors.white,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          (((double.tryParse(item.offerPrice
                                                          .toStringAsFixed(
                                                              2)) ??
                                                      0)) *
                                                  (custPro.quantityController))
                                              .toStringAsFixed(2),
                                          style: GoogleFonts.poppins(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(width: 15),
                                        Text(
                                          'Book Now',
                                          style: GoogleFonts.poppins(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
          }),
        ),
      ),
    );
  }

  Widget _buildFeatureRow(String feature) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: Color(0xff008ED0),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            feature,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: const Color(0xff858585),
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
