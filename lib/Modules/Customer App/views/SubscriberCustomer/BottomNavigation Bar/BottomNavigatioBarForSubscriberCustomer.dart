import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';
import '../../../../../../Constants/myColors.dart';
import '../../GuestCustomer/Views/Home Screen/View/Coupon/CouponPage.dart';
import '../AddToCart/addToCartSubApp.dart';
import '../Cart/CartPageSubApp.dart';
import '../Cart/cartpage_subscriber.dart';
import '../Home/views/HomeScreen/CouponPage/CouponPageSubApp.dart';
import '../Home/views/HomeScreen/homeScreenForSubscriberApp.dart';
import '../Profile/profilescreen.dart';

class BottomNavigationBarForSubscriberCustomer extends StatelessWidget {
  String customerId;
  String registerType;
  String customerName;
  String buildingLocation;
  String regionName;
  BottomNavigationBarForSubscriberCustomer({super.key,required this.customerId,required this.registerType,required this.customerName,required this.buildingLocation,required this.regionName});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Consumer2<SubscriberProvider,CustomerProvider>(
      builder: (context, customerValue,custPro, child) {
        return WillPopScope(
          onWillPop: () async {
            return showExitPopup(context);
          },
          child: Scaffold(
            backgroundColor: Colors.white,
            body: IndexedStack(
              index: customerValue.subscriberCurrentIndex,
              children: [
                HomeScreenForSubscriberApp(customerId: customerId, registerType: registerType, customerName: customerName, regionName: regionName),
                CouponAndProductsPageGuestApp(from: 'home',),
                custPro.cartModelList.isEmpty?addToCartSubApp():CartpageSubscriber(customerId: customerId, registerType: registerType, customerName: customerName,buildingLocation:buildingLocation,),
                ProfilescreenSubscriber(customerId: customerId,),
              ],
            ),
            // Bottom navigation bar
            bottomNavigationBar: SafeArea(
              child: Container(
                height: height / 10.45,
                child: BottomNavigationBar(
                  backgroundColor: Colors.white,
                  currentIndex: customerValue.subscriberCurrentIndex,
                  onTap: (index) {
                    customerValue.updateSubscriberAppBottomBarIndex(index);
                    if (index == 2) {
                      custPro.fetchAllCartProducts();
                    }
                  },
                  type: BottomNavigationBarType.fixed,
                  selectedItemColor: blue2C3F,
                  unselectedItemColor: black0000,
                  selectedLabelStyle: GoogleFonts.workSans(
                    color: blue2C3F,
                    fontSize: width / 34.25,
                    fontWeight: wt600,
                  ),
                  unselectedLabelStyle: GoogleFonts.workSans(
                    color: black0000,

                    fontSize: width / 34.25,
                    fontWeight: wt600,
                  ),
                  items: [
                    //Home.........
                    BottomNavigationBarItem(
                      icon: Container(
                        width: width / 7.67,
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: customerValue.subscriberCurrentIndex == 0
                              ? blue2C3F.withOpacity(0.1)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: ColorFiltered(
                          colorFilter: ColorFilter.mode(
                            customerValue.subscriberCurrentIndex == 0
                                ? blue2C3F
                                : black0000,
                            BlendMode.srcIn,
                          ),
                          child: customerValue.subscriberCurrentIndex == 0?Image.asset(
                            'assets/CustomerApp/filledHomeicon.png',
                            height: 21,
                            width: 21,
                            color: Colors.black,
                          ):Image.asset(
                            'assets/HomeIconn.png',
                            height: 21,
                            width: 21,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      label: 'Home',
                    ),
              
                    //SubScr.........
                    // BottomNavigationBarItem(
                    //   icon: Container(
                    //     width: width / 7.67,
                    //     padding: EdgeInsets.all(8),
                    //     decoration: BoxDecoration(
                    //       color: customerValue.subscriberCurrentIndex == 1
                    //           ? Colors.blue.withOpacity(0.1)
                    //           : Colors.transparent,
                    //       borderRadius: BorderRadius.circular(22),
                    //     ),
                    //     child: ColorFiltered(
                    //       colorFilter: ColorFilter.mode(
                    //         customerValue.subscriberCurrentIndex == 1
                    //             ? blue2C3F
                    //             : Colors.black,
                    //         BlendMode.srcIn,
                    //       ),
                    //       child: Image.asset(
                    //         'assets/icons/Subscri For Bottom.png',
                    //         height: 24,
                    //         width: 24,
                    //         color: Colors.black,
                    //       ),
                    //     ),
                    //   ),
                    //   label: 'Subscription',
                    // ),
              
                    //Coupon.........
                    BottomNavigationBarItem(
                      icon: Container(
                        width: width / 7.67,
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: customerValue.subscriberCurrentIndex == 1
                              ? blue2C3F.withOpacity(0.1)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child:  customerValue.subscriberCurrentIndex == 1?Image.asset(
                          'assets/CustomerApp/productBlueColor.png',
                          height: 21,
                          width: 21,
                        ):Image.asset(
                          'assets/CustomerApp/productBlackColor.png',
                          height: 21,
                          width: 21,
                        ),
                        // ColorFiltered(
                        //   colorFilter: ColorFilter.mode(
                        //     customerValue.subscriberCurrentIndex == 1
                        //         ? blue2C3F
                        //         : Colors.black,
                        //     BlendMode.srcIn,
                        //   ),
                        //   child:
                        //   Image.asset(
                        //     'assets/icons/Coupon For Bottom.png',
                        //     height: 21,
                        //     width: 21,
                        //     color: Colors.black,
                        //   ),
                        // ),
                      ),
                      // label: 'Coupon',
                      label: 'Products',

                    ),
              
                    // cart.........
                    BottomNavigationBarItem(
                      icon: Container(
                        width: width / 7.67,
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: customerValue.subscriberCurrentIndex == 2
                              ? blue2C3F.withOpacity(0.1)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: ColorFiltered(
                          colorFilter: ColorFilter.mode(
                            customerValue.subscriberCurrentIndex == 2
                                ? blue2C3F
                                : black0000,
                            BlendMode.srcIn,
                          ),
                          child: Image.asset(
                            'assets/images/cart For Bottom.png',
                            height: 26,
                            width: 26,
                            color: black0000,
                          ),
                        ),
                      ),
                      label: 'Cart',
                    ),
              
                    // Profile.....
                    BottomNavigationBarItem(
                      icon:Container(
                          width: width / 7.67,
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: customerValue.subscriberCurrentIndex == 3
                                ? blue2C3F.withOpacity(0.1)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: ColorFiltered(
                            colorFilter: ColorFilter.mode(
                              customerValue.subscriberCurrentIndex == 3
                                  ? blue2C3F
                                  : black0000,
                              BlendMode.srcIn,
                            ),
                            child: Image.asset(
                              'assets/images/Profile For Bottom.png',
                              height: 24,
                              width: 24,
                              color: black0000,
                            ),
                          ),
                        ),
                      label: 'Profile',
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

Future<bool> showExitPopup(BuildContext context) async {
  return await showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          content: SizedBox(
            height: 95,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const Text("Do you want to exit?"),
                const SizedBox(height: 19),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: () async {
                            exit(0);
                          },
                          child: Container(
                            height: 35,
                            alignment: Alignment.center,
                            decoration: ShapeDecoration(
                              color: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              shadows: const [
                                BoxShadow(
                                  color: Color(0x1C000000),
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                  spreadRadius: 0,
                                )
                              ],
                            ),
                            child: const Text(
                              'Yes',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        )),
                    const SizedBox(width: 15),
                    Expanded(
                      flex: 1,
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 35,
                          decoration: ShapeDecoration(
                            gradient: LinearGradient(
                              begin: const Alignment(-1.00, -0.00),
                              end: const Alignment(1, 0),
                              colors: [blue51C2, blue5BCC],
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'No',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      });
}
