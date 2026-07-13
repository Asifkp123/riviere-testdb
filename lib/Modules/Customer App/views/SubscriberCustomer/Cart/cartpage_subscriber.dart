import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';
import 'package:riviere/Modules/Customer%20App/views/SubscriberCustomer/PaymentPage/PaymentPageSubApp.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Login Screen/registrationScreen.dart';
import '../BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';
import 'package:shared_preferences/shared_preferences.dart';


class CartpageSubscriber extends StatefulWidget {
  final String customerId;
  final String customerName;
  final String registerType;
  final String buildingLocation;

  const CartpageSubscriber({
    super.key,
    required this.customerId,
    required this.customerName,
    required this.registerType,
    required this.buildingLocation,
  });

  @override
  State<CartpageSubscriber> createState() => _CartpageSubscriberState();
}

class _CartpageSubscriberState extends State<CartpageSubscriber> {
  String _customerName = "";
  String _buildingLocation = "";

  @override
  void initState() {
    super.initState();
    _customerName = widget.customerName.isEmpty ? "Guest" : widget.customerName;
    _buildingLocation = (widget.buildingLocation == null || widget.buildingLocation.isEmpty) ? "Location not set" : widget.buildingLocation;

    // Fallback for Guest users or empty storage
    if (_customerName == "Guest" || _buildingLocation == "Location not set") {
      _loadSavedData();
    }
  }

  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        if (_customerName == "Guest") {
          _customerName = prefs.getString("customerName") ?? "Guest";
        }
        if (_buildingLocation == "Location not set") {
          _buildingLocation = prefs.getString("buildingLocation") ?? "Location not set";
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final isWeb=width>600;
    return SafeArea(
      child: Scaffold(
        backgroundColor: whiteFFFF,
        appBar: AppBar(
          title: Text_Widget(
              text: "My Cart", fontSize: 18, fontweight: FontWeight.w500),
          centerTitle: true,
          backgroundColor: const Color(0xFFF9F9F9),
          elevation: 0,
          // leading: IconButton(
          //   onPressed: () {
          //     back(context);
          //   },
          //   icon: Icon(
          //     Icons.arrow_back_ios,
          //     size: 18,
          //   ),
          // ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Consumer<SubscriberProvider>(builder: (context2, val, child) {
            return Column(
              children: [
                Container(
                  width: width,
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  decoration: BoxDecoration(
                      color: blueDBF3, borderRadius: BorderRadius.circular(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 15,
                              ),
                              SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: "Delivery to",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                            ],
                          ),
                          SizedBox()
                          // Row(
                          //   children: [
                          //     Icon(
                          //       Icons.edit_outlined,
                          //       size: 15,
                          //     ),
                          //     SizedBox(
                          //       width: 2,
                          //     ),
                          //     Text_Widget(
                          //       text: "Edit",
                          //       fontSize: 12,
                          //       fontweight: FontWeight.w400,
                          //       color: black1111,
                          //     ),
                          //   ],
                          // ),
                        ],
                      ),
                      sizedBoxHT8,
                      Text_Widget(
                        text: _customerName,
                        fontSize: 16,
                        fontweight: FontWeight.w400,
                        color: black1111,
                      ),
                      sizedBoxHT8,
                      Text_Widget(
                        text: _buildingLocation,
                        fontSize: 10,
                        fontweight: FontWeight.w300,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
                sizedBoxHT8,
                // Align(
                //   alignment: Al.centerRight,
                //   child: InkWell(
                //     onTap: (){
                //       Provider.of<SubscriberProvider>(context, listen: false).updateSubscriberAppBottomBarIndex(0);
                //     },
                //
                //     child: Container(
                //       child: Row(
                //         mainAxisAlignment: MainAxisAlignment.end,
                //         children: [
                //           Icon(
                //             Icons.add_to_photos_outlined,
                //             color: blue008E,
                //             size: 15,
                //           ),
                //           SizedBox(
                //             width: 5,
                //           ),
                //           Text_Widget(
                //             text: "Add more to cart",
                //             fontSize: 10,
                //             fontweight: FontWeight.w400,
                //             color: blue008E,
                //           ),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),
                sizedBoxHT15,
                Consumer<CustomerProvider>(
                  builder: (context1, custPro, _) {
                    if (custPro.cartLoader) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (custPro.cartModelList.isEmpty) {
                      return const Center(child: Text("Cart is empty"));
                    }

                    return Expanded(
                      child: ListView.builder(
                        itemCount: custPro.cartModelList.length,
                        shrinkWrap: true,
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemBuilder: (BuildContext context, int index) {
                          final item = custPro.cartModelList[index];

                          // Handle potential field swapping in DB or missing offer price
                          num mainUnitPrice = item.offerPrice;
                          num strikethroughPrice = item.price;
                          num actualPercentage = item.offerPercentage;

                          if (item.price > 0 && item.offerPrice > 0 && item.price < item.offerPrice) {
                            mainUnitPrice = item.price;
                            strikethroughPrice = item.offerPrice;
                            actualPercentage = ((strikethroughPrice - mainUnitPrice) / strikethroughPrice) * 100;
                          } else if (item.offerPrice == 0 || (item.price > 0 && item.offerPrice == item.price)) {
                            mainUnitPrice = item.price;
                            strikethroughPrice = item.price;
                            actualPercentage = 0;
                          }

                          return Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Container(
                                width: width,
                                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                                margin: const EdgeInsets.only(bottom: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  boxShadow: const [
                                    BoxShadow(
                                      color: Color(0x0F000000),
                                      blurRadius: 10.0,
                                      spreadRadius: 0.2,
                                      offset: Offset(0, 0),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        // PRODUCT IMAGE
                                        SizedBox(
                                          width: 66,
                                          height: isWeb ? 100 : 66,
                                          child: CachedNetworkImage(
                                            imageUrl: item.productImage,
                                            imageBuilder: (context, imageProvider) => Container(
                                              decoration: BoxDecoration(
                                                image: DecorationImage(
                                                  image: imageProvider,
                                                  fit: BoxFit.fitHeight,
                                                ),
                                              ),
                                            ),
                                            placeholder: (context, url) => Shimmer.fromColors(
                                              baseColor: Colors.grey.shade300,
                                              highlightColor: Colors.grey.shade100,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                              ),
                                            ),
                                            errorWidget: (context, url, error) => const Center(
                                              child: Icon(Icons.error, color: Colors.grey),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),

                                        // PRODUCT DETAILS
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              // NAME + OFFER PRICE
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Expanded(
                                                    child: Text_Widget(
                                                      text: item.productName,
                                                      fontSize: 14,
                                                      fontweight: FontWeight.w500,
                                                      color: black1111,
                                                      textOverflow: TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                  Text_Widget(
                                                    text: "${mainUnitPrice} AED",
                                                    fontSize: 14,
                                                    fontweight: FontWeight.w500,
                                                    color: black1111,
                                                  ),
                                                ],
                                              ),

                                              sizedBoxHT5,

                                              // PRICE + DISCOUNT + TOTAL + QUANTITY
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      if (actualPercentage > 0)
                                                        Row(
                                                          children: [
                                                            Text(
                                                              "${strikethroughPrice} AED",
                                                              style: GoogleFonts.poppins(
                                                                decoration: TextDecoration.lineThrough,
                                                                fontWeight: wt400,
                                                                fontSize: 12,
                                                                color: grey9B9B,
                                                              ),
                                                            ),
                                                            sizedBoxWT10,
                                                            Text_Widget(
                                                              text: "${actualPercentage.toStringAsFixed(0)}% off",
                                                              fontSize: 12,
                                                              fontweight: FontWeight.w400,
                                                              color: orangeD64700,
                                                            ),
                                                          ],
                                                        ),
                                                      if (actualPercentage > 0) sizedBoxHT5,
                                                      Text_Widget(
                                                        text: "Total: ${(mainUnitPrice * item.quantity)} AED",
                                                        fontSize: 12,
                                                        fontweight: FontWeight.w300,
                                                        color: grey9B9B,
                                                      ),
                                                    ],
                                                  ),

                                                  // QUANTITY CONTROLS
                                                  Row(
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          custPro.updateCartQuantity(
                                                            cartId: item.cartId,
                                                            isIncrement: false,
                                                          );
                                                        },
                                                        child: const CircleAvatar(
                                                          radius: 13,
                                                          backgroundColor: blue008E,
                                                          child: Icon(
                                                            CupertinoIcons.minus,
                                                            color: whiteFFFF,
                                                            size: 15,
                                                          ),
                                                        ),
                                                      ),
                                                      sizedBoxWT10,
                                                      Text_Widget(
                                                        text: item.quantity.toString(),
                                                        fontSize: 16,
                                                        fontweight: wt500,
                                                        color: black1111,
                                                      ),
                                                      sizedBoxWT10,
                                                      GestureDetector(
                                                        onTap: () {
                                                          custPro.updateCartQuantity(
                                                            cartId: item.cartId,
                                                            isIncrement: true,
                                                          );
                                                        },
                                                        child: const CircleAvatar(
                                                          radius: 13,
                                                          backgroundColor: blue008E,
                                                          child: Icon(
                                                            CupertinoIcons.add,
                                                            color: whiteFFFF,
                                                            size: 15,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              // DELETE ICON
                              Positioned(
                                right: -2,
                                top: -10,
                                child: GestureDetector(
                                  onTap: () {
                                    _showRemoveConfirmationDialog(context, item.cartId, item.productId, custPro);
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 30,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Color(0x1A000000),
                                          blurRadius: 4.0,
                                          offset: Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      CupertinoIcons.delete,
                                      color: Colors.red,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    );
                  },
                ),
                SizedBox(height: 80,),

              ],
            );
          }),
        ),
        bottomSheet: Container(
          width: width / 1.1,
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          decoration: BoxDecoration(
              color: Colors.white, // Background color of the container
              boxShadow: [
                BoxShadow(
                  color: Color(0x0F000000), // Equivalent to #0000000F
                  blurRadius: 10.0, // Similar to the blur radius in CSS
                  spreadRadius: 0.2, // Similar to the spread radius in CSS
                  offset: Offset(0, 0), // Horizontal and vertical offset
                ),
              ],
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(22),
                topLeft: Radius.circular(22),
              )),
          child: Consumer2<SubscriberProvider,CustomerProvider>(builder: (context4, val,custPro, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                val.isExpanded == true
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "${custPro.cartModelList.length} Items in your cart",
                            fontSize: 12,
                            fontweight: FontWeight.w400,
                            color: grey9B9B,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: "Payment details",
                            fontSize: 17,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
                          sizedBoxHT8,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Price",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              Text_Widget(
                                text: "${custPro.cartOfferTotal} AED",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                            ],
                          ),
                          sizedBoxHT8,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Discount",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              Text_Widget(
                                // text: "- 1.5 AED",
                                text: "-",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: green35CB,
                              ),
                            ],
                          ),
                          sizedBoxHT8,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Delivery charge",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              Text_Widget(
                                text: "Free",
                                fontSize: 15,
                                fontweight: FontWeight.w400,
                                color: green35CB,
                              ),
                            ],
                          ),
                          sizedBoxHT8,
                          Divider(
                            color: grey9B9B.withOpacity(0.5),
                          ),
                          sizedBoxHT8,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: "Total amount",
                                fontSize: 17,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                              Text_Widget(
                                text: "${custPro.cartOfferTotal} AED",
                                fontSize: 17,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                            ],
                          ),
                          sizedBoxHT15,
                        ],
                      )
                    : SizedBox(),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                                onTap: () {
                                  val.toggle();
                                },
                                child: val.isExpanded == true
                                    ? Icon(Icons.keyboard_arrow_up)
                                    : Icon(Icons.keyboard_arrow_down)),
                            Text_Widget(
                              text: "${custPro.cartModelList.length} Items ",
                              fontSize: 11,
                              fontweight: FontWeight.w400,
                              color: grey9B9B,
                            ),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Total : ",
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      color: black1111,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "${custPro.cartOfferTotal} AED",
                                    style: GoogleFonts.poppins(
                                      fontSize: 17,
                                      color: black1111,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () async {
                            if(custPro.isEnquiryLoading){
                              return;
                            }
                            SharedPreferences prefs = await SharedPreferences.getInstance();
                            String? custId = prefs.getString("customerId");
                            String? registerType =  prefs.getString("registerType");


                            if (custId == null || custId.isEmpty) {
                              custPro.getAllRegions();
                              callNext(RegistrationscreenForCA(), context);
                            } else {
                              if (registerType == "TRUE") {
                                custPro.addEnquiry(
                                  context,
                                  fromWhere: 'cart',
                                  productName: '',
                                  offerPrice: 0,
                                  productCategory: '',
                                  productId: '',
                                  productPrice: 0,
                                  productImage: '',
                                );
                              } else {
                                custPro.addCustomerPhoneOrder(
                                  context,
                                  productPrice: 0,
                                  productId: '',
                                  productCategory: '',
                                  offerPrice: 0,
                                  productName: '',
                                  fromWhere: 'cart',
                                  productImage: '',
                                );
                                // callNext(
                                //     const PaymentpageGuestApp(), context);
                              }
                            }
                          },
                          child: Container(
                            width: width / 2.5,
                            padding: EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                                color: blue2C3F,
                                borderRadius: BorderRadius.circular(20)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                               custPro.isEnquiryLoading?Center(child: SizedBox(
                                 height: 17,
                                   child: CircularProgressIndicator(color: clFFFFFF,))): Text_Widget(
                                  text: "Place order",
                                  fontSize: 16,
                                  fontweight: FontWeight.w600,
                                  color: whiteFFFF,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  void _showRemoveConfirmationDialog(BuildContext context, String cartId, String productId, CustomerProvider custPro) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                CupertinoIcons.delete,
                color: Colors.red,
                size: 50,
              ),
              const SizedBox(height: 15),
              const Text(
                "Remove Item?",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Are you sure you want to remove this item from your cart?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text(
                            "Cancel",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        custPro.removeFromCart(cartId, productId, context);
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Center(
                          child: Text(
                            "Remove",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
